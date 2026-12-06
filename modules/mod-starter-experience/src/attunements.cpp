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

#include "CellImpl.h"
#include "Chat.h"
#include "Creature.h"
#include "CreatureScript.h"
#include "DatabaseEnv.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Item.h"
#include "ItemScript.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "PlayerScript.h"
#include "Random.h"
#include "ScriptedGossip.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "StringFormat.h"
#include "UnitScript.h"
#include "WorldScript.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <list>
#include <set>
#include <string>
#include <vector>

// Attunements: a lasting bonus a character chooses at an Attunement Keeper (in the capital cities and the first town
// of each starting zone): haste, critical strike chance, or health and mana regeneration. Bonuses are percentages, so
// they stay just as strong at every level: haste and crit are given as combat rating, recalculated on each level-up to
// equal the same percentage.
// Attunements are rows in the world table mod_attunement. Slots are opened by the quests in mod_attunement_slot_quest
// (slot 1: Prove Your Worth). An attunement is available to everyone with a slot, unless it has a ClassMask, or an
// UnlockQuest the character has to have rewarded, or is unlocked per character in mod_attunement_discovered.
// Each character's choices are stored in mod_attunement_active.

namespace
{
    enum AttunementType : uint8
    {
        ATTUNEMENT_TYPE_HASTE   = 1, // Value: % haste (melee, ranged and spell)
        ATTUNEMENT_TYPE_CRIT    = 2, // Value: % critical strike chance (melee, ranged and spell)
        ATTUNEMENT_TYPE_REGEN   = 3, // Value: % of max health and mana restored every second
        // Elemental attunements react to each direct hit (attack or damaging spell) the player lands on an enemy.
        ATTUNEMENT_TYPE_LIGHTNING = 4, // Value: % chance per hit of a lightning strike that jumps to nearby enemies
        ATTUNEMENT_TYPE_FIRE    = 5, // Value: % of the hit dealt again as fire damage; also sets the target burning
        ATTUNEMENT_TYPE_FROST   = 6, // Value: % movement slow per Chilled stack; FREEZE_STACKS stacks freeze it
    };

    constexpr uint8 MAX_ATTUNEMENT_SLOTS = 3;
    constexpr uint32 REGEN_INTERVAL_MS = 1000;
    constexpr char const* PLAYER_DATA_KEY = "Attunements";

    // "The Attunement Keeper" follow-up quests, one per starting zone: completed by choosing an attunement.
    constexpr std::array<uint32, 8> ATTUNEMENT_INTRO_QUESTS =
    {
        9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418
    };

    // Buff-bar icons (display only; the bonuses come from this file): one per attunement type, in type order. The
    // spells are in spell_dbc on the server and in the client's Spell.dbc patch.
    constexpr std::array<uint32, 6> BUFF_SPELLS = { 91001, 91002, 91003, 91006, 91007, 91008 };

    // Elemental effect spells (spell_dbc on the server, Spell.dbc in the client patch). Their amounts are set when
    // cast, from the damage of the hit that triggered them.
    constexpr uint32 SPELL_LIGHTNING_STRIKE = 91009;
    constexpr uint32 SPELL_SEARING_FLAMES = 91010;
    constexpr uint32 SPELL_BURNING = 91011;     // 6 sec, ticks every 2 sec
    constexpr uint32 SPELL_CHILLED = 91012;     // stacks up to 5
    constexpr uint32 SPELL_FROZEN = 91013;      // 5 sec stun

    // Lightning: the strike deals this % of the hit, then jumps to the nearest other enemy within range of the last
    // target, once per entry, for that % of the strike.
    constexpr float LIGHTNING_STRIKE_PCT = 50.0f;
    constexpr std::array<float, 3> LIGHTNING_JUMP_PCT = { 75.0f, 50.0f, 25.0f };
    constexpr float LIGHTNING_JUMP_RANGE = 10.0f;
    // Fire: Burning deals this % of the hit over its 3 ticks.
    constexpr float FIRE_BURN_PCT = 20.0f;
    constexpr int32 FIRE_BURN_TICKS = 3;
    // Frost: Chilled stacks that freeze the target.
    constexpr uint8 FREEZE_STACKS = 5;
    constexpr std::size_t MAX_PENDING_HITS = 32;
    // Slot 2 (index 1) holds only elemental attunements, and the other slots only the rest.
    constexpr uint8 ELEMENTAL_SLOT = 1;

    constexpr std::array<CombatRating, 3> HASTE_RATINGS = { CR_HASTE_MELEE, CR_HASTE_RANGED, CR_HASTE_SPELL };
    constexpr std::array<CombatRating, 3> CRIT_RATINGS = { CR_CRIT_MELEE, CR_CRIT_RANGED, CR_CRIT_SPELL };

    // Gossip menu: senders pick the page, actions the choice.
    constexpr uint32 SENDER_MAIN = 1;
    constexpr uint32 SENDER_SLOT_BASE = 100;     // + slot index: choosing an attunement for that slot
    constexpr uint32 ACTION_SLOT_BASE = 1000;    // + slot index: open that slot
    constexpr uint32 ACTION_CLEAR_SLOT = 997;
    constexpr uint32 ACTION_BACK = 998;
    constexpr uint32 ACTION_CLOSE = 999;
    constexpr uint32 ACTION_NEW_TOME = 995;  // keepers: replace a lost tome

    // Tome of Attunement: opens the attunement menu anywhere (out of combat). Reward from Prove Your Worth.
    constexpr uint32 ITEM_ATTUNEMENT_TOME = 9100004;

    struct Attunement
    {
        uint32 Id;
        std::string Name;
        std::string Description;
        AttunementType Type;
        float Value;
        uint32 ClassMask;
        uint32 UnlockQuest;
    };

    std::vector<Attunement> AttunementStore;
    std::array<std::vector<uint32>, MAX_ATTUNEMENT_SLOTS> SlotQuests;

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
        std::array<int32, MAX_COMBAT_RATING> AppliedRating{}; // rating currently added, so it can be removed exactly
        uint32 RegenTimer = 0;
        // Hits waiting for elemental effects (handled on the player's next update, outside the damage code).
        std::vector<std::pair<ObjectGuid, uint32>> PendingHits;
    };

    PlayerAttunements* GetPlayerData(Player* player)
    {
        return player->CustomData.GetDefault<PlayerAttunements>(PLAYER_DATA_KEY);
    }

    // A slot is open once any of its quests is rewarded; slots open in order.
    uint8 GetSlotCount(Player const* player)
    {
        uint8 slots = 0;
        for (std::vector<uint32> const& quests : SlotQuests)
        {
            bool const open = std::any_of(quests.begin(), quests.end(),
                [player](uint32 questId) { return player->GetQuestRewardStatus(questId); });
            if (!open)
                break;

            ++slots;
        }

        return slots;
    }

    bool FitsSlot(Attunement const& attunement, uint8 slot)
    {
        bool const elemental = attunement.Type >= ATTUNEMENT_TYPE_LIGHTNING;
        return elemental == (slot == ELEMENTAL_SLOT);
    }

    std::string SlotLabel(uint8 slot)
    {
        return slot == ELEMENTAL_SLOT ? Acore::StringFormat("Slot {} (elemental)", slot + 1)
            : Acore::StringFormat("Slot {}", slot + 1);
    }

    bool IsAvailableTo(Player const* player, PlayerAttunements const* data, Attunement const& attunement)
    {
        if (attunement.ClassMask && !(attunement.ClassMask & player->getClassMask()))
            return false;

        if (!attunement.UnlockQuest || player->GetQuestRewardStatus(attunement.UnlockQuest))
            return true;

        return data->Discovered.count(attunement.Id) > 0;
    }

    void LoadAttunements()
    {
        AttunementStore.clear();
        for (std::vector<uint32>& quests : SlotQuests)
            quests.clear();

        if (QueryResult result = WorldDatabase.Query(
            "SELECT ID, Name, Description, Type, Value, ClassMask, UnlockQuest FROM mod_attunement "
            "ORDER BY SortOrder, ID"))
        {
            do
            {
                Field* fields = result->Fetch();
                Attunement attunement;
                attunement.Id = fields[0].Get<uint32>();
                attunement.Name = fields[1].Get<std::string>();
                attunement.Description = fields[2].Get<std::string>();
                uint8 const type = fields[3].Get<uint8>();
                attunement.Value = fields[4].Get<float>();
                attunement.ClassMask = fields[5].Get<uint32>();
                attunement.UnlockQuest = fields[6].Get<uint32>();

                if (!attunement.Id || attunement.Id >= ACTION_CLEAR_SLOT)
                {
                    LOG_ERROR("module", "Attunement {} has an ID outside 1-{}, skipped.", attunement.Id,
                        ACTION_CLEAR_SLOT - 1);
                    continue;
                }

                if (type < ATTUNEMENT_TYPE_HASTE || type > ATTUNEMENT_TYPE_FROST)
                {
                    LOG_ERROR("module", "Attunement {} ({}) has unknown Type {}, skipped.", attunement.Id,
                        attunement.Name, type);
                    continue;
                }

                attunement.Type = AttunementType(type);
                AttunementStore.push_back(std::move(attunement));
            } while (result->NextRow());
        }

        uint32 slotQuestCount = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT Slot, QuestID FROM mod_attunement_slot_quest"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint8 const slot = fields[0].Get<uint8>();
                if (slot < 1 || slot > MAX_ATTUNEMENT_SLOTS)
                {
                    LOG_ERROR("module", "mod_attunement_slot_quest has Slot {} (must be 1-{}), skipped.", slot,
                        MAX_ATTUNEMENT_SLOTS);
                    continue;
                }

                SlotQuests[slot - 1].push_back(fields[1].Get<uint32>());
                ++slotQuestCount;
            } while (result->NextRow());
        }

        LOG_INFO("server.loading", ">> Loaded {} attunements and {} attunement slot quests", AttunementStore.size(),
            slotQuestCount);
    }

    void ApplyRating(Player* player, PlayerAttunements* data, CombatRating rating, float percent)
    {
        // The rating that gives this percentage at the player's current level.
        float const percentPerRating = player->GetRatingMultiplier(rating);
        if (percentPerRating <= 0.0f)
            return;

        int32 const amount = std::max<int32>(1, int32(std::lround(percent / percentPerRating)));
        player->ApplyRatingMod(rating, amount, true);
        data->AppliedRating[rating] += amount;
    }

    void RemoveBonuses(Player* player, PlayerAttunements* data)
    {
        for (uint8 rating = 0; rating < MAX_COMBAT_RATING; ++rating)
        {
            if (data->AppliedRating[rating])
            {
                player->ApplyRatingMod(CombatRating(rating), data->AppliedRating[rating], false);
                data->AppliedRating[rating] = 0;
            }
        }
    }

    // Shows one buff per active attunement type and removes the rest. Safe to call often: it only changes what's
    // wrong, and puts back an icon that was lost (for example while dead, when it can't be added).
    void UpdateBuffIcons(Player* player, PlayerAttunements const* data)
    {
        std::array<bool, BUFF_SPELLS.size()> wanted{};
        uint8 const slots = GetSlotCount(player);
        for (uint8 slot = 0; slot < slots; ++slot)
            if (Attunement const* attunement = GetAttunement(data->Active[slot]))
                wanted[attunement->Type - ATTUNEMENT_TYPE_HASTE] = true;

        for (std::size_t i = 0; i < BUFF_SPELLS.size(); ++i)
        {
            bool const has = player->HasAura(BUFF_SPELLS[i]);
            if (wanted[i] && !has && player->IsAlive())
                player->AddAura(BUFF_SPELLS[i], player);
            else if (!wanted[i] && has)
                player->RemoveAurasDueToSpell(BUFF_SPELLS[i]);
        }
    }

    // Recalculates every rating bonus from the active attunements. Call after any change in choice or level.
    void RefreshBonuses(Player* player, PlayerAttunements* data)
    {
        RemoveBonuses(player, data);

        uint8 const slots = GetSlotCount(player);
        for (uint8 slot = 0; slot < slots; ++slot)
        {
            Attunement const* attunement = GetAttunement(data->Active[slot]);
            if (!attunement)
                continue;

            if (attunement->Type == ATTUNEMENT_TYPE_HASTE)
            {
                for (CombatRating rating : HASTE_RATINGS)
                    ApplyRating(player, data, rating, attunement->Value);
            }
            else if (attunement->Type == ATTUNEMENT_TYPE_CRIT)
            {
                for (CombatRating rating : CRIT_RATINGS)
                    ApplyRating(player, data, rating, attunement->Value);
            }
        }

        UpdateBuffIcons(player, data);
    }

    bool ProcessingElementalHits = false; // set while our own effect spells deal damage, so they don't trigger again

    bool HasElementalAttunement(Player* player, PlayerAttunements const* data)
    {
        uint8 const slots = GetSlotCount(player);
        for (uint8 slot = 0; slot < slots; ++slot)
            if (Attunement const* attunement = GetAttunement(data->Active[slot]))
                if (attunement->Type >= ATTUNEMENT_TYPE_LIGHTNING)
                    return true;

        return false;
    }

    bool IsElementalTarget(Player* player, Unit* target)
    {
        return target && target->IsAlive() && !target->IsControlledByPlayer() && player->IsValidAttackTarget(target);
    }

    // The nearest enemy within LIGHTNING_JUMP_RANGE of 'from' that hasn't been struck yet.
    Unit* FindLightningJump(Player* player, Unit* from, std::vector<ObjectGuid> const& struck)
    {
        std::list<Unit*> nearby;
        Acore::AnyUnfriendlyUnitInObjectRangeCheck check(from, player, LIGHTNING_JUMP_RANGE);
        Acore::UnitListSearcher<Acore::AnyUnfriendlyUnitInObjectRangeCheck> searcher(from, nearby, check);
        Cell::VisitObjects(from, searcher, LIGHTNING_JUMP_RANGE);

        Unit* best = nullptr;
        for (Unit* unit : nearby)
        {
            if (std::find(struck.begin(), struck.end(), unit->GetGUID()) != struck.end())
                continue;

            if (!IsElementalTarget(player, unit) || (!unit->IsInCombat() && !unit->IsHostileTo(player)))
                continue;

            if (!best || from->GetDistance(unit) < from->GetDistance(best))
                best = unit;
        }

        return best;
    }

    void CastWithAmount(Player* player, Unit* target, uint32 spellId, int32 amount)
    {
        if (amount)
            player->CastCustomSpell(target, spellId, &amount, nullptr, nullptr, true);
    }

    void DoLightning(Player* player, Unit* target, uint32 damage, float chance)
    {
        if (!roll_chance_f(chance))
            return;

        int32 const strike = std::max<int32>(1, int32(damage * LIGHTNING_STRIKE_PCT / 100.0f));
        CastWithAmount(player, target, SPELL_LIGHTNING_STRIKE, strike);

        std::vector<ObjectGuid> struck = { target->GetGUID() };
        Unit* from = target;
        for (float pct : LIGHTNING_JUMP_PCT)
        {
            Unit* next = FindLightningJump(player, from, struck);
            if (!next)
                break;

            CastWithAmount(player, next, SPELL_LIGHTNING_STRIKE, std::max<int32>(1, int32(strike * pct / 100.0f)));
            struck.push_back(next->GetGUID());
            from = next;
        }
    }

    // Searing Flames on every hit. Burning is only (re)applied when the target isn't already burning harder, so a
    // weak hit can't replace a strong burn or keep resetting its timer.
    void DoFire(Player* player, Unit* target, uint32 damage, float percent)
    {
        CastWithAmount(player, target, SPELL_SEARING_FLAMES, int32(damage * percent / 100.0f));
        if (!target->IsAlive())
            return;

        int32 const tick = int32(damage * FIRE_BURN_PCT / 100.0f / FIRE_BURN_TICKS);
        if (Aura* burning = target->GetAura(SPELL_BURNING, player->GetGUID()))
            if (AuraEffect* effect = burning->GetEffect(EFFECT_0))
                if (effect->GetAmount() >= tick)
                    return;

        CastWithAmount(player, target, SPELL_BURNING, tick);
    }

    void DoFrost(Player* player, Unit* target, float slowPercent)
    {
        if (target->HasAura(SPELL_FROZEN, player->GetGUID()))
            return;

        CastWithAmount(player, target, SPELL_CHILLED, -std::max<int32>(1, int32(slowPercent)));

        Aura* chill = target->GetAura(SPELL_CHILLED, player->GetGUID());
        if (chill && chill->GetStackAmount() >= FREEZE_STACKS)
        {
            target->RemoveAurasDueToSpell(SPELL_CHILLED, player->GetGUID());
            player->CastSpell(target, SPELL_FROZEN, true);
        }
    }

    void ProcessElementalHits(Player* player, PlayerAttunements* data)
    {
        std::vector<std::pair<ObjectGuid, uint32>> hits;
        hits.swap(data->PendingHits);
        if (!player->IsAlive() || !player->IsInWorld())
            return;

        ProcessingElementalHits = true;
        uint8 const slots = GetSlotCount(player);
        for (auto const& [guid, damage] : hits)
        {
            for (uint8 slot = 0; slot < slots; ++slot)
            {
                Unit* target = ObjectAccessor::GetUnit(*player, guid);
                if (!IsElementalTarget(player, target))
                    break;

                Attunement const* attunement = GetAttunement(data->Active[slot]);
                if (!attunement)
                    continue;

                switch (attunement->Type)
                {
                    case ATTUNEMENT_TYPE_LIGHTNING:
                        DoLightning(player, target, damage, attunement->Value);
                        break;
                    case ATTUNEMENT_TYPE_FIRE:
                        DoFire(player, target, damage, attunement->Value);
                        break;
                    case ATTUNEMENT_TYPE_FROST:
                        DoFrost(player, target, attunement->Value);
                        break;
                    default:
                        break;
                }
            }
        }
        ProcessingElementalHits = false;
    }

    float GetRegenPercent(Player* player, PlayerAttunements const* data)
    {
        float percent = 0.0f;
        uint8 const slots = GetSlotCount(player);
        for (uint8 slot = 0; slot < slots; ++slot)
            if (Attunement const* attunement = GetAttunement(data->Active[slot]))
                if (attunement->Type == ATTUNEMENT_TYPE_REGEN)
                    percent += attunement->Value;

        return percent;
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
            if (slot >= slots || !attunement || !IsAvailableTo(player, data, *attunement) ||
                !FitsSlot(*attunement, slot))
                data->Active[slot] = 0;
        }

        RefreshBonuses(player, data);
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

        RefreshBonuses(player, data);
    }

    void ShowMainMenu(Player* player, Object* source)
    {
        PlayerAttunements* data = GetPlayerData(player);
        ClearGossipMenuFor(player);

        // Keepers also give and take quests.
        if (Creature* creature = source->ToCreature())
            if (creature->IsQuestGiver())
                player->PrepareQuestMenu(creature->GetGUID());

        uint8 const slots = GetSlotCount(player);
        if (!slots)
        {
            AddGossipItemFor(player, GOSSIP_ICON_CHAT,
                "You haven't been attuned yet. Complete Prove Your Worth to earn your first attunement.",
                SENDER_MAIN, ACTION_CLOSE);
            SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, source->GetGUID());
            return;
        }

        for (uint8 slot = 0; slot < MAX_ATTUNEMENT_SLOTS; ++slot)
        {
            if (slot >= slots)
            {
                AddGossipItemFor(player, GOSSIP_ICON_CHAT, SlotLabel(slot) + ": locked", SENDER_MAIN, ACTION_CLOSE);
                continue;
            }

            Attunement const* active = GetAttunement(data->Active[slot]);
            AddGossipItemFor(player, GOSSIP_ICON_TRAINER,
                SlotLabel(slot) + ": " + (active ? active->Name : std::string("empty")),
                SENDER_MAIN, ACTION_SLOT_BASE + slot);
        }

        // Keepers replace a lost tome.
        if (source->ToCreature() && !player->HasItemCount(ITEM_ATTUNEMENT_TOME, 1, true))
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "I need a Tome of Attunement.", SENDER_MAIN, ACTION_NEW_TOME);

        SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, source->GetGUID());
    }

    void ShowSlotMenu(Player* player, Object* source, uint8 slot)
    {
        PlayerAttunements* data = GetPlayerData(player);
        ClearGossipMenuFor(player);

        for (Attunement const& attunement : AttunementStore)
        {
            if (!IsAvailableTo(player, data, attunement) || !FitsSlot(attunement, slot))
                continue;

            std::string text = Acore::StringFormat("{}: {}", attunement.Name, attunement.Description);
            if (data->Active[slot] == attunement.Id)
                text += " (active)";

            AddGossipItemFor(player, GOSSIP_ICON_TRAINER, text, SENDER_SLOT_BASE + slot, attunement.Id);
        }

        if (data->Active[slot])
            AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Clear this slot", SENDER_SLOT_BASE + slot, ACTION_CLEAR_SLOT);

        AddGossipItemFor(player, GOSSIP_ICON_CHAT, "Back", SENDER_MAIN, ACTION_BACK);
        SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, source->GetGUID());
    }

    void HandleMenuSelect(Player* player, Object* source, uint32 sender, uint32 action)
    {
        if (sender == SENDER_MAIN)
        {
            if (action == ACTION_CLOSE)
                CloseGossipMenuFor(player);
            else if (action == ACTION_NEW_TOME)
            {
                if (GetSlotCount(player) && !player->HasItemCount(ITEM_ATTUNEMENT_TOME, 1, true))
                    player->AddItem(ITEM_ATTUNEMENT_TOME, 1);
                CloseGossipMenuFor(player);
            }
            else if (action == ACTION_BACK)
                ShowMainMenu(player, source);
            else if (action >= ACTION_SLOT_BASE && action < ACTION_SLOT_BASE + GetSlotCount(player))
                ShowSlotMenu(player, source, uint8(action - ACTION_SLOT_BASE));
            else
                CloseGossipMenuFor(player);

            return;
        }

        if (sender < SENDER_SLOT_BASE || sender >= SENDER_SLOT_BASE + GetSlotCount(player))
        {
            CloseGossipMenuFor(player);
            return;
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
            if (IsAvailableTo(player, data, *attunement) && FitsSlot(*attunement, slot))
            {
                SetActive(player, data, slot, attunement->Id);
                chat.SendSysMessage(Acore::StringFormat("Attunement slot {}: {}.", slot + 1, attunement->Name));

                for (uint32 questId : ATTUNEMENT_INTRO_QUESTS)
                    if (player->GetQuestStatus(questId) == QUEST_STATUS_INCOMPLETE)
                        player->AreaExploredOrEventHappens(questId);
            }
        }

        ShowMainMenu(player, source);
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
        HandleMenuSelect(player, creature, sender, action);
        return true;
    }
};

class player_attunements : public PlayerScript
{
public:
    player_attunements() : PlayerScript("player_attunements",
        { PLAYERHOOK_ON_LOGIN, PLAYERHOOK_ON_DELETE, PLAYERHOOK_ON_LEVEL_CHANGED, PLAYERHOOK_ON_UPDATE }) { }

    void OnPlayerLogin(Player* player) override
    {
        LoadPlayerAttunements(player);
    }

    void OnPlayerDelete(ObjectGuid guid, uint32 /*accountId*/) override
    {
        CharacterDatabase.Execute("DELETE FROM mod_attunement_active WHERE guid = {}", guid.GetCounter());
        CharacterDatabase.Execute("DELETE FROM mod_attunement_discovered WHERE guid = {}", guid.GetCounter());
    }

    // Rating per percent changes with level, so recalculate to keep the same percentage.
    void OnPlayerLevelChanged(Player* player, uint8 /*oldLevel*/) override
    {
        if (PlayerAttunements* data = player->CustomData.Get<PlayerAttunements>(PLAYER_DATA_KEY))
            RefreshBonuses(player, data);
    }

    void OnPlayerUpdate(Player* player, uint32 diff) override
    {
        PlayerAttunements* data = player->CustomData.Get<PlayerAttunements>(PLAYER_DATA_KEY);
        if (!data)
            return;

        if (!data->PendingHits.empty())
            ProcessElementalHits(player, data);

        data->RegenTimer += diff;
        if (data->RegenTimer < REGEN_INTERVAL_MS)
            return;

        data->RegenTimer = 0;
        UpdateBuffIcons(player, data);
        if (!player->IsAlive())
            return;

        float const percent = GetRegenPercent(player, data);
        if (percent <= 0.0f)
            return;

        if (player->GetHealth() < player->GetMaxHealth())
            player->ModifyHealth(int32(player->GetMaxHealth() * percent / 100.0f));

        uint32 const maxMana = player->GetMaxPower(POWER_MANA);
        if (maxMana && player->GetPower(POWER_MANA) < maxMana)
            player->ModifyPower(POWER_MANA, int32(maxMana * percent / 100.0f));
    }
};

class world_attunements : public WorldScript
{
public:
    world_attunements() : WorldScript("world_attunements", { WORLDHOOK_ON_STARTUP }) { }

    void OnStartup() override
    {
        LoadAttunements();
    }
};

class unit_attunements : public UnitScript
{
public:
    unit_attunements() : UnitScript("unit_attunements") { }

    // Called for every damage dealt. Direct hits by a player with an elemental attunement are queued; the effects
    // are cast on the player's next update.
    uint32 DealDamage(Unit* attacker, Unit* victim, uint32 damage, DamageEffectType damageType) override
    {
        if (ProcessingElementalHits || !damage || !attacker || !victim || attacker == victim || !attacker->IsPlayer())
            return damage;

        if (damageType != DIRECT_DAMAGE && damageType != SPELL_DIRECT_DAMAGE)
            return damage;

        Player* player = attacker->ToPlayer();
        PlayerAttunements* data = player->CustomData.Get<PlayerAttunements>(PLAYER_DATA_KEY);
        if (!data || data->PendingHits.size() >= MAX_PENDING_HITS || !HasElementalAttunement(player, data))
            return damage;

        data->PendingHits.emplace_back(victim->GetGUID(), damage);
        return damage;
    }
};

class item_attunement_tome : public ItemScript
{
public:
    item_attunement_tome() : ItemScript("item_attunement_tome") { }

    bool OnUse(Player* player, Item* item, SpellCastTargets const& /*targets*/) override
    {
        if (player->IsInCombat())
            ChatHandler(player->GetSession()).SendSysMessage("You can't change attunements in combat.");
        else
            ShowMainMenu(player, item);

        return true; // never cast the item's spell
    }

    void OnGossipSelect(Player* player, Item* item, uint32 sender, uint32 action) override
    {
        if (player->IsInCombat())
        {
            CloseGossipMenuFor(player);
            return;
        }

        HandleMenuSelect(player, item, sender, action);
    }
};

void AddSC_attunements()
{
    new npc_attunement_keeper();
    new player_attunements();
    new world_attunements();
    new unit_attunements();
    new item_attunement_tome();
}
