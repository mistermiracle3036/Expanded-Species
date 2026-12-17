-- Source: official-stats | Gen 5 | PBS/pokemon.txt [600] and PBS/tm.txt | Dex: open
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_STARYU / MAGNEMITE
-- shiny index order by pixel correspondence
-- open dex text, pending developer
-- Dropped level: CHARGE, CHARGEBEAM, METALSOUND, AUTOTOMIZE, DISCHARGE, GEARGRIND, SHIFTGEAR
-- Dropped tmhm: SIGNALBEAM, WILDCHARGE, VOLTSWITCH, SHOCKWAVE, CHARGEBEAM, MAGNETRISE, UPROAR, FACADE, ROUND, CONFIDE, RECYCLE, ALLYSWITCH, GRAVITY, MAGICCOAT, TELEKINESIS, ROCKPOLISH, FLASHCANNON, IRONDEFENSE, STEELBEAM, STEELROLLER, ASSURANCE, RISINGVOLTAGE, POWERGEM
return {
  {
    id = "KLANG",
    slug = "klang",
    name = "KLANG",
    dex = 600,
    types = {"STEEL"},
    baseStats = {hp = 60, attack = 80, defense = 95, specialAttack = 70, specialDefense = 85, speed = 50},
    catchRate = 60,
    baseExp = 154,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "THUNDERSHOCK"}, {level = 1, move = "VICEGRIP"}, {level = 1, move = "BIND"}, {level = 28, move = "SCREECH"}, {level = 36, move = "LOCK_ON"}, {level = 48, move = "ZAP_CANNON"}, {level = 54, move = "HYPER_BEAM"}},
    tmhm = {"THUNDERBOLT", "THUNDER_WAVE", "ROCK_SMASH", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "BIND", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "SANDSTORM", "ENDURE", "SCREECH"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "KLINKLANG", level = 49}},
    items = {},
    cryBase = "MAGNEMITE",
    palette = {normal = {{152, 141, 167}, {0, 175, 148}}, shiny = {{99, 113, 94}, {100, 177, 0}}},
    dexEntry = {kind = "GEAR", heightFt = 2, heightIn = 0, weightLbs = 112.4, text = "A minigear and big<NEXT>gear make up its<NEXT>body. If the", text2 = "minigear it fires<NEXT>at a foe doesn't<NEXT>return, it dies."},
    entry_key = "pokemon:klang:default:art:default",
    source = "official-stats",
  }
}
