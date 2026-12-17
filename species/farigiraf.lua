-- Source: polished-crystal data/pokemon/base_stats/farigiraf.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Art: Nuuk
-- Dex text: PC FarigirafPokedexEntry. National Dex reference only. No runtime index assigned.
-- Shared icon proposal ICON_EQUINE, cryBase GIRAFARIG.
-- PC item fields: NO_ITEM, PERSIM_BERRY. Only Crystal item IDs retained.
-- Dropped tmhm moves absent from Crystal: CALM_MIND, BULLDOZE, FACADE, DAZZLINGLEAM, ENERGY_BALL, DARK_PULSE, HYPER_VOICE, SKILL_SWAP, SUCKER_PUNCH, TRICK, TRICK_ROOM, ZEN_HEADBUTT
-- Dropped egg moves absent from Crystal: CALM_MIND
-- Evolution: Girafarig levels up knowing Twin Beam (developer 2026-12-12 (no evolution stand-ins)).
-- baseExp 260 -> 255 (the engine's species schema takes 0..255)
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASTONISH, POWER_SWAP, GUARD_SWAP, ASSURANCE, DOUBLE_HIT, TWIN_BEAM, NASTY_PLOT
return {
  {
    id = "FARIGIRAF",
    slug = "farigiraf",
    name = "FARIGIRAF",
    dex = 981,
    types = {"NORMAL", "PSYCHIC_TYPE"},
    baseStats = {hp = 120, attack = 90, defense = 70, specialAttack = 110, specialDefense = 70, speed = 60},
    catchRate = 45,
    baseExp = 255,
    baseExpFull = 260,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 5, move = "CONFUSION"}, {level = 14, move = "STOMP"}, {level = 19, move = "PSYBEAM"}, {level = 23, move = "AGILITY"}, {level = 37, move = "CRUNCH"}, {level = 41, move = "BATON_PASS"}, {level = 50, move = "PSYCHIC_M"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "REFLECT", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "FLASH", "THUNDER_WAVE", "STRENGTH", "AGILITY", "BATON_PASS", "BODY_SLAM", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "HEADBUTT", "SLEEP_TALK", "SWAGGER", "ZAP_CANNON"},
    eggMoves = {"DOUBLE_KICK", "FORESIGHT", "FUTURE_SIGHT", "MEAN_LOOK", "MIRROR_COAT", "TAKE_DOWN", "AMNESIA"},
    evolutions = {},
    evolvesFrom = {{species = "GIRAFARIG", method = "EVOLVE_ES", conditions = {knowsMove = "TWIN_BEAM"}}},
    items = {},
    dexEntry = {kind = "LONG NECK", heightFt = 10, heightIn = 6, weightLbs = 352.7, text = "Now that the brain<NEXT>waves from its<NEXT>head and tail are", text2 = "synced up, its<NEXT>psychic power is<NEXT>10 times stronger."},
    entry_key = "pokemon:farigiraf:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/farigiraf.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
    cryBase = "GIRAFARIG",
    anim = {tiles = 7, play = {{1, 6}, {2, 6}, {1, 6}, {254, 4}, {2, 7}, {3, 7}, {253, 4}, {4, 6}, {0, 6}, {4, 6}}, idle = {{4, 6}, {254, 2}, {0, 6}, {5, 6}, {253, 2}}},
    palette = {normal = {{255, 107, 33}, {148, 41, 58}}, shiny = {{255, 165, 33}, {107, 8, 165}}},
  }
}
