-- Source: official-stats; pret/pokeemerald@731ad5bfd6e6f265508d0efcca0ba42f9dcf5881; Platinum dex@62bdaacdca6c56a6a396f3e9911e2f922b79bba8
-- Art credit (catalog verbatim): Nuuk; non-commercial use with credit.
-- Shared icon proposal: ICON_FOX; family cryBase: SENTRET.
-- FIELD egg group is Crystal EGG_GROUND; 50% female maps to 127; eggSteps stores cycles.
-- Dex text: Platinum; reflow/hyphenation and straight apostrophes for fontCharmap.
-- dex is a National Dex hint; registry index is assigned at integration.
-- PICKUP omitted from the Gen 2 row.
-- Egg moves recorded on the base offspring row.
-- Unsupported wild held items omitted: ORAN_BERRY, SITRUS_BERRY.
-- Dropped tmhm moves absent from Crystal moveOrder: WATER_PULSE, SHOCK_WAVE, FACADE, SECRET_POWER
-- Dropped egg moves absent from Crystal moveOrder: none
-- Level moves: sword-shield (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: SWITCHEROO, BABY_DOLL_EYES, COVET, HONE_CLAWS, FLING
return {
  {
    id = "LINOONE",
    slug = "linoone",
    name = "LINOONE",
    dex = 264,
    types = {"NORMAL"},
    baseStats = {hp = 78, attack = 70, defense = 61, specialAttack = 50, specialDefense = 61, speed = 100},
    catchRate = 90,
    baseExp = 147,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "SLASH"}, {level = 1, move = "PIN_MISSILE"}, {level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 1, move = "SAND_ATTACK"}, {level = 1, move = "TAIL_WHIP"}, {level = 12, move = "HEADBUTT"}, {level = 18, move = "FURY_SWIPES"}, {level = 23, move = "REST"}, {level = 28, move = "TAKE_DOWN"}, {level = 38, move = "FLAIL"}, {level = 43, move = "BELLY_DRUM"}, {level = 48, move = "DOUBLE_EDGE"}},
    tmhm = {"ROAR", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "FRUSTRATION", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "RETURN", "DIG", "SHADOW_BALL", "DOUBLE_TEAM", "REST", "ATTRACT", "THIEF", "CUT", "SURF", "STRENGTH", "ROCK_SMASH"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "SENTRET",
    palette = {normal = {{239, 197, 165}, {140, 82, 58}}, shiny = {{239, 206, 165}, {181, 74, 8}}},
    dexEntry = {kind = "RUSHING", heightFt = 1, heightIn = 8, weightLbs = 71.7, text = "It charges prey at<NEXT>speeds over 60<NEXT>mph. However,", text2 = "because it can<NEXT>only run straight,<NEXT>it often fails."},
    entry_key = "pokemon:linoone:default:art:default",
    source = "official-stats",
  }
}
