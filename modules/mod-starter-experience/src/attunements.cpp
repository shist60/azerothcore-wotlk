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
#include "CreatureScript.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "PlayerScript.h"
#include "Random.h"
#include "ScriptedGossip.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "StringFormat.h"
#include "Timer.h"
#include "UnitScript.h"
#include "WorldScript.h"
#include <algorithm>
#include <array>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>

// Attunements: effects a character unlocks and chooses between at an Attunement Keeper (in the capital cities and the
// first town of each starting zone). Each attunement watches one ability and, when it deals damage, has a chance to
// cast another spell, at the highest rank the character's level allows. Attunements are defined in the world table
// mod_attunement, so adding one is a new row. A character starts with one active slot; each quest listed in
// mod_attunement_slot_quest adds another once rewarded (up to 3). An attunement is unlocked by rewarding its
// UnlockQuest, or by a row in the characters table mod_attunement_discovered (for effects found later). Active
// choices are stored in mod_attunement_active.

namespace
{
    enum AttunementTarget : uint8
    {
        ATTUNEMENT_TARGET_VICTIM        = 0, // the enemy the ability hit
        ATTUNEMENT_TARGET_SELF          = 1,
        ATTUNEMENT_TARGET_NEARBY_ENEMY  = 2, // another enemy near the player
        MAX_ATTUNEMENT_TARGET
    };

    constexpr uint8 MAX_ATTUNEMENT_SLOTS = 3;

    // "The Attunement Keeper" follow-up quests, one per starting zone: completed by choosing an attunement.
    constexpr std::array<uint32, 8> ATTUNEMENT_INTRO_QUESTS =
    {
        9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418
    };
    constexpr float NEARBY_ENEMY_RANGE = 20.0f;
    constexpr char const* PLAYER_DATA_KEY = "Attunements";

    // Gossip menu: senders pick the page, actions the choice.
    constexpr uint32 SENDER_MAIN = 1;
    constexpr uint32 SENDER_SLOT_BASE = 100;     // + slot index: choosing an attunement for that slot
    constexpr uint32 ACTION_SLOT_BASE = 1000;    // + slot index: open that slot
    constexpr uint32 ACTION_CLEAR_SLOT = 997;
    constexpr uint32 ACTION_BACK = 998;
    constexpr uint32 ACTION_CLOSE = 999;

    struct Attunement
    {
        uint32 Id;
        std::string Name;
        std::string Description;
        uint32 ClassMask;
        uint32 TriggerSpell;
        float Chance;
        uint32 CastSpell;
        AttunementTarget Target;
        uint32 CooldownMs;
        uint32 UnlockQuest;
    };

    std::vector<Attunement> AttunementStore;
    std::vector<uint32> SlotQuests;

    Attunement const* GetAttunement(uint32 id)
    {
        if (!id)
            return nullptr;

        for (Attunement const& attunement : AttunementStore)
            if (attunement.Id == id)
                return &attunement;

        return nullptr;
    }

    struct PlayerAttunements : public DataMap::Base
    {
        std::set<uint32> Discovered;
        std::array<uint32, MAX_ATTUNEMENT_SLOTS> Active{};
        std::unordered_map<uint32, uint32> LastProcTime;
    };

    PlayerAttunements* GetPlayerData(Player* player)
    {
        return player->CustomData.GetDefault<PlayerAttunements>(PLAYER_DATA_KEY);
    }

    uint8 GetSlotCount(Player const* player)
    {
        uint8 slots = 1;
        for (uint32 questId : SlotQuests)
            if (player->GetQuestRewardStatus(questId))
                ++slots;

        return std::min(slots, MAX_ATTUNEMENT_SLOTS);
    }

    bool IsAvailableTo(Player const* player, PlayerAttunements const* data, Attunement const& attunement)
    {
        if (!(attunement.ClassMask & player->getClassMask()))
            return false;

        if (attunement.UnlockQuest && player->GetQuestRewardStatus(attunement.UnlockQuest))
            return true;

        return data->Discovered.count(attunement.Id) > 0;
    }

    void LoadAttunements()
    {
        AttunementStore.clear();
        SlotQuests.clear();

        if (QueryResult result = WorldDatabase.Query("SELECT ID, Name, Description, ClassMask, TriggerSpell, Chance, "
            "CastSpell, Target, Cooldown, UnlockQuest FROM mod_attunement ORDER BY SortOrder, ID"))
        {
            do
            {
                Field* fields = result->Fetch();
                Attunement attunement;
                attunement.Id = fields[0].Get<uint32>();
                attunement.Name = fields[1].Get<std::string>();
                attunement.Description = fields[2].Get<std::string>();
                attunement.ClassMask = fields[3].Get<uint32>();
                attunement.TriggerSpell = fields[4].Get<uint32>();
                attunement.Chance = fields[5].Get<float>();
                attunement.CastSpell = fields[6].Get<uint32>();
                uint8 target = fields[7].Get<uint8>();
                attunement.CooldownMs = fields[8].Get<uint32>();
                attunement.UnlockQuest = fields[9].Get<uint32>();

                if (attunement.Id >= ACTION_CLEAR_SLOT)
                {
                    LOG_ERROR("module", "Attunement {} has an ID of {} or more, skipped.", attunement.Id,
                        ACTION_CLEAR_SLOT);
                    continue;
                }

                if (!sSpellMgr->GetSpellInfo(attunement.TriggerSpell) || !sSpellMgr->GetSpellInfo(attunement.CastSpell))
                {
                    LOG_ERROR("module", "Attunement {} ({}) uses a spell that doesn't exist "
                        "(TriggerSpell {}, CastSpell {}), skipped.", attunement.Id, attunement.Name,
                        attunement.TriggerSpell, attunement.CastSpell);
                    continue;
                }

                if (target >= MAX_ATTUNEMENT_TARGET)
                {
                    LOG_ERROR("module", "Attunement {} ({}) has unknown Target {}, skipped.", attunement.Id,
                        attunement.Name, target);
                    continue;
                }

                attunement.Target = AttunementTarget(target);
                AttunementStore.push_back(std::move(attunement));
            } while (result->NextRow());
        }

        if (QueryResult result = WorldDatabase.Query("SELECT QuestID FROM mod_attunement_slot_quest"))
        {
            do
                SlotQuests.push_back(result->Fetch()[0].Get<uint32>());
            while (result->NextRow());
        }

        LOG_INFO("server.loading", ">> Loaded {} attunements and {} attunement slot quests", AttunementStore.size(),
            SlotQuests.size());
    }

    // The highest rank of a spell available at the player's level, as a class trainer would offer it, so
    // attunements keep up as the character levels. Spells with a single rank are returned unchanged.
    uint32 GetRankForLevel(uint32 spellId, uint8 level)
    {
        SpellInfo const* rank = sSpellMgr->GetSpellInfo(spellId);
        if (!rank)
            return spellId;

        rank = rank->GetFirstRankSpell();
        while (SpellInfo const* next = rank->GetNextRankSpell())
        {
            if (next->SpellLevel > level)
                break;

            rank = next;
        }

        return rank->Id;
    }

    void CastAttunement(Player* player, ObjectGuid victimGuid, Attunement const& attunement)
    {
        uint32 const baseSpellId = attunement.CastSpell;
        AttunementTarget const target = attunement.Target;

        // Cast on the next update rather than in the middle of the damage calculation that triggered it.
        player->m_Events.AddEventAtOffset([player, victimGuid, baseSpellId, target]()
        {
            uint32 const spellId = GetRankForLevel(baseSpellId, player->GetLevel());
            Unit* victim = ObjectAccessor::GetUnit(*player, victimGuid);
            switch (target)
            {
                case ATTUNEMENT_TARGET_SELF:
                    player->CastSpell(player, spellId, true);
                    break;
                case ATTUNEMENT_TARGET_VICTIM:
                    if (victim && victim->IsAlive())
                        player->CastSpell(victim, spellId, true);
                    break;
                case ATTUNEMENT_TARGET_NEARBY_ENEMY:
                    if (Unit* other = player->SelectNearbyTarget(victim, NEARBY_ENEMY_RANGE))
                        player->CastSpell(other, spellId, true);
                    break;
                default:
                    break;
            }
        }, 1ms);
    }

    void TryProc(Unit* attacker, Unit* victim, SpellInfo const* spellInfo)
    {
        if (!attacker || !victim || !spellInfo || !attacker->IsPlayer())
            return;

        Player* player = attacker->ToPlayer();
        PlayerAttunements* data = player->CustomData.Get<PlayerAttunements>(PLAYER_DATA_KEY);
        if (!data)
            return;

        uint32 const triggerId = spellInfo->GetFirstRankSpell()->Id;
        uint8 const slots = GetSlotCount(player);
        for (uint8 slot = 0; slot < slots; ++slot)
        {
            Attunement const* attunement = GetAttunement(data->Active[slot]);
            if (!attunement || attunement->TriggerSpell != triggerId)
                continue;

            uint32 const now = getMSTime();
            auto lastProc = data->LastProcTime.find(attunement->Id);
            if (lastProc != data->LastProcTime.end() && getMSTimeDiff(lastProc->second, now) < attunement->CooldownMs)
                continue;

            if (!roll_chance_f(attunement->Chance))
                continue;

            data->LastProcTime[attunement->Id] = now;
            CastAttunement(player, victim->GetGUID(), *attunement);
        }
    }

    void LoadPlayerAttunements(Player* player)
    {
        PlayerAttunements* data = GetPlayerData(player);
        uint32 const guid = player->GetGUID().GetCounter();

        if (QueryResult result = CharacterDatabase.Query(
            "SELECT attunement FROM mod_attunement_discovered WHERE guid = {}", guid))
        {
            do
                data->Discovered.insert(result->Fetch()[0].Get<uint32>());
            while (result->NextRow());
        }

        if (QueryResult result = CharacterDatabase.Query(
            "SELECT slot, attunement FROM mod_attunement_active WHERE guid = {}", guid))
        {
            do
            {
                Field* fields = result->Fetch();
                uint8 const slot = fields[0].Get<uint8>();
                if (slot < MAX_ATTUNEMENT_SLOTS)
                    data->Active[slot] = fields[1].Get<uint32>();
            } while (result->NextRow());
        }

        // Drop choices that no longer apply (removed attunement, or a slot or unlock the character no longer has).
        uint8 const slots = GetSlotCount(player);
        for (uint8 slot = 0; slot < MAX_ATTUNEMENT_SLOTS; ++slot)
        {
            Attunement const* attunement = GetAttunement(data->Active[slot]);
            if (slot >= slots || !attunement || !IsAvailableTo(player, data, *attunement))
                data->Active[slot] = 0;
        }
    }

    void SetActive(Player* player, PlayerAttunements* data, uint8 slot, uint32 attunementId)
    {
        uint32 const guid = player->GetGUID().GetCounter();

        // An attunement can only be in one slot: picking it again moves it.
        for (uint8 other = 0; other < MAX_ATTUNEMENT_SLOTS; ++other)
        {
            if (other != slot && attunementId && data->Active[other] == attunementId)
            {
                data->Active[other] = 0;
                CharacterDatabase.Execute("DELETE FROM mod_attunement_active WHERE guid = {} AND slot = {}", guid,
                    other);
            }
        }

        data->Active[slot] = attunementId;
        if (attunementId)
            CharacterDatabase.Execute("REPLACE INTO mod_attunement_active (guid, slot, attunement) VALUES ({}, {}, {})",
                guid, slot, attunementId);
        else
            CharacterDatabase.Execute("DELETE FROM mod_attunement_active WHERE guid = {} AND slot = {}", guid, slot);
    }

    void ShowMainMenu(Player* player, Creature* creature)
    {
        PlayerAttunements* data = GetPlayerData(player);
        ClearGossipMenuFor(player);

        // Keepers also give and take the "The Attunement Keeper" quests.
        if (creature->IsQuestGiver())
            player->PrepareQuestMenu(creature->GetGUID());

        bool hasAny = false;
        for (Attunement const& attunement : AttunementStore)
        {
            if (IsAvailableTo(player, data, attunement))
            {
                hasAny = true;
                break;
            }
        }

        if (!hasAny)
        {
            AddGossipItemFor(player, GOSSIP_ICON_CHAT,
                "You haven't unlocked any Attunements yet. Complete Prove Your Worth to earn your first.",
                SENDER_MAIN, ACTION_CLOSE);
            SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
            return;
        }

        uint8 const slots = GetSlotCount(player);
        for (uint8 slot = 0; slot < MAX_ATTUNEMENT_SLOTS; ++slot)
        {
            if (slot >= slots)
            {
                AddGossipItemFor(player, GOSSIP_ICON_CHAT, Acore::StringFormat("Slot {}: locked", slot + 1),
                    SENDER_MAIN, ACTION_CLOSE);
                continue;
            }

            Attunement const* active = GetAttunement(data->Active[slot]);
            AddGossipItemFor(player, GOSSIP_ICON_TRAINER,
                Acore::StringFormat("Slot {}: {}", slot + 1, active ? active->Name : std::string("empty")),
                SENDER_MAIN, ACTION_SLOT_BASE + slot);
        }

        SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
    }

    void ShowSlotMenu(Player* player, Creature* creature, uint8 slot)
    {
        PlayerAttunements* data = GetPlayerData(player);
        ClearGossipMenuFor(player);

        for (Attunement const& attunement : AttunementStore)
        {
            if (!IsAvailableTo(player, data, attunement))
                continue;

            std::string text = Acore::StringFormat("{}: {}", attunement.Name, attunement.Description);
            if (data->Active[slot] == attunement.Id)
                text += " (active)";

            AddGossipItemFor(player, GOSSIP_ICON_TRAINER, text, SENDER_SLOT_BASE + slot, attunement.Id);
        }

        if (data->Active[slot])
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Clear this slot", SENDER_SLOT_BASE + slot, ACTION_CLEAR_SLOT);

        AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Back", SENDER_MAIN, ACTION_BACK);
        SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
    }
}

class npc_attunement_keeper : public CreatureScript
{
public:
    npc_attunement_keeper() : CreatureScript("npc_attunement_keeper") { }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        ShowMainMenu(player, creature);
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 sender, uint32 action) override
    {
        if (sender == SENDER_MAIN)
        {
            if (action == ACTION_CLOSE)
                CloseGossipMenuFor(player);
            else if (action == ACTION_BACK)
                ShowMainMenu(player, creature);
            else if (action >= ACTION_SLOT_BASE && action < ACTION_SLOT_BASE + GetSlotCount(player))
                ShowSlotMenu(player, creature, uint8(action - ACTION_SLOT_BASE));
            else
                CloseGossipMenuFor(player);

            return true;
        }

        if (sender < SENDER_SLOT_BASE || sender >= SENDER_SLOT_BASE + GetSlotCount(player))
        {
            CloseGossipMenuFor(player);
            return true;
        }

        uint8 const slot = uint8(sender - SENDER_SLOT_BASE);
        PlayerAttunements* data = GetPlayerData(player);
        ChatHandler chat(player->GetSession());

        if (action == ACTION_CLEAR_SLOT)
        {
            SetActive(player, data, slot, 0);
            chat.SendSysMessage(Acore::StringFormat("Attunement slot {} cleared.", slot + 1));
        }
        else if (Attunement const* attunement = GetAttunement(action))
        {
            if (IsAvailableTo(player, data, *attunement))
            {
                SetActive(player, data, slot, attunement->Id);
                chat.SendSysMessage(Acore::StringFormat("Attunement slot {}: {}.", slot + 1, attunement->Name));

                for (uint32 questId : ATTUNEMENT_INTRO_QUESTS)
                    if (player->GetQuestStatus(questId) == QUEST_STATUS_INCOMPLETE)
                        player->AreaExploredOrEventHappens(questId);
            }
        }

        ShowMainMenu(player, creature);
        return true;
    }
};

class player_attunements : public PlayerScript
{
public:
    player_attunements() : PlayerScript("player_attunements", { PLAYERHOOK_ON_LOGIN, PLAYERHOOK_ON_DELETE }) { }

    void OnPlayerLogin(Player* player) override
    {
        LoadPlayerAttunements(player);
    }

    void OnPlayerDelete(ObjectGuid guid, uint32 /*accountId*/) override
    {
        CharacterDatabase.Execute("DELETE FROM mod_attunement_active WHERE guid = {}", guid.GetCounter());
        CharacterDatabase.Execute("DELETE FROM mod_attunement_discovered WHERE guid = {}", guid.GetCounter());
    }
};

class unit_attunements : public UnitScript
{
public:
    unit_attunements() : UnitScript("unit_attunements", true,
        { UNITHOOK_MODIFY_SPELL_DAMAGE_TAKEN, UNITHOOK_MODIFY_PERIODIC_DAMAGE_AURAS_TICK }) { }

    void ModifySpellDamageTaken(Unit* target, Unit* attacker, int32& damage, SpellInfo const* spellInfo) override
    {
        if (damage > 0)
            TryProc(attacker, target, spellInfo);
    }

    void ModifyPeriodicDamageAurasTick(Unit* target, Unit* attacker, uint32& damage,
        SpellInfo const* spellInfo) override
    {
        if (damage > 0)
            TryProc(attacker, target, spellInfo);
    }
};

class world_attunements : public WorldScript
{
public:
    world_attunements() : WorldScript("world_attunements", { WORLDHOOK_ON_STARTUP }) { }

    // Spells are only loaded by now, so attunements can be checked against them.
    void OnStartup() override
    {
        LoadAttunements();
    }
};

void AddSC_attunements()
{
    new npc_attunement_keeper();
    new player_attunements();
    new unit_attunements();
    new world_attunements();
}
