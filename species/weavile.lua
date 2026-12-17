-- Source: polished-crystal data/pokemon/base_stats/weavile.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_FOX, cryBase SNEASEL.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASSURANCE, TAUNT, ICE_SHARD, HONE_CLAWS, FLING, NASTY_PLOT, NIGHT_SLASH, DARK_PULSE
return {
  {
    id = "WEAVILE",
    slug = "weavile",
    name = "WEAVILE",
    dex = 461,
    types = {"DARK", "ICE"},
    baseStats = {hp = 70, attack = 120, defense = 65, specialAttack = 45, specialDefense = 85, speed = 125},
    catchRate = 45,
    baseExp = 179,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "SCRATCH"}, {level = 1, move = "LEER"}, {level = 1, move = "AGILITY"}, {level = 1, move = "QUICK_ATTACK"}, {level = 1, move = "SLASH"}, {level = 1, move = "BEAT_UP"}, {level = 18, move = "METAL_CLAW"}, {level = 24, move = "ICY_WIND"}, {level = 30, move = "FURY_SWIPES"}, {level = 54, move = "SCREECH"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "RETURN", "DIG", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "REFLECT", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "FALSE_SWIPE", "SWORDS_DANCE", "CUT", "SURF", "STRENGTH", "WHIRLPOOL", "AGILITY", "COUNTER", "DEFENSE_CURL", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "HEADBUTT", "ICE_PUNCH", "ICY_WIND", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "SNEASEL",
    anim = {tiles = 7, play = {{1, 10}, {2, 4}, {3, 28}, {4, 10}}, idle = {{4, 8}}},
    palette = {normal = {{247, 58, 82}, {58, 33, 90}}, shiny = {{255, 181, 0}, {239, 58, 206}}},
    dexEntry = {kind = "SHARP CLAW", heightFt = 3, heightIn = 7, weightLbs = 75.0, text = "It lives in snowy<NEXT>regions. It carves<NEXT>patterns in trees", text2 = "with its claws<NEXT>as a signal to<NEXT>others."},
    entry_key = "pokemon:weavile:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/weavile.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
