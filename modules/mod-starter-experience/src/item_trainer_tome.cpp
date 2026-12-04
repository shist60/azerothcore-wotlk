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

#include "Creature.h"
#include "GossipDef.h"
#include "Item.h"
#include "ItemScript.h"
#include "Log.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "ScriptedGossip.h"
#include "TemporarySummon.h"
#include "WorldSession.h"
#include <array>

// Trainer's Tome (item 9100001): opens any profession trainer, or the player's class trainer, from the bags.
// Training needs a trainer NPC within talking range, so picking a trainer summons an invisible one that only
// this player can see, follows them, and opens its training window. Creatures and item are in
// data/sql/db-world/mod_starter_experience_03_trainer_tome.sql.

namespace
{
    // Class trainers are entry 9100120 + class id.
    constexpr uint32 CLASS_TRAINER_ENTRY_BASE = 9100120;

    constexpr uint32 TRAINER_LIFETIME_MS = 5 * 60 * 1000;

    struct ProfessionTrainer
    {
        uint32 Entry;
        char const* Name;
    };

    constexpr std::array<ProfessionTrainer, 14> ProfessionTrainers =
    {{
        { 9100101, "Alchemy" },
        { 9100102, "Blacksmithing" },
        { 9100103, "Cooking" },
        { 9100104, "Enchanting" },
        { 9100105, "Engineering" },
        { 9100106, "First Aid" },
        { 9100107, "Fishing" },
        { 9100108, "Herbalism" },
        { 9100109, "Inscription" },
        { 9100110, "Jewelcrafting" },
        { 9100111, "Leatherworking" },
        { 9100112, "Mining" },
        { 9100113, "Skinning" },
        { 9100114, "Tailoring" },
    }};

    char const* GetClassTrainerName(uint8 classId)
    {
        switch (classId)
        {
            case CLASS_WARRIOR:      return "Warrior Trainer";
            case CLASS_PALADIN:      return "Paladin Trainer";
            case CLASS_HUNTER:       return "Hunter Trainer";
            case CLASS_ROGUE:        return "Rogue Trainer";
            case CLASS_PRIEST:       return "Priest Trainer";
            case CLASS_DEATH_KNIGHT: return "Death Knight Trainer";
            case CLASS_SHAMAN:       return "Shaman Trainer";
            case CLASS_MAGE:         return "Mage Trainer";
            case CLASS_WARLOCK:      return "Warlock Trainer";
            case CLASS_DRUID:        return "Druid Trainer";
            default:                 return nullptr;
        }
    }

    // Remembers the player's current invisible trainer so picking another one replaces it.
    struct TomeTrainerData : public DataMap::Base
    {
        ObjectGuid TrainerGuid;
    };

    bool IsOfferedTo(Player const* player, uint32 entry)
    {
        if (entry == CLASS_TRAINER_ENTRY_BASE + player->getClass())
            return GetClassTrainerName(player->getClass()) != nullptr;

        for (ProfessionTrainer const& trainer : ProfessionTrainers)
            if (trainer.Entry == entry)
                return true;

        return false;
    }

    void OpenTrainer(Player* player, uint32 entry)
    {
        TomeTrainerData* data = player->CustomData.GetDefault<TomeTrainerData>("TrainerTome");
        if (Creature* previous = ObjectAccessor::GetCreature(*player, data->TrainerGuid))
            previous->DespawnOrUnsummon();

        TempSummon* trainer = player->SummonCreature(entry, player->GetPositionX(), player->GetPositionY(),
            player->GetPositionZ(), player->GetOrientation(), TEMPSUMMON_TIMED_DESPAWN, TRAINER_LIFETIME_MS,
            nullptr, true);
        if (!trainer)
        {
            LOG_ERROR("module", "Trainer's Tome: could not summon trainer {} for {}", entry, player->GetName());
            return;
        }

        // The client may refuse to open a trainer it can't select. Only this player can see it anyway.
        trainer->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);

        data->TrainerGuid = trainer->GetGUID();
        trainer->GetMotionMaster()->MoveFollow(player, 0.0f, 0.0f);
        LOG_INFO("module", "Trainer's Tome: summoned trainer {} for {}", entry, player->GetName());

        // The client ignores a training list from a creature it doesn't know about yet, and normally only
        // hears about new nearby objects on the next periodic visibility update. Tell it about the trainer now.
        player->UpdateVisibilityOf(trainer);

        ObjectGuid const playerGuid = player->GetGUID();
        trainer->m_Events.AddEventAtOffset([trainer, playerGuid]()
        {
            if (Player* owner = ObjectAccessor::GetPlayer(*trainer, playerGuid))
            {
                LOG_INFO("module", "Trainer's Tome: opening trainer {} for {}", trainer->GetEntry(), owner->GetName());
                owner->GetSession()->SendTrainerList(trainer);
            }
        }, 500ms);
    }
}

class item_trainer_tome : public ItemScript
{
public:
    item_trainer_tome() : ItemScript("item_trainer_tome") { }

    bool OnUse(Player* player, Item* item, SpellCastTargets const& /*targets*/) override
    {
        // Release the item in the client without an error: its spell (483, only there so the client lets
        // the item be used) is never cast. This is how the core itself releases an item it won't cast.
        player->SendEquipError(EQUIP_ERR_NONE, item, nullptr);

        ClearGossipMenuFor(player);

        if (char const* classTrainer = GetClassTrainerName(player->getClass()))
            AddGossipItemFor(player, GOSSIP_ICON_TRAINER, classTrainer, GOSSIP_SENDER_MAIN,
                CLASS_TRAINER_ENTRY_BASE + player->getClass());

        for (ProfessionTrainer const& trainer : ProfessionTrainers)
            AddGossipItemFor(player, GOSSIP_ICON_TRAINER, trainer.Name, GOSSIP_SENDER_MAIN, trainer.Entry);

        SendGossipMenuFor(player, DEFAULT_GOSSIP_MESSAGE, item->GetGUID());
        return true;
    }

    void OnGossipSelect(Player* player, Item* /*item*/, uint32 sender, uint32 action) override
    {
        CloseGossipMenuFor(player);

        if (sender != GOSSIP_SENDER_MAIN || !IsOfferedTo(player, action))
            return;

        OpenTrainer(player, action);
    }
};

void AddSC_item_trainer_tome()
{
    new item_trainer_tome();
}
