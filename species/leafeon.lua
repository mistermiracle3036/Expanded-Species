-- Source: polished-crystal data/pokemon/base_stats/leafeon.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_FOX, cryBase EEVEE.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: Eevee with a Leaf Stone (the current games) (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: COPYCAT, COVET, HELPING_HAND, BABY_DOLL_EYES, MAGICAL_LEAF, LEAF_BLADE, LAST_RESORT
return {
  {
    id = "LEAFEON",
    slug = "leafeon",
    name = "LEAFEON",
    dex = 470,
    types = {"GRASS"},
    baseStats = {hp = 65, attack = 110, defense = 130, specialAttack = 60, specialDefense = 65, speed = 95},
    catchRate = 45,
    baseExp = 184,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 31,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 35,
    levelMoves = {{level = 1, move = "RAZOR_LEAF"}, {level = 1, move = "SWIFT"}, {level = 1, move = "TACKLE"}, {level = 1, move = "TAKE_DOWN"}, {level = 1, move = "DOUBLE_EDGE"}, {level = 1, move = "TAIL_WHIP"}, {level = 1, move = "BITE"}, {level = 1, move = "GROWL"}, {level = 1, move = "CHARM"}, {level = 1, move = "BATON_PASS"}, {level = 5, move = "SAND_ATTACK"}, {level = 10, move = "QUICK_ATTACK"}, {level = 20, move = "LEECH_SEED"}, {level = 30, move = "SYNTHESIS"}, {level = 35, move = "SUNNY_DAY"}, {level = 40, move = "GIGA_DRAIN"}, {level = 45, move = "SWORDS_DANCE"}},
    tmhm = {"CURSE", "ROAR", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "GIGA_DRAIN", "SOLARBEAM", "IRON_TAIL", "RETURN", "DIG", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "FLASH", "SWORDS_DANCE", "STRENGTH", "BATON_PASS", "CHARM", "DOUBLE_EDGE", "ENDURE", "HEADBUTT", "PAY_DAY", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {},
    evolutions = {},
    evolvesFrom = {{species = "EEVEE", method = "EVOLVE_ITEM", item = "LEAF_STONE"}},
    items = {},
    cryBase = "EEVEE",
    anim = {tiles = 7, play = {{254, 4}, {1, 6}, {2, 6}, {3, 6}, {253, 1}, {1, 10}}, idle = {{254, 2}, {4, 10}, {0, 10}, {253, 1}}},
    palette = {normal = {{222, 189, 66}, {8, 123, 16}}, shiny = {{255, 189, 90}, {8, 123, 66}}},
    dexEntry = {kind = "VERDANT", heightFt = 3, heightIn = 3, weightLbs = 56.2, text = "Just like a plant,<NEXT>it uses photosyn-<NEXT>thesis. As a", text2 = "result, it is<NEXT>always enveloped<NEXT>in clear air."},
    entry_key = "pokemon:leafeon:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/leafeon.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
