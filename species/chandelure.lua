-- Source: official-stats | Gen 5 | PBS/pokemon.txt [609] and PBS/tm.txt | Dex: white
-- Art: Nuuk
-- Proposed ICON_GHOST / MISDREAVUS
-- Dropped tmhm: DARKPULSE, PAYBACK, EMBARGO, TAUNT, SHOCKWAVE, OVERHEAT, HEATWAVE, FLAMECHARGE, WILLOWISP, ENERGYBALL, GIGAIMPACT, FACADE, ROUND, CONFIDE, LASERFOCUS, ALLYSWITCH, CALMMIND, TELEKINESIS, TRICK, TRICKROOM, IMPRISON, BURNINGJEALOUSY, SKITTERSMACK, HEX, MYSTICALFIRE, POLTERGEIST
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: WILL_O_WISP, MEMENTO, IMPRISON, ASTONISH, OVERHEAT, HEX, INFERNO
return {
  {
    id = "CHANDELURE",
    slug = "chandelure",
    name = "CHANDELURE",
    dex = 609,
    types = {"GHOST", "FIRE"},
    baseStats = {hp = 60, attack = 55, defense = 90, specialAttack = 145, specialDefense = 90, speed = 80},
    catchRate = 45,
    baseExp = 234,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_INDETERMINATE", "EGG_INDETERMINATE"},
    eggGroupsRaw = 187,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "EMBER"}, {level = 1, move = "FIRE_SPIN"}, {level = 1, move = "NIGHT_SHADE"}, {level = 1, move = "MINIMIZE"}, {level = 1, move = "CONFUSE_RAY"}, {level = 1, move = "SMOG"}, {level = 1, move = "CURSE"}, {level = 1, move = "PAIN_SPLIT"}, {level = 1, move = "SHADOW_BALL"}},
    tmhm = {"THIEF", "FIRE_BLAST", "FLAMETHROWER", "SUNNY_DAY", "SHADOW_BALL", "SPITE", "SOLARBEAM", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PAIN_SPLIT", "PROTECT", "PSYCH_UP", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "PSYCHIC_M", "REST", "ENDURE", "FIRE_SPIN"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "MISDREAVUS",
    anim = {tiles = 7, play = {{0, 4}, {254, 4}, {1, 6}, {2, 6}, {3, 6}, {253, 2}, {254, 2}, {0, 8}, {4, 8}, {5, 8}, {253, 7}}, idle = {{254, 2}, {1, 8}, {6, 8}, {7, 8}, {253, 1}}},
    palette = {normal = {{156, 156, 255}, {82, 24, 173}}, shiny = {{231, 198, 115}, {247, 107, 0}}},
    dexEntry = {kind = "LURING", heightFt = 3, heightIn = 3, weightLbs = 75.6, text = "Being consumed<NEXT>in Chandelure's<NEXT>flame burns up the", text2 = "spirit, leaving<NEXT>the body behind."},
    entry_key = "pokemon:chandelure:default:art:default",
    source = "official-stats",
  }
}
