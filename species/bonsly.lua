-- Source: polished-crystal data/pokemon/base_stats/bonsly.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: bloodless (front), COMBOY (back)
-- Proposed icon ICON_SUDOWOODO, cryBase SUDOWOODO.
-- PC wording retained including atmposhere
-- Official level-up knowing Mimic. PC requires Rock Throw, learned at 15. Proposed level 15
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: levels up knowing Mimic (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: FAKE_TEARS, COPYCAT, BLOCK, ROCK_TOMB, TEARFUL_LOOK, SUCKER_PUNCH
return {
  {
    id = "BONSLY",
    slug = "bonsly",
    name = "BONSLY",
    dex = 438,
    types = {"ROCK"},
    baseStats = {hp = 50, attack = 80, defense = 95, specialAttack = 10, specialDefense = 45, speed = 10},
    catchRate = 255,
    baseExp = 58,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_NONE", "EGG_NONE"},
    eggGroupsRaw = 255,
    eggSteps = 20,
    levelMoves = {{level = 4, move = "FLAIL"}, {level = 8, move = "ROCK_THROW"}, {level = 16, move = "MIMIC"}, {level = 32, move = "ROCK_SLIDE"}, {level = 36, move = "LOW_KICK"}, {level = 40, move = "COUNTER"}, {level = 44, move = "DOUBLE_EDGE"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "PROTECT", "RETURN", "DIG", "ROCK_SMASH", "DOUBLE_TEAM", "SANDSTORM", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "ROCK_SLIDE", "EXPLOSION", "COUNTER", "DEFENSE_CURL", "DOUBLE_EDGE", "ENDURE", "HEADBUTT", "ROLLOUT", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {"DEFENSE_CURL", "EXPLOSION"},
    evolutions = {{method = "EVOLVE_ES", into = "SUDOWOODO"}},
    evolutionConditions = {SUDOWOODO = {knowsMove = "MIMIC"}},
    items = {},
    cryBase = "SUDOWOODO",
    palette = {normal = {{144, 88, 64}, {48, 112, 56}}, shiny = {{184, 168, 48}, {224, 72, 112}}},
    dexEntry = {kind = "BONSAI", heightFt = 1, heightIn = 8, weightLbs = 33.1, text = "It prefers an arid<NEXT>atmposhere. It<NEXT>leaks water that", text2 = "looks like tears<NEXT>when adjusting its<NEXT>moisture levels."},
    entry_key = "pokemon:bonsly:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/bonsly.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
