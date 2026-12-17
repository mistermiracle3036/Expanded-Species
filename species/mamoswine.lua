-- Source: polished-crystal data/pokemon/base_stats/mamoswine.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_EQUINE, cryBase PILOSWINE.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: Piloswine levels up knowing Ancient Power (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: DOUBLE_HIT, ICE_FANG, ICE_SHARD
return {
  {
    id = "MAMOSWINE",
    slug = "mamoswine",
    name = "MAMOSWINE",
    dex = 473,
    types = {"ICE", "GROUND"},
    baseStats = {hp = 110, attack = 130, defense = 80, specialAttack = 70, specialDefense = 60, speed = 80},
    catchRate = 50,
    baseExp = 239,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "FLAIL"}, {level = 1, move = "POWDER_SNOW"}, {level = 1, move = "MUD_SLAP"}, {level = 1, move = "ANCIENTPOWER"}, {level = 20, move = "MIST"}, {level = 25, move = "ENDURE"}, {level = 30, move = "ICY_WIND"}, {level = 37, move = "AMNESIA"}, {level = 44, move = "TAKE_DOWN"}, {level = 51, move = "EARTHQUAKE"}, {level = 58, move = "BLIZZARD"}, {level = 65, move = "THRASH"}},
    tmhm = {"CURSE", "ROAR", "TOXIC", "HIDDEN_POWER", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "EARTHQUAKE", "RETURN", "DIG", "ROCK_SMASH", "DOUBLE_TEAM", "REFLECT", "SANDSTORM", "SUBSTITUTE", "REST", "ATTRACT", "ROCK_SLIDE", "STRENGTH", "BODY_SLAM", "CHARM", "DEFENSE_CURL", "DOUBLE_EDGE", "ENDURE", "HEADBUTT", "ICY_WIND", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {},
    evolutions = {},
    evolvesFrom = {{species = "PILOSWINE", method = "EVOLVE_ES", conditions = {knowsMove = "ANCIENTPOWER"}}},
    items = {},
    cryBase = "PILOSWINE",
    anim = {tiles = 7, play = {{1, 20}, {254, 4}, {2, 8}, {3, 8}, {253, 2}}, idle = {{254, 2}, {4, 8}, {0, 8}, {253, 1}, {3, 8}, {0, 8}, {3, 8}}},
    palette = {normal = {{181, 115, 33}, {123, 33, 41}}, shiny = {{148, 165, 74}, {33, 107, 90}}},
    dexEntry = {kind = "TWIN TUSK", heightFt = 8, heightIn = 2, weightLbs = 641.5, text = "Its impressive<NEXT>tusks are made of<NEXT>ice. The popula-", text2 = "tion thinned when<NEXT>it turned warm<NEXT>after the ice age."},
    entry_key = "pokemon:mamoswine:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/mamoswine.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
