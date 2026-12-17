-- Source: polished-crystal data/pokemon/base_stats/munchlax.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: bloodless via Polished Crystal (front), bloodless via Polished Crystal (back), SCMidna and Freeline via Polished Crystal (animation)
-- Proposed icon ICON_SNORLAX, cryBase SNORLAX.
-- High friendship, any time
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: RECYCLE, COVET, STOCKPILE, SWALLOW, FLING, LAST_RESORT
return {
  {
    id = "MUNCHLAX",
    slug = "munchlax",
    name = "MUNCHLAX",
    dex = 446,
    types = {"NORMAL"},
    baseStats = {hp = 135, attack = 85, defense = 40, specialAttack = 40, specialDefense = 85, speed = 5},
    catchRate = 50,
    baseExp = 78,
    growthRate = "GROWTH_SLOW",
    genderRatio = 31,
    eggGroups = {"EGG_NONE", "EGG_NONE"},
    eggGroupsRaw = 255,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "LICK"}, {level = 4, move = "DEFENSE_CURL"}, {level = 16, move = "BITE"}, {level = 24, move = "SCREECH"}, {level = 28, move = "BODY_SLAM"}, {level = 36, move = "AMNESIA"}, {level = 40, move = "METRONOME"}, {level = 44, move = "FLAIL"}, {level = 48, move = "BELLY_DRUM"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "PROTECT", "RAIN_DANCE", "SOLARBEAM", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "FLAMETHROWER", "SANDSTORM", "FIRE_BLAST", "SUBSTITUTE", "REST", "ATTRACT", "ROCK_SLIDE", "SURF", "STRENGTH", "WHIRLPOOL", "BODY_SLAM", "CHARM", "DEFENSE_CURL", "DOUBLE_EDGE", "ENDURE", "FIRE_PUNCH", "HEADBUTT", "ICE_PUNCH", "ICY_WIND", "PAY_DAY", "ROLLOUT", "SLEEP_TALK", "SWAGGER", "THUNDERPUNCH"},
    eggMoves = {"CHARM", "COUNTER", "CURSE", "DOUBLE_EDGE", "LICK"},
    evolutions = {{method = "EVOLVE_HAPPINESS", into = "SNORLAX", time = "ANYTIME"}},
    items = {},
    cryBase = "SNORLAX",
    anim = {tiles = 7, play = {{0, 8}, {1, 8}, {0, 8}, {2, 24}, {3, 8}, {4, 8}, {3, 8}, {3, 8}, {0, 16}}, idle = {{1, 8}, {0, 8}, {1, 8}}},
    palette = {normal = {{230, 156, 115}, {49, 107, 140}}, shiny = {{181, 181, 99}, {58, 123, 206}}},
    dexEntry = {kind = "BIG EATER", heightFt = 2, heightIn = 0, weightLbs = 231.5, text = "In its desperation<NEXT>to gulp down food,<NEXT>it forgets about", text2 = "the food it has<NEXT>hidden under its<NEXT>fur."},
    entry_key = "pokemon:munchlax:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/munchlax.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
