-- Source: polished-crystal data/pokemon/base_stats/glaceon.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_FOX, cryBase EEVEE.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: COPYCAT, COVET, HELPING_HAND, BABY_DOLL_EYES, ICE_SHARD, ICE_FANG, SNOWSCAPE, FREEZE_DRY, LAST_RESORT
return {
  {
    id = "GLACEON",
    slug = "glaceon",
    name = "GLACEON",
    dex = 471,
    types = {"ICE"},
    baseStats = {hp = 65, attack = 60, defense = 110, specialAttack = 130, specialDefense = 95, speed = 65},
    catchRate = 45,
    baseExp = 184,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 31,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 35,
    levelMoves = {{level = 1, move = "ICY_WIND"}, {level = 1, move = "CHARM"}, {level = 1, move = "TACKLE"}, {level = 1, move = "TAKE_DOWN"}, {level = 1, move = "DOUBLE_EDGE"}, {level = 1, move = "TAIL_WHIP"}, {level = 1, move = "GROWL"}, {level = 1, move = "SWIFT"}, {level = 1, move = "BATON_PASS"}, {level = 5, move = "SAND_ATTACK"}, {level = 10, move = "QUICK_ATTACK"}, {level = 25, move = "BITE"}, {level = 45, move = "MIRROR_COAT"}, {level = 50, move = "BLIZZARD"}},
    tmhm = {"CURSE", "ROAR", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "RETURN", "DIG", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "STRENGTH", "BATON_PASS", "CHARM", "DOUBLE_EDGE", "ENDURE", "HEADBUTT", "ICY_WIND", "PAY_DAY", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "EEVEE",
    anim = {tiles = 7, play = {{2, 4}, {254, 3}, {1, 8}, {2, 8}, {253, 2}, {1, 24}, {2, 12}, {3, 8}, {0, 8}, {3, 8}}, idle = {{254, 2}, {4, 6}, {0, 6}, {253, 1}, {3, 8}}},
    palette = {normal = {{107, 197, 222}, {0, 99, 148}}, shiny = {{156, 230, 222}, {0, 115, 214}}},
    dexEntry = {kind = "FRESH SNOW", heightFt = 2, heightIn = 7, weightLbs = 57.1, text = "It causes small<NEXT>ice crystals to<NEXT>form by lowering", text2 = "the temperature of<NEXT>the surrounding<NEXT>atmosphere."},
    entry_key = "pokemon:glaceon:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/glaceon.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
