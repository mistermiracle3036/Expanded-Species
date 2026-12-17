-- Source: official-stats | Gen 5 | PBS/pokemon.txt [529] and PBS/tm.txt | Dex: black-2
-- Art: Nuuk
-- Proposed ICON_DIGLETT / DIGLETT
-- Dropped level: HONECLAWS, CRUSHCLAW, DRILLRUN
-- Dropped tmhm: XSCISSOR, FLING, BRICKBREAK, AERIALACE, SHADOWCLAW, EARTHPOWER, DRILLRUN, BULLDOZE, FACADE, ROUND, CONFIDE, POISONJAB, ROCKTOMB, STEALTHROCK, IRONDEFENSE, HIGHHORSEPOWER, MUDSHOT, SCORCHINGSANDS, SANDTOMB
-- Dropped egg: IRONDEFENSE, EARTHPOWER, CRUSHCLAW, METALSOUND, ROCKCLIMB
return {
  {
    id = "DRILBUR",
    slug = "drilbur",
    name = "DRILBUR",
    dex = 529,
    types = {"GROUND"},
    baseStats = {hp = 60, attack = 85, defense = 40, specialAttack = 30, specialDefense = 45, speed = 68},
    catchRate = 120,
    baseExp = 66,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "MUD_SLAP"}, {level = 1, move = "RAPID_SPIN"}, {level = 4, move = "SCRATCH"}, {level = 12, move = "FURY_SWIPES"}, {level = 16, move = "METAL_CLAW"}, {level = 20, move = "SANDSTORM"}, {level = 28, move = "ROCK_SLIDE"}, {level = 32, move = "DIG"}, {level = 36, move = "SWORDS_DANCE"}, {level = 44, move = "EARTHQUAKE"}, {level = 48, move = "FISSURE"}},
    tmhm = {"ROCK_SMASH", "EARTHQUAKE", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "SLUDGE_BOMB", "TOXIC", "REST", "ROCK_SLIDE", "SANDSTORM", "ENDURE", "DIG"},
    eggMoves = {"RAPID_SPIN", "SUBMISSION", "SKULL_BASH", "SLASH"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "EXCADRILL", level = 31}},
    items = {},
    cryBase = "DIGLETT",
    anim = {tiles = 7, play = {{254, 2}, {1, 6}, {2, 4}, {253, 1}, {1, 6}, {2, 24}}, idle = {{254, 3}, {3, 6}, {0, 6}, {253, 1}}},
    palette = {normal = {{255, 123, 189}, {99, 107, 181}}, shiny = {{123, 189, 255}, {189, 99, 148}}},
    dexEntry = {kind = "MOLE", heightFt = 1, heightIn = 0, weightLbs = 18.7, text = "By spinning its<NEXT>body, it can dig<NEXT>straight through", text2 = "the ground at a<NEXT>speed of 30 mph."},
    entry_key = "pokemon:drilbur:default:art:default",
    source = "official-stats",
  }
}
