-- Source: official-stats; pret/pokeemerald@731ad5bfd6e6f265508d0efcca0ba42f9dcf5881; FireRed dex@ce6406d8c2eaf46d543c8a2606de0c3cb1951982
-- Polished Crystal pinned batch commit has neither species; Emerald data used consistently.
-- Gen 3 base EXP is retained (not the revised Gen 5+ value).
-- Art credit (catalog verbatim): Nuuk; non-commercial use with credit.
-- Shared icon proposal: ICON_MONSTER; cryBase proposal: SLOWPOKE; developer veto applies.
-- FIELD egg group is Crystal EGG_GROUND; 50% female maps to 127; eggSteps stores cycles.
-- Gen 2 row has no ability field: Truant/Pickup are not implemented by this batch.
-- Dex source game: FireRed (same entry in LeafGreen); wrapping/hyphenation only.
-- dex is a National Dex hint; no runtime species index is assigned here.
-- Dropped tmhm moves absent from Crystal moveOrder: FOCUS_PUNCH, WATER_PULSE, BULK_UP, BRICK_BREAK, SHOCK_WAVE, AERIAL_ACE, FACADE, SECRET_POWER
-- Dropped egg moves absent from Crystal moveOrder: CRUSH_CLAW
-- Same-move identifier normalization: SOLAR_BEAM=SOLARBEAM
-- Revision 2 (2026-11-07, REQUESTS 555): evolution restored now that VIGOROTH is in the catalog
--   (batch 4, catalog 2026-11-07.1): SLAKOTH -> VIGOROTH, official method: level 18.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: YAWN, SLACK_OFF, COVET, THROAT_CHOP, PLAY_ROUGH
return {
  {
    id = "SLAKOTH",
    slug = "slakoth",
    name = "SLAKOTH",
    dex = 287,
    types = {"NORMAL"},
    baseStats = {hp = 60, attack = 60, defense = 60, specialAttack = 35, specialDefense = 35, speed = 30},
    catchRate = 255,
    baseExp = 56,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "SCRATCH"}, {level = 6, move = "ENCORE"}, {level = 14, move = "HEADBUTT"}, {level = 17, move = "AMNESIA"}, {level = 30, move = "COUNTER"}, {level = 33, move = "FLAIL"}},
    tmhm = {"TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "PROTECT", "RAIN_DANCE", "FRUSTRATION", "SOLARBEAM", "THUNDERBOLT", "THUNDER", "RETURN", "SHADOW_BALL", "DOUBLE_TEAM", "FLAMETHROWER", "FIRE_BLAST", "REST", "ATTRACT", "CUT", "STRENGTH", "ROCK_SMASH"},
    eggMoves = {"PURSUIT", "SLASH", "BODY_SLAM", "SNORE", "CURSE", "SLEEP_TALK"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "VIGOROTH", level = 18}},
    items = {},
    cryBase = "SLOWPOKE",
    palette = {normal = {{222, 165, 107}, {132, 82, 33}}, shiny = {{230, 107, 222}, {132, 49, 33}}},
    dexEntry = {kind = "SLACKER", heightFt = 2, heightIn = 7, weightLbs = 52.9, text = "It sleeps for 20<NEXT>hours every day.<NEXT>Making drowsy", text2 = "those that see it<NEXT>is one of its<NEXT>abilities."},
    entry_key = "pokemon:slakoth:default:art:default",
    source = "official-stats",
  }
}
