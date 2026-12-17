-- Source: polished-crystal data/pokemon/base_stats/yanmega.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: bloodless (front), COMBOY (back)
-- Proposed icon ICON_BUG, cryBase YANMA.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: Yanma levels up knowing Ancient Power (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: NIGHT_SLASH, AIR_SLASH, BUG_BUZZ, UPROAR, BUG_BITE, FEINT, U_TURN
return {
  {
    id = "YANMEGA",
    slug = "yanmega",
    name = "YANMEGA",
    dex = 469,
    types = {"BUG", "FLYING"},
    baseStats = {hp = 86, attack = 76, defense = 86, specialAttack = 116, specialDefense = 56, speed = 95},
    catchRate = 30,
    baseExp = 180,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_BUG"},
    eggGroupsRaw = 51,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "DOUBLE_TEAM"}, {level = 14, move = "QUICK_ATTACK"}, {level = 17, move = "DETECT"}, {level = 22, move = "SUPERSONIC"}, {level = 33, move = "ANCIENTPOWER"}, {level = 43, move = "SLASH"}, {level = 46, move = "SCREECH"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "GIGA_DRAIN", "SOLARBEAM", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "DOUBLE_TEAM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "STEEL_WING", "LEECH_LIFE", "FLASH", "FLY", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "HEADBUTT", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {},
    evolutions = {},
    evolvesFrom = {{species = "YANMA", method = "EVOLVE_ES", conditions = {knowsMove = "ANCIENTPOWER"}}},
    items = {},
    cryBase = "YANMA",
    palette = {normal = {{64, 144, 56}, {216, 64, 48}}, shiny = {{72, 112, 160}, {224, 56, 144}}},
    dexEntry = {kind = "OGRE DARNER", heightFt = 6, heightIn = 3, weightLbs = 113.5, text = "Its jaw power is<NEXT>incredible. It is<NEXT>adept at biting", text2 = "apart foes while<NEXT>flying by at high<NEXT>speed."},
    entry_key = "pokemon:yanmega:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/yanmega.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
