-- Source: polished-crystal data/pokemon/base_stats/ambipom.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Scarlax via Polished Crystal (front), Scarlax via Polished Crystal (back), Scarlax via Polished Crystal (animation)
-- Proposed icon ICON_MONSTER, cryBase AIPOM.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: Aipom levels up knowing Double Hit (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASTONISH, TICKLE, DOUBLE_HIT, FLING, NASTY_PLOT, LAST_RESORT
return {
  {
    id = "AMBIPOM",
    slug = "ambipom",
    name = "AMBIPOM",
    dex = 424,
    types = {"NORMAL"},
    baseStats = {hp = 75, attack = 100, defense = 66, specialAttack = 60, specialDefense = 66, speed = 115},
    catchRate = 45,
    baseExp = 169,
    growthRate = "GROWTH_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "SCRATCH"}, {level = 1, move = "SAND_ATTACK"}, {level = 1, move = "TAIL_WHIP"}, {level = 11, move = "BATON_PASS"}, {level = 18, move = "FURY_SWIPES"}, {level = 22, move = "SWIFT"}, {level = 25, move = "SCREECH"}, {level = 29, move = "AGILITY"}},
    tmhm = {"DYNAMICPUNCH", "CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "SOLARBEAM", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "RETURN", "DIG", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "THUNDER_WAVE", "CUT", "STRENGTH", "AGILITY", "BATON_PASS", "BODY_SLAM", "COUNTER", "DEFENSE_CURL", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "FIRE_PUNCH", "HEADBUTT", "ICE_PUNCH", "SEISMIC_TOSS", "SLEEP_TALK", "SWAGGER", "THUNDERPUNCH", "ZAP_CANNON"},
    eggMoves = {},
    evolutions = {},
    evolvesFrom = {{species = "AIPOM", method = "EVOLVE_ES", conditions = {knowsMove = "DOUBLE_HIT"}}},
    items = {},
    cryBase = "AIPOM",
    anim = {tiles = 7, play = {{0, 7}, {1, 7}, {2, 7}, {3, 9}, {0, 7}, {2, 7}, {3, 9}, {0, 7}, {4, 7}, {0, 7}, {5, 7}}, idle = {{1, 7}, {2, 7}, {3, 9}, {1, 7}}},
    palette = {normal = {{239, 189, 99}, {99, 33, 123}}, shiny = {{206, 132, 148}, {181, 25, 206}}},
    dexEntry = {kind = "LONG TAIL", heightFt = 3, heightIn = 11, weightLbs = 44.8, text = "Split in two, the<NEXT>tails are so adept<NEXT>at handling and", text2 = "doing things.<NEXT>Ambipom rarely<NEXT>uses its hands."},
    entry_key = "pokemon:ambipom:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/ambipom.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
