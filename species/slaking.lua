-- Source: official-stats; pret/pokeemerald@731ad5bfd6e6f265508d0efcca0ba42f9dcf5881; Platinum dex@62bdaacdca6c56a6a396f3e9911e2f922b79bba8
-- Art credit (catalog verbatim): Nuuk; non-commercial use with credit.
-- Shared icon proposal: ICON_MONSTER; family cryBase: SLOWPOKE.
-- FIELD egg group is Crystal EGG_GROUND; 50% female maps to 127; eggSteps stores cycles.
-- Dex text: Platinum; reflow/hyphenation and straight apostrophes for fontCharmap.
-- dex is a National Dex hint; registry index is assigned at integration.
-- TRUANT omitted from the Gen 2 row.
-- Egg moves recorded on the base offspring row.
-- Dropped tmhm moves absent from Crystal moveOrder: FOCUS_PUNCH, WATER_PULSE, BULK_UP, TAUNT, BRICK_BREAK, SHOCK_WAVE, AERIAL_ACE, FACADE, SECRET_POWER
-- Dropped egg moves absent from Crystal moveOrder: none
-- Same-move identifier normalization: SOLAR_BEAM=SOLARBEAM
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: YAWN, SLACK_OFF, SUCKER_PUNCH, COVET, THROAT_CHOP, FLING, HAMMER_ARM
return {
  {
    id = "SLAKING",
    slug = "slaking",
    name = "SLAKING",
    dex = 289,
    types = {"NORMAL"},
    baseStats = {hp = 150, attack = 160, defense = 100, specialAttack = 95, specialDefense = 65, speed = 100},
    catchRate = 45,
    baseExp = 252,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "SWAGGER"}, {level = 1, move = "SCRATCH"}, {level = 1, move = "ENCORE"}, {level = 17, move = "AMNESIA"}, {level = 33, move = "COUNTER"}, {level = 39, move = "FLAIL"}, {level = 52, move = "MEGA_KICK"}},
    tmhm = {"ROAR", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "FRUSTRATION", "SOLARBEAM", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "SHADOW_BALL", "DOUBLE_TEAM", "FLAMETHROWER", "FIRE_BLAST", "REST", "ATTRACT", "CUT", "STRENGTH", "ROCK_SMASH"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "SLOWPOKE",
    palette = {normal = {{230, 173, 107}, {140, 66, 16}}, shiny = {{255, 189, 82}, {82, 58, 41}}},
    dexEntry = {kind = "LAZY", heightFt = 6, heightIn = 7, weightLbs = 287.7, text = "The world's lazi-<NEXT>est Pokémon. When<NEXT>it is lounging, it", text2 = "is actually saving<NEXT>energy for<NEXT>striking back."},
    entry_key = "pokemon:slaking:default:art:default",
    source = "official-stats",
  }
}
