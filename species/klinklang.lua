-- Source: official-stats | Gen 5 | PBS/pokemon.txt [601] and PBS/tm.txt | Dex: white
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_STARYU / MAGNEMITE
-- shiny index order by pixel correspondence
-- Dropped level: GEARUP, MAGNETICFLUX, CHARGE, CHARGEBEAM, METALSOUND, AUTOTOMIZE, DISCHARGE, GEARGRIND, SHIFTGEAR, ELECTRICTERRAIN
-- Dropped tmhm: SIGNALBEAM, WILDCHARGE, VOLTSWITCH, SHOCKWAVE, CHARGEBEAM, MAGNETRISE, GIGAIMPACT, UPROAR, FACADE, ROUND, CONFIDE, RECYCLE, ALLYSWITCH, GRAVITY, MAGICCOAT, TELEKINESIS, TRICKROOM, ROCKPOLISH, FLASHCANNON, IRONDEFENSE, STEELBEAM, ELECTRICTERRAIN, STEELROLLER, ASSURANCE, RISINGVOLTAGE, POWERGEM
return {
  {
    id = "KLINKLANG",
    slug = "klinklang",
    name = "KLINKLANG",
    dex = 601,
    types = {"STEEL"},
    baseStats = {hp = 60, attack = 100, defense = 115, specialAttack = 70, specialDefense = 85, speed = 90},
    catchRate = 30,
    baseExp = 234,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "THUNDERSHOCK"}, {level = 1, move = "VICEGRIP"}, {level = 1, move = "BIND"}, {level = 28, move = "SCREECH"}, {level = 36, move = "LOCK_ON"}, {level = 48, move = "ZAP_CANNON"}, {level = 56, move = "HYPER_BEAM"}},
    tmhm = {"THUNDER", "THUNDERBOLT", "THUNDER_WAVE", "ROCK_SMASH", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "BIND", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "SANDSTORM", "ENDURE", "SCREECH"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "MAGNEMITE",
    palette = {normal = {{152, 141, 167}, {0, 175, 148}}, shiny = {{99, 113, 94}, {100, 177, 0}}},
    dexEntry = {kind = "GEAR", heightFt = 2, heightIn = 0, weightLbs = 178.6, text = "The gear with<NEXT>the red core is<NEXT>rotated at high", text2 = "speed for a rapid<NEXT>energy charge."},
    entry_key = "pokemon:klinklang:default:art:default",
    source = "official-stats",
  }
}
