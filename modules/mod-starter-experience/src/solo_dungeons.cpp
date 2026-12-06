/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "Chat.h"
#include "Creature.h"
#include "Group.h"
#include "GroupReference.h"
#include "Map.h"
#include "Player.h"
#include "PlayerScript.h"
#include "SpellAuras.h"
#include "StringFormat.h"
#include "UnitScript.h"
#include <algorithm>
#include <string>

// Solo dungeons: two bonuses that only apply inside 5-player dungeons (not raids or battlegrounds), to the player and
// everything they control (pets, totems, guardians).
//
// Lone Wolf: for each empty party slot (counting only party members inside the same dungeon), more damage and healing
// done and less damage taken from enemies. Solo, all four slots are empty.
//
// Momentum: every kill adds a stack (up to MOMENTUM_MAX_STACKS) of extra damage and healing done, restores some
// health and mana over KILL_BOOST_MS (it keeps flowing in combat and while casting, and kills in
// quick succession add up), and for KILL_BOOST_MS gives rage (warriors, bears) or extra energy (rogues, cats).
// After MOMENTUM_GRACE_MS without a kill, stacks fall off one every MOMENTUM_DECAY_MS. Momentum doesn't decay while
// sitting (eating or drinking), halves on death and is lost on leaving the dungeon.

namespace
{
    // Lone Wolf, per empty party slot.
    constexpr float LONE_WOLF_DAMAGE_DONE_PCT = 10.0f;
    constexpr float LONE_WOLF_HEALING_DONE_PCT = 10.0f;
    constexpr float LONE_WOLF_DAMAGE_TAKEN_PCT = 15.0f; // reduction (60% solo)
    constexpr uint8 DUNGEON_PARTY_SIZE = 5;

    // Momentum, per stack.
    constexpr uint8 MOMENTUM_MAX_STACKS = 10;
    constexpr float MOMENTUM_DAMAGE_DONE_PCT = 3.0f;
    constexpr float MOMENTUM_HEALING_DONE_PCT = 3.0f;

    constexpr uint32 MOMENTUM_GRACE_MS = 60000;
    constexpr uint32 MOMENTUM_DECAY_MS = 20000;

    // After each kill, every second for KILL_BOOST_MS: rage gained (1 rage is 10 internally) and energy gained
    // (base energy regeneration is 10 per second, so 2 is +20%).
    constexpr uint32 KILL_BOOST_MS = 10000;
    constexpr uint32 KILL_BOOST_TICK_MS = 1000;
    constexpr int32 KILL_BOOST_RAGE_PER_TICK = 10;
    constexpr int32 KILL_BOOST_ENERGY_PER_TICK = 2;

    // Buff-bar icons (display only; the bonuses come from this file), with the stack count showing empty party slots
    // and Momentum stacks. The spells are in spell_dbc on the server and in the client's Spell.dbc patch.
    constexpr uint32 SPELL_LONE_WOLF = 91004;
    constexpr uint32 SPELL_MOMENTUM = 91005;

    constexpr uint32 STATE_CHECK_INTERVAL_MS = 1000;
    constexpr char const* PLAYER_DATA_KEY = "SoloDungeons";

    // What each kill restores over KILL_BOOST_MS, as % of max health and mana.
    constexpr float KILL_HEALTH_RESTORE_PCT = 6.0f;
    constexpr float KILL_MANA_RESTORE_PCT = 10.0f;

    struct SoloDungeonData : public DataMap::Base
    {
        bool InDungeon = false;
        uint32 InstanceId = 0;
        uint8 EmptySlots = 0;
        uint8 Stacks = 0;
        uint32 SinceKillMs = 0;
        uint32 DecayMs = 0;
        uint32 StateTimerMs = 0;
        uint32 BoostMs = 0;
        uint32 BoostTickMs = 0;
        float HealthPoolPct = 0.0f; // still to restore, % of max
        float ManaPoolPct = 0.0f;
        bool WasDead = false;
    };

    SoloDungeonData* GetData(Player* player)
    {
        return player->CustomData.GetDefault<SoloDungeonData>(PLAYER_DATA_KEY);
    }

    // The player whose bonuses apply to this unit: the player, or the player who owns or controls it.
    Player* GetBuffedPlayer(Unit* unit)
    {
        if (!unit)
            return nullptr;

        Player* player = unit->GetCharmerOrOwnerPlayerOrPlayerItself();
        if (!player)
            return nullptr;

        SoloDungeonData* data = player->CustomData.Get<SoloDungeonData>(PLAYER_DATA_KEY);
        if (!data || !data->InDungeon)
            return nullptr;

        return player;
    }

    uint8 CountEmptySlots(Player* player)
    {
        Group* group = player->GetGroup();
        if (!group)
            return DUNGEON_PARTY_SIZE - 1;

        uint8 present = 0;
        for (GroupReference* itr = group->GetFirstMember(); itr; itr = itr->next())
            if (Player* member = itr->GetSource())
                if (member->GetMap() == player->GetMap())
                    ++present;

        return present >= DUNGEON_PARTY_SIZE ? 0 : uint8(DUNGEON_PARTY_SIZE - present);
    }

    float DamageDoneMultiplier(Player* player)
    {
        SoloDungeonData* data = GetData(player);
        return (1.0f + data->EmptySlots * LONE_WOLF_DAMAGE_DONE_PCT / 100.0f) *
            (1.0f + data->Stacks * MOMENTUM_DAMAGE_DONE_PCT / 100.0f);
    }

    float HealingDoneMultiplier(Player* player)
    {
        SoloDungeonData* data = GetData(player);
        return (1.0f + data->EmptySlots * LONE_WOLF_HEALING_DONE_PCT / 100.0f) *
            (1.0f + data->Stacks * MOMENTUM_HEALING_DONE_PCT / 100.0f);
    }

    float DamageTakenMultiplier(Player* player)
    {
        SoloDungeonData* data = GetData(player);
        return std::max(0.0f, 1.0f - data->EmptySlots * LONE_WOLF_DAMAGE_TAKEN_PCT / 100.0f);
    }

    // Damage between a buffed player's side and an enemy: more when they deal it, less when they take it. Damage
    // between two player-controlled units (including periodic heals, which use the same hook) is left alone.
    float GetDamageMultiplier(Unit* target, Unit* attacker)
    {
        Player* attackerPlayer = attacker ? attacker->GetCharmerOrOwnerPlayerOrPlayerItself() : nullptr;
        Player* targetPlayer = target ? target->GetCharmerOrOwnerPlayerOrPlayerItself() : nullptr;
        if (attackerPlayer && targetPlayer)
            return 1.0f;

        if (Player* player = GetBuffedPlayer(attacker))
            return DamageDoneMultiplier(player);

        if (Player* player = GetBuffedPlayer(target))
            return DamageTakenMultiplier(player);

        return 1.0f;
    }

    void SendMomentumMessage(Player* player, std::string const& text)
    {
        player->GetSession()->SendAreaTriggerMessage(text);
    }

    // Shows the buff with this many stacks, or removes it at 0. Only changes what's wrong, so it can be called often;
    // a buff that couldn't be added while dead comes back on the next call.
    void SetBuffStacks(Player* player, uint32 spellId, uint8 stacks)
    {
        Aura* aura = player->GetAura(spellId);
        if (!stacks)
        {
            if (aura)
                player->RemoveAurasDueToSpell(spellId);
            return;
        }

        if (!aura)
        {
            if (!player->IsAlive())
                return;

            aura = player->AddAura(spellId, player);
            if (!aura)
                return;
        }

        if (aura->GetStackAmount() != stacks)
            aura->SetStackAmount(stacks);
    }

    void UpdateBuffIcons(Player* player, SoloDungeonData const* data)
    {
        SetBuffStacks(player, SPELL_LONE_WOLF, data->InDungeon ? data->EmptySlots : 0);
        SetBuffStacks(player, SPELL_MOMENTUM, data->InDungeon ? data->Stacks : 0);
    }

    void SetStacks(Player* player, SoloDungeonData* data, uint8 stacks)
    {
        data->Stacks = stacks;
        data->DecayMs = 0;
        UpdateBuffIcons(player, data);
    }

    void OnEnterDungeon(Player* player, SoloDungeonData* data)
    {
        data->InDungeon = true;
        data->InstanceId = player->GetInstanceId();
        data->EmptySlots = CountEmptySlots(player);
        data->SinceKillMs = 0;
        SetStacks(player, data, 0);

        if (!data->EmptySlots)
            return;

        ChatHandler(player->GetSession()).SendSysMessage(Acore::StringFormat(
            "Lone Wolf ({} empty party slots): +{:g}% damage and healing done, -{:g}% damage taken. "
            "Kills build Momentum.", data->EmptySlots, data->EmptySlots * LONE_WOLF_DAMAGE_DONE_PCT,
            data->EmptySlots * LONE_WOLF_DAMAGE_TAKEN_PCT));
    }

    void OnLeaveDungeon(SoloDungeonData* data)
    {
        data->InDungeon = false;
        data->InstanceId = 0;
        data->EmptySlots = 0;
        data->Stacks = 0;
        data->SinceKillMs = 0;
        data->DecayMs = 0;
        data->BoostMs = 0;
        data->BoostTickMs = 0;
        data->HealthPoolPct = 0.0f;
        data->ManaPoolPct = 0.0f;
    }

    // Moves up to step from pool, returning the amount moved.
    float Drain(float& pool, float step)
    {
        float const amount = std::min(pool, step);
        pool -= amount;
        return amount;
    }

    void UpdateKillBoost(Player* player, SoloDungeonData* data, uint32 diff)
    {
        bool const restoring = data->HealthPoolPct > 0.0f || data->ManaPoolPct > 0.0f;
        if ((!data->BoostMs && !restoring) || !player->IsAlive())
            return;

        bool const boosting = data->BoostMs > 0;
        data->BoostMs = diff >= data->BoostMs ? 0 : data->BoostMs - diff;
        data->BoostTickMs += diff;
        if (data->BoostTickMs < KILL_BOOST_TICK_MS)
            return;

        data->BoostTickMs -= KILL_BOOST_TICK_MS;

        // Health and mana: each kill's restore is spread evenly over KILL_BOOST_MS. Given directly, so it isn't
        // paused by combat or casting.
        float const ticks = float(KILL_BOOST_MS / KILL_BOOST_TICK_MS);
        if (float const pct = Drain(data->HealthPoolPct, KILL_HEALTH_RESTORE_PCT / ticks); pct > 0.0f)
            player->ModifyHealth(std::max(1, int32(player->GetMaxHealth() * pct / 100.0f)));
        if (float const pct = Drain(data->ManaPoolPct, KILL_MANA_RESTORE_PCT / ticks); pct > 0.0f)
            if (player->GetMaxPower(POWER_MANA) > 0)
                player->ModifyPower(POWER_MANA, std::max(1, int32(player->GetMaxPower(POWER_MANA) * pct / 100.0f)));

        if (!boosting)
            return;

        // Only the power the player is using right now, so a druid gets rage in Bear Form and energy in Cat Form.
        if (player->getPowerType() == POWER_RAGE)
            player->ModifyPower(POWER_RAGE, KILL_BOOST_RAGE_PER_TICK);
        else if (player->getPowerType() == POWER_ENERGY)
            player->ModifyPower(POWER_ENERGY, KILL_BOOST_ENERGY_PER_TICK);
    }
}

class player_solo_dungeons : public PlayerScript
{
public:
    player_solo_dungeons() : PlayerScript("player_solo_dungeons",
        { PLAYERHOOK_ON_UPDATE, PLAYERHOOK_ON_CREATURE_KILL_CREDIT }) { }

    void OnPlayerUpdate(Player* player, uint32 diff) override
    {
        SoloDungeonData* data = GetData(player);

        data->StateTimerMs += diff;
        if (data->StateTimerMs >= STATE_CHECK_INTERVAL_MS)
        {
            data->StateTimerMs = 0;
            bool const inDungeon = player->IsInWorld() && player->GetMap()->IsNonRaidDungeon();

            if (inDungeon && (!data->InDungeon || data->InstanceId != player->GetInstanceId()))
                OnEnterDungeon(player, data);
            else if (!inDungeon && data->InDungeon)
                OnLeaveDungeon(data);
            else if (inDungeon)
                data->EmptySlots = CountEmptySlots(player);

            UpdateBuffIcons(player, data);
        }

        if (!data->InDungeon)
            return;

        UpdateKillBoost(player, data, diff);

        if (!data->Stacks)
            return;

        // Dying halves Momentum (once per death).
        if (!player->IsAlive())
        {
            if (!data->WasDead)
            {
                data->WasDead = true;
                SetStacks(player, data, data->Stacks / 2);
                SendMomentumMessage(player, Acore::StringFormat("Momentum {}/{}", data->Stacks, MOMENTUM_MAX_STACKS));
            }
            return;
        }
        data->WasDead = false;

        // Eating or drinking holds Momentum where it is.
        if (player->IsSitState())
            return;

        if (data->SinceKillMs < MOMENTUM_GRACE_MS)
        {
            data->SinceKillMs += diff;
            return;
        }

        data->DecayMs += diff;
        if (data->DecayMs < MOMENTUM_DECAY_MS)
            return;

        SetStacks(player, data, data->Stacks - 1);
        SendMomentumMessage(player, data->Stacks ? Acore::StringFormat("Momentum fading: {}/{}", data->Stacks,
            MOMENTUM_MAX_STACKS) : std::string("Momentum lost"));
    }

    void OnPlayerCreatureKillCredit(Player* player, Creature* killed) override
    {
        SoloDungeonData* data = GetData(player);
        if (!data->InDungeon || !killed || killed->IsCritter() || !player->IsAlive())
            return;

        data->SinceKillMs = 0;
        data->DecayMs = 0;
        if (!data->BoostMs)
            data->BoostTickMs = 0;
        data->BoostMs = KILL_BOOST_MS;
        if (data->Stacks < MOMENTUM_MAX_STACKS)
            SetStacks(player, data, data->Stacks + 1);

        data->HealthPoolPct += KILL_HEALTH_RESTORE_PCT;
        data->ManaPoolPct += KILL_MANA_RESTORE_PCT;

        SendMomentumMessage(player, Acore::StringFormat("Momentum {}/{}", data->Stacks, MOMENTUM_MAX_STACKS));
    }
};

class unit_solo_dungeons : public UnitScript
{
public:
    unit_solo_dungeons() : UnitScript("unit_solo_dungeons", true, { UNITHOOK_MODIFY_MELEE_DAMAGE,
        UNITHOOK_MODIFY_SPELL_DAMAGE_TAKEN, UNITHOOK_MODIFY_PERIODIC_DAMAGE_AURAS_TICK,
        UNITHOOK_MODIFY_HEAL_RECEIVED }) { }

    void ModifyMeleeDamage(Unit* target, Unit* attacker, uint32& damage) override
    {
        damage = uint32(damage * GetDamageMultiplier(target, attacker));
    }

    void ModifySpellDamageTaken(Unit* target, Unit* attacker, int32& damage, SpellInfo const* /*spellInfo*/) override
    {
        if (damage > 0)
            damage = int32(damage * GetDamageMultiplier(target, attacker));
    }

    void ModifyPeriodicDamageAurasTick(Unit* target, Unit* attacker, uint32& damage,
        SpellInfo const* /*spellInfo*/) override
    {
        damage = uint32(damage * GetDamageMultiplier(target, attacker));
    }

    // The core passes healer and target in different orders depending on the heal, so only heals within one
    // player's own side are boosted (themselves, their pet), whichever way round they arrive.
    void ModifyHealReceived(Unit* target, Unit* healer, uint32& heal, SpellInfo const* /*spellInfo*/) override
    {
        Player* a = GetBuffedPlayer(target);
        Player* b = GetBuffedPlayer(healer);
        if (a && a == b)
            heal = uint32(heal * HealingDoneMultiplier(a));
    }
};

void AddSC_solo_dungeons()
{
    new player_solo_dungeons();
    new unit_solo_dungeons();
}
