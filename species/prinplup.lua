-- Source: official-stats
-- Dex source: diamond. National dex reference only.
-- Art: bloodless (front), bloodless (back)
-- Proposed icon ICON_MONSTER, cryBase SEEL.
-- Kit ability slots differ from current reference
-- Identical level-zero moves retained once at level one: METAL_CLAW
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: BRINE
return {
  {
    id = "PRINPLUP",
    slug = "prinplup",
    name = "PRINPLUP",
    dex = 394,
    types = {"WATER"},
    baseStats = {hp = 64, attack = 66, defense = 68, specialAttack = 81, specialDefense = 76, speed = 50},
    catchRate = 45,
    baseExp = 142,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 31,
    eggGroups = {"EGG_WATER_1", "EGG_GROUND"},
    eggGroupsRaw = 37,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "METAL_CLAW"}, {level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 1, move = "WATER_GUN"}, {level = 15, move = "PECK"}, {level = 19, move = "BUBBLEBEAM"}, {level = 24, move = "SWAGGER"}, {level = 28, move = "FURY_ATTACK"}, {level = 37, move = "WHIRLPOOL"}, {level = 42, move = "MIST"}, {level = 46, move = "DRILL_PECK"}, {level = 50, move = "HYDRO_PUMP"}},
    tmhm = {"ROCK_SMASH", "BLIZZARD", "ICE_BEAM", "ICY_WIND", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "SURF", "WATERFALL", "RAIN_DANCE", "ENDURE", "WHIRLPOOL", "DIG"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "EMPOLEON", level = 36}},
    items = {},
    cryBase = "SEEL",
    palette = {normal = {{243, 198, 64}, {90, 148, 238}}, shiny = {{216, 208, 64}, {120, 208, 208}}},
    dexEntry = {kind = "PENGUIN", heightFt = 2, heightIn = 7, weightLbs = 50.7, text = "It lives alone,<NEXT>away from others.<NEXT>Apparently, every", text2 = "one of them<NEXT>believes it is the<NEXT>most important."},
    entry_key = "pokemon:prinplup:default:art:default",
    source = "official-stats",
  }
}
