-- Source: official-stats
-- Dex source: diamond. National dex reference only.
-- Art: bloodless (front), bloodless (back)
-- Proposed icon ICON_MONSTER, cryBase SEEL.
-- Kit ability slots differ from current reference
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: AQUA_JET, BRINE, WAVE_CRASH
return {
  {
    id = "EMPOLEON",
    slug = "empoleon",
    name = "EMPOLEON",
    dex = 395,
    types = {"WATER", "STEEL"},
    baseStats = {hp = 84, attack = 86, defense = 88, specialAttack = 111, specialDefense = 101, speed = 60},
    catchRate = 45,
    baseExp = 239,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 31,
    eggGroups = {"EGG_WATER_1", "EGG_GROUND"},
    eggGroupsRaw = 37,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 1, move = "WATER_GUN"}, {level = 1, move = "METAL_CLAW"}, {level = 11, move = "SWORDS_DANCE"}, {level = 15, move = "PECK"}, {level = 19, move = "BUBBLEBEAM"}, {level = 24, move = "SWAGGER"}, {level = 28, move = "FURY_ATTACK"}, {level = 39, move = "WHIRLPOOL"}, {level = 46, move = "MIST"}, {level = 52, move = "DRILL_PECK"}, {level = 59, move = "HYDRO_PUMP"}},
    tmhm = {"ROCK_SMASH", "EARTHQUAKE", "BLIZZARD", "ICE_BEAM", "ICY_WIND", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "TOXIC", "REST", "ROCK_SLIDE", "STEEL_WING", "SURF", "WATERFALL", "RAIN_DANCE", "ENDURE", "WHIRLPOOL", "DIG"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "SEEL",
    palette = {normal = {{245, 189, 48}, {80, 136, 224}}, shiny = {{216, 224, 40}, {96, 192, 192}}},
    dexEntry = {kind = "EMPEROR", heightFt = 5, heightIn = 7, weightLbs = 186.3, text = "The three horns<NEXT>that extend from<NEXT>its beak attest to", text2 = "its power. The<NEXT>leader has the<NEXT>biggest horns."},
    entry_key = "pokemon:empoleon:default:art:default",
    source = "official-stats",
  }
}
