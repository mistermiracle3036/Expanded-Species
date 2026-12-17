-- Source: polished-crystal data/pokemon/base_stats/magmortar.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_HUMANSHAPE, cryBase MAGMAR.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: CLEAR_SMOG, LAVA_PLUME
return {
  {
    id = "MAGMORTAR",
    slug = "magmortar",
    name = "MAGMORTAR",
    dex = 467,
    types = {"FIRE"},
    baseStats = {hp = 75, attack = 95, defense = 67, specialAttack = 125, specialDefense = 95, speed = 83},
    catchRate = 30,
    baseExp = 243,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 63,
    eggGroups = {"EGG_HUMANSHAPE", "EGG_HUMANSHAPE"},
    eggGroupsRaw = 136,
    eggSteps = 25,
    levelMoves = {{level = 1, move = "LEER"}, {level = 1, move = "EMBER"}, {level = 1, move = "SMOKESCREEN"}, {level = 1, move = "SMOG"}, {level = 16, move = "FLAME_WHEEL"}, {level = 20, move = "CONFUSE_RAY"}, {level = 24, move = "SCARY_FACE"}, {level = 28, move = "FIRE_PUNCH"}, {level = 40, move = "LOW_KICK"}, {level = 46, move = "FLAMETHROWER"}, {level = 52, move = "SUNNY_DAY"}, {level = 58, move = "FIRE_BLAST"}, {level = 64, move = "HYPER_BEAM"}},
    tmhm = {"DYNAMICPUNCH", "CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "SOLARBEAM", "IRON_TAIL", "THUNDERBOLT", "EARTHQUAKE", "RETURN", "PSYCHIC_M", "ROCK_SMASH", "DOUBLE_TEAM", "FLAMETHROWER", "FIRE_BLAST", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "ROCK_SLIDE", "STRENGTH", "BODY_SLAM", "COUNTER", "DOUBLE_EDGE", "ENDURE", "FIRE_PUNCH", "HEADBUTT", "SEISMIC_TOSS", "SLEEP_TALK", "SWAGGER", "THUNDERPUNCH"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "MAGMAR",
    anim = {tiles = 7, play = {{0, 4}, {1, 8}, {254, 4}, {2, 6}, {3, 6}, {253, 3}}, idle = {{254, 2}, {4, 6}, {0, 6}, {253, 1}, {5, 8}}},
    palette = {normal = {{255, 165, 0}, {189, 58, 49}}, shiny = {{255, 115, 247}, {197, 33, 115}}},
    dexEntry = {kind = "BLAST", heightFt = 5, heightIn = 3, weightLbs = 149.9, text = "There are still<NEXT>quite a few fac-<NEXT>tories that rely", text2 = "on the flames pro-<NEXT>vided by Magmortar<NEXT>to process metals."},
    entry_key = "pokemon:magmortar:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/magmortar.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
