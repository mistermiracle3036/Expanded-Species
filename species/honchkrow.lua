-- Source: polished-crystal data/pokemon/base_stats/honchkrow.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_BIRD, cryBase MURKROW.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASTONISH, SUCKER_PUNCH, NIGHT_SLASH, QUASH, NASTY_PLOT, FOUL_PLAY, DARK_PULSE, COMEUPPANCE
return {
  {
    id = "HONCHKROW",
    slug = "honchkrow",
    name = "HONCHKROW",
    dex = 430,
    types = {"DARK", "FLYING"},
    baseStats = {hp = 100, attack = 125, defense = 52, specialAttack = 105, specialDefense = 52, speed = 71},
    catchRate = 30,
    baseExp = 177,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_FLYING", "EGG_FLYING"},
    eggGroupsRaw = 68,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "WING_ATTACK"}, {level = 1, move = "HAZE"}, {level = 25, move = "SWAGGER"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "DOUBLE_TEAM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "STEEL_WING", "THUNDER_WAVE", "FLY", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "ICY_WIND", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "MURKROW",
    anim = {tiles = 7, play = {{0, 4}, {1, 52}, {254, 2}, {2, 8}, {3, 8}, {253, 3}}, idle = {{4, 16}}},
    palette = {normal = {{247, 181, 16}, {58, 66, 156}}, shiny = {{239, 247, 25}, {173, 41, 156}}},
    dexEntry = {kind = "BIG BOSS", heightFt = 2, heightIn = 11, weightLbs = 60.2, text = "It is merciless by<NEXT>nature. It is said<NEXT>that it never for-", text2 = "gives the mistakes<NEXT>of its Murkrow<NEXT>followers."},
    entry_key = "pokemon:honchkrow:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/honchkrow.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
