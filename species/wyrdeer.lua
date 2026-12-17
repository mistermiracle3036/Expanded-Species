-- Source: polished-crystal data/pokemon/base_stats/wyrdeer.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Art: Nuuk
-- Dex text: PC WyrdeerPokedexEntry. National Dex reference only. No runtime index assigned.
-- Shared icon proposal ICON_EQUINE, cryBase STANTLER.
-- PC item fields: NO_ITEM, NO_ITEM. Only Crystal item IDs retained.
-- Dropped tmhm moves absent from Crystal: CALM_MIND, HAIL, BULLDOZE, FACADE, ENERGY_BALL, WILD_CHARGE, GIGA_IMPACT, SKILL_SWAP, SUCKER_PUNCH, TRICK_ROOM, ZEN_HEADBUTT
-- Dropped egg moves absent from Crystal: EXTRASENSORY
-- baseExp 263 -> 255 (the engine's species schema takes 0..255)
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Evolution: Legends: Arceus (PokeAPI evolution-chain 120) evolves Stantler after 20 Agile Style uses of Psyshield Bash; Gen 2 has no styles, so any 20 uses (developer 2026-12-17, REQUESTS 2961).
-- Dropped level moves absent from Crystal: PSYSHIELD_BASH, ASTONISH, CALM_MIND, ROLE_PLAY, ZEN_HEADBUTT, IMPRISON
return {
  {
    id = "WYRDEER",
    slug = "wyrdeer",
    name = "WYRDEER",
    dex = 899,
    types = {"NORMAL", "PSYCHIC_TYPE"},
    baseStats = {hp = 103, attack = 105, defense = 72, specialAttack = 105, specialDefense = 75, speed = 65},
    catchRate = 135,
    baseExp = 255,
    baseExpFull = 263,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 3, move = "LEER"}, {level = 10, move = "HYPNOSIS"}, {level = 13, move = "STOMP"}, {level = 16, move = "SAND_ATTACK"}, {level = 21, move = "TAKE_DOWN"}, {level = 23, move = "CONFUSE_RAY"}, {level = 55, move = "DOUBLE_EDGE"}, {level = 62, move = "MEGAHORN"}},
    tmhm = {"CURSE", "ROAR", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "SOLARBEAM", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "DOUBLE_TEAM", "REFLECT", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "FLASH", "THUNDER_WAVE", "AGILITY", "BODY_SLAM", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "HEADBUTT", "ROLLOUT", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {"BITE", "DOUBLE_KICK", "RAGE"},
    evolutions = {},
    evolvesFrom = {{species = "STANTLER", method = "EVOLVE_ES", conditions = {moveUses = {move = "PSYSHIELD_BASH", count = 20}}}},
    items = {},
    dexEntry = {kind = "BIG HORN", heightFt = 5, heightIn = 11, weightLbs = 209.7, text = "The fur shed from<NEXT>its beard retains<NEXT>heat well and is", text2 = "a highly useful<NEXT>material for<NEXT>winter clothing."},
    entry_key = "pokemon:wyrdeer:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/wyrdeer.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
    cryBase = "STANTLER",
    anim = {tiles = 7, play = {{0, 4}, {1, 20}, {2, 4}, {1, 6}, {2, 6}, {254, 2}, {0, 6}, {3, 6}, {4, 6}, {253, 6}}, idle = {{5, 8}, {254, 2}, {0, 6}, {6, 6}, {253, 2}}},
    palette = {normal = {{156, 132, 197}, {99, 25, 0}}, shiny = {{107, 181, 58}, {99, 8, 33}}},
  }
}
