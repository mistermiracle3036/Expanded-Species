-- Source: official-stats; pret/pokeemerald@731ad5bfd6e6f265508d0efcca0ba42f9dcf5881; Platinum dex@62bdaacdca6c56a6a396f3e9911e2f922b79bba8
-- Art credit (catalog verbatim): Nuuk; non-commercial use with credit.
-- Shared icon proposal: ICON_MONSTER; family cryBase: SLOWPOKE.
-- FIELD egg group is Crystal EGG_GROUND; 50% female maps to 127; eggSteps stores cycles.
-- Dex text: Platinum; reflow/hyphenation and straight apostrophes for fontCharmap.
-- dex is a National Dex hint; registry index is assigned at integration.
-- VITAL_SPIRIT omitted from the Gen 2 row.
-- Egg moves recorded on the base offspring row.
-- Dropped tmhm moves absent from Crystal moveOrder: FOCUS_PUNCH, WATER_PULSE, BULK_UP, TAUNT, BRICK_BREAK, SHOCK_WAVE, AERIAL_ACE, FACADE, SECRET_POWER
-- Dropped egg moves absent from Crystal moveOrder: none
-- Same-move identifier normalization: SOLAR_BEAM=SOLARBEAM
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: UPROAR, THROAT_CHOP, FOCUS_PUNCH
return {
  {
    id = "VIGOROTH",
    slug = "vigoroth",
    name = "VIGOROTH",
    dex = 288,
    types = {"NORMAL"},
    baseStats = {hp = 80, attack = 80, defense = 80, specialAttack = 55, specialDefense = 55, speed = 90},
    catchRate = 120,
    baseExp = 154,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "SCRATCH"}, {level = 1, move = "FOCUS_ENERGY"}, {level = 1, move = "ENCORE"}, {level = 14, move = "FURY_SWIPES"}, {level = 17, move = "ENDURE"}, {level = 23, move = "SLASH"}, {level = 33, move = "COUNTER"}, {level = 43, move = "REVERSAL"}},
    tmhm = {"ROAR", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "PROTECT", "RAIN_DANCE", "FRUSTRATION", "SOLARBEAM", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "SHADOW_BALL", "DOUBLE_TEAM", "FLAMETHROWER", "FIRE_BLAST", "REST", "ATTRACT", "CUT", "STRENGTH", "ROCK_SMASH"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "SLAKING", level = 36}},
    items = {},
    cryBase = "SLOWPOKE",
    palette = {normal = {{230, 181, 132}, {173, 49, 8}}, shiny = {{239, 222, 99}, {173, 74, 8}}},
    dexEntry = {kind = "WILD MONKEY", heightFt = 4, heightIn = 7, weightLbs = 102.5, text = "Its heart beats at<NEXT>a tenfold tempo,<NEXT>so it cannot sit", text2 = "still for even a<NEXT>moment."},
    entry_key = "pokemon:vigoroth:default:art:default",
    source = "official-stats",
  }
}
