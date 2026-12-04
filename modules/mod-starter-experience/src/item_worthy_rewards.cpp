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

#include "Player.h"
#include "SpellInfo.h"
#include "UnitScript.h"
#include <array>

// Prove Your Worth rewards (items 9100011-9100022): while equipped, each makes one starting ability deal 15% more
// damage, both its direct damage and any damage over time. Items are in
// data/sql/db-world/mod_starter_experience_10_worthy_rewards.sql and _11_worthy_weapons.sql.

namespace
{
    constexpr float WORTHY_DAMAGE_BONUS = 1.15f;

    struct WorthyReward
    {
        uint32 ItemEntry;
        uint32 FirstRankSpellId;
    };

    // Hunters and Shamans get a choice of reward, so their ability is listed once per item.
    constexpr std::array<WorthyReward, 12> WorthyRewards =
    {{
        { 9100011, 78    }, // Warrior: Greatsword of the Worthy, Heroic Strike
        { 9100012, 25742 }, // Paladin: Claymore of the Worthy, Seal of Righteousness (its damage spell)
        { 9100013, 1978  }, // Hunter: Longbow of the Worthy, Serpent Sting
        { 9100020, 1978  }, // Hunter: Rifle of the Worthy, Serpent Sting
        { 9100021, 1978  }, // Hunter: Crossbow of the Worthy, Serpent Sting
        { 9100014, 1752  }, // Rogue: Fang of the Worthy, Sinister Strike
        { 9100015, 585   }, // Priest: Crook of the Worthy, Smite
        { 9100016, 403   }, // Shaman: Ward of the Worthy (shield), Lightning Bolt
        { 9100022, 403   }, // Shaman: Totemstaff of the Worthy, Lightning Bolt
        { 9100017, 133   }, // Mage: Staff of the Worthy, Fireball
        { 9100018, 686   }, // Warlock: Dreadstaff of the Worthy, Shadow Bolt
        { 9100019, 5176  }, // Druid: Oakstaff of the Worthy, Wrath
    }};

    // True if the attacker is a player wearing the reward that boosts this spell, at any rank.
    bool HasWorthyBonus(Unit const* attacker, SpellInfo const* spellInfo)
    {
        if (!attacker || !spellInfo || !attacker->IsPlayer())
            return false;

        uint32 const firstRankId = spellInfo->GetFirstRankSpell()->Id;
        Player const* player = attacker->ToPlayer();
        for (WorthyReward const& reward : WorthyRewards)
            if (reward.FirstRankSpellId == firstRankId && player->HasItemOrGemWithIdEquipped(reward.ItemEntry, 1))
                return true;

        return false;
    }
}

class unit_worthy_rewards : public UnitScript
{
public:
    unit_worthy_rewards() : UnitScript("unit_worthy_rewards", true,
        { UNITHOOK_MODIFY_SPELL_DAMAGE_TAKEN, UNITHOOK_MODIFY_PERIODIC_DAMAGE_AURAS_TICK }) { }

    void ModifySpellDamageTaken(Unit* /*target*/, Unit* attacker, int32& damage, SpellInfo const* spellInfo) override
    {
        if (damage > 0 && HasWorthyBonus(attacker, spellInfo))
            damage = int32(damage * WORTHY_DAMAGE_BONUS);
    }

    void ModifyPeriodicDamageAurasTick(Unit* /*target*/, Unit* attacker, uint32& damage,
        SpellInfo const* spellInfo) override
    {
        if (HasWorthyBonus(attacker, spellInfo))
            damage = uint32(damage * WORTHY_DAMAGE_BONUS);
    }
};

void AddSC_unit_worthy_rewards()
{
    new unit_worthy_rewards();
}
