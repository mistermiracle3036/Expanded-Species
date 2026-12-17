-- Source: polished-crystal data/pokemon/base_stats/happiny.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: COMBOY (front), Taynathon (back)
-- Proposed icon ICON_CLEFAIRY, cryBase CHANSEY.
-- Official daytime level-up holding Oval Stone. Proposed daytime friendship, item unsupported
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: levels up holding an Oval Stone by day (Modern Battles' item table) (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: COPYCAT, DISARMING_VOICE, COVET
return {
  {
    id = "HAPPINY",
    slug = "happiny",
    name = "HAPPINY",
    dex = 440,
    types = {"NORMAL"},
    baseStats = {hp = 100, attack = 5, defense = 5, specialAttack = 15, specialDefense = 65, speed = 30},
    catchRate = 130,
    baseExp = 110,
    growthRate = "GROWTH_FAST",
    genderRatio = 254,
    eggGroups = {"EGG_NONE", "EGG_NONE"},
    eggGroupsRaw = 255,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "POUND"}, {level = 4, move = "DEFENSE_CURL"}, {level = 8, move = "SWEET_KISS"}, {level = 20, move = "CHARM"}},
    tmhm = {"TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "SAFEGUARD", "SOLARBEAM", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "DOUBLE_TEAM", "FLAMETHROWER", "FIRE_BLAST", "SUBSTITUTE", "REST", "ATTRACT", "FLASH", "THUNDER_WAVE", "CHARM", "COUNTER", "DEFENSE_CURL", "DREAM_EATER", "ENDURE", "HEADBUTT", "ICY_WIND", "ROLLOUT", "SEISMIC_TOSS", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {"HEAL_BELL"},
    evolutions = {},
    items = {},
    cryBase = "CHANSEY",
    palette = {normal = {{255, 129, 196}, {247, 61, 142}}, shiny = {{239, 193, 235}, {188, 121, 184}}},
    dexEntry = {kind = "PLAYHOUSE", heightFt = 2, heightIn = 0, weightLbs = 53.8, text = "It carries a<NEXT>round, egg-shaped<NEXT>rock in its belly", text2 = "pouch and gives<NEXT>the rock to its<NEXT>friends."},
    entry_key = "pokemon:happiny:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/happiny.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
