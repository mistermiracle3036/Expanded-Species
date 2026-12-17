-- Source: official-stats; pret/pokeemerald@731ad5bfd6e6f265508d0efcca0ba42f9dcf5881; FireRed dex@ce6406d8c2eaf46d543c8a2606de0c3cb1951982
-- Polished Crystal pinned batch commit has neither species; Emerald data used consistently.
-- Gen 3 base EXP is retained (not the revised Gen 5+ value).
-- Art credit (catalog verbatim): Nuuk; non-commercial use with credit.
-- Shared icon proposal: ICON_FOX; cryBase proposal: SENTRET; developer veto applies.
-- FIELD egg group is Crystal EGG_GROUND; 50% female maps to 127; eggSteps stores cycles.
-- Gen 2 row has no ability field: Truant/Pickup are not implemented by this batch.
-- Dex source game: FireRed (same entry in LeafGreen); wrapping/hyphenation only.
-- dex is a National Dex hint; no runtime species index is assigned here.
-- Dropped tmhm moves absent from Crystal moveOrder: WATER_PULSE, SHOCK_WAVE, FACADE, SECRET_POWER
-- Dropped egg moves absent from Crystal moveOrder: TICKLE, TRICK
-- Wild rare ORAN_BERRY omitted: absent from Crystal itemOrder; no substituted berry.
-- Revision 2 (2026-11-07, REQUESTS 555): evolution restored now that LINOONE is in the catalog
--   (batch 4, catalog 2026-11-07.1): ZIGZAGOON -> LINOONE, official method: level 20.
-- Level moves: sword-shield (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: COVET, BABY_DOLL_EYES, FLING
return {
  {
    id = "ZIGZAGOON",
    slug = "zigzagoon",
    name = "ZIGZAGOON",
    dex = 263,
    types = {"NORMAL"},
    baseStats = {hp = 38, attack = 30, defense = 41, specialAttack = 30, specialDefense = 41, speed = 60},
    catchRate = 255,
    baseExp = 56,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 3, move = "SAND_ATTACK"}, {level = 6, move = "TAIL_WHIP"}, {level = 12, move = "HEADBUTT"}, {level = 18, move = "PIN_MISSILE"}, {level = 21, move = "REST"}, {level = 24, move = "TAKE_DOWN"}, {level = 30, move = "FLAIL"}, {level = 33, move = "BELLY_DRUM"}, {level = 36, move = "DOUBLE_EDGE"}},
    tmhm = {"TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "PROTECT", "RAIN_DANCE", "FRUSTRATION", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "RETURN", "DIG", "SHADOW_BALL", "DOUBLE_TEAM", "REST", "ATTRACT", "THIEF", "CUT", "SURF", "ROCK_SMASH"},
    eggMoves = {"CHARM", "PURSUIT", "SUBSTITUTE"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "LINOONE", level = 20}},
    items = {},
    cryBase = "SENTRET",
    palette = {normal = {{222, 206, 156}, {197, 115, 74}}, shiny = {{239, 214, 132}, {255, 90, 0}}},
    dexEntry = {kind = "TINYRACCOON", heightFt = 1, heightIn = 4, weightLbs = 38.6, text = "A POKéMON with ab-<NEXT>undant curiosity.<NEXT>It shows an inter-", text2 = "est in everything,<NEXT>so it always zigs<NEXT>and zags."},
    entry_key = "pokemon:zigzagoon:default:art:default",
    source = "official-stats",
  }
}
