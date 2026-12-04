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
#include "PlayerScript.h"
#include <array>

// Every new character starts with all 11 primary professions at Apprentice (skill cap 75). Fishing, Cooking and
// First Aid are left out. Professions are taught on first login rather than through playercreateinfo_spell_custom
// because a profession rank is granted by casting it, which needs the character to be in the world.
// MaxPrimaryTradeSkill must be 11 in worldserver.conf, or the professions use up the character's profession slots.

namespace
{
    constexpr std::array<uint32, 11> ApprenticeProfessionSpells =
    {{
        2259,  // Alchemy
        2018,  // Blacksmithing
        7411,  // Enchanting
        4036,  // Engineering
        2366,  // Herbalism
        45357, // Inscription
        25229, // Jewelcrafting
        2108,  // Leatherworking
        2575,  // Mining
        8613,  // Skinning
        3908,  // Tailoring
    }};
}

class player_starting_professions : public PlayerScript
{
public:
    player_starting_professions() : PlayerScript("player_starting_professions", { PLAYERHOOK_ON_FIRST_LOGIN }) { }

    void OnPlayerFirstLogin(Player* player) override
    {
        for (uint32 spellId : ApprenticeProfessionSpells)
            if (!player->HasSpell(spellId))
                player->learnSpell(spellId);
    }
};

void AddSC_player_starting_professions()
{
    new player_starting_professions();
}
