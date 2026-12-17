-- Source: official-stats | Gen 5 | PBS/pokemon.txt [599] and PBS/tm.txt | Dex: white
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_STARYU / MAGNEMITE
-- shiny index order by pixel correspondence
-- Dropped level: CHARGE, CHARGEBEAM, METALSOUND, AUTOTOMIZE, DISCHARGE, GEARGRIND, SHIFTGEAR
-- Dropped tmhm: SIGNALBEAM, WILDCHARGE, VOLTSWITCH, SHOCKWAVE, CHARGEBEAM, MAGNETRISE, UPROAR, FACADE, ROUND, CONFIDE, RECYCLE, GRAVITY, MAGICCOAT, TELEKINESIS, ROCKPOLISH, FLASHCANNON, IRONDEFENSE, STEELBEAM, STEELROLLER, ASSURANCE, RISINGVOLTAGE, POWERGEM
return {
  {
    id = "KLINK",
    slug = "klink",
    name = "KLINK",
    dex = 599,
    types = {"STEEL"},
    baseStats = {hp = 40, attack = 55, defense = 70, specialAttack = 45, specialDefense = 60, speed = 30},
    catchRate = 130,
    baseExp = 60,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "THUNDERSHOCK"}, {level = 1, move = "VICEGRIP"}, {level = 4, move = "BIND"}, {level = 28, move = "SCREECH"}, {level = 36, move = "LOCK_ON"}, {level = 44, move = "ZAP_CANNON"}, {level = 48, move = "HYPER_BEAM"}},
    tmhm = {"THUNDERBOLT", "THUNDER_WAVE", "ROCK_SMASH", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "BIND", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "SANDSTORM", "ENDURE", "SCREECH"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "KLANG", level = 38}},
    items = {},
    cryBase = "MAGNEMITE",
    palette = {normal = {{152, 141, 167}, {0, 175, 148}}, shiny = {{99, 113, 94}, {100, 177, 0}}},
    dexEntry = {kind = "GEAR", heightFt = 1, heightIn = 0, weightLbs = 46.3, text = "Interlocking<NEXT>two bodies and<NEXT>spinning around", text2 = "generates the<NEXT>energy they need<NEXT>to live."},
    entry_key = "pokemon:klink:default:art:default",
    source = "official-stats",
  }
}
