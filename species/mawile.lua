-- Source: official-stats
-- Dex: diamond. National number only. Shared icon proposal: ICON_HUMANSHAPE.
-- Pre-Fairy STEEL
-- Art: Nuuk
-- Dropped level: 1/ASTONISH, 4/FAIRYWIND, 16/STOCKPILE, 16/SWALLOW, 16/SPITUP, 20/SUCKERPUNCH, 24/IRONDEFENSE, 36/IRONHEAD, 40/TAUNT, 44/FAKETEARS, 48/PLAYROUGH
-- Dropped tmhm: FOULPLAY, DARKPULSE, KNOCKOFF, BRUTALSWING, PAYBACK, FLING, EMBARGO, SNATCH, TAUNT, TORMENT, CHARGEBEAM, MAGNETRISE, FOCUSPUNCH, FOCUSBLAST, BRICKBREAK, POWERUPPUNCH, GRASSKNOT, GIGAIMPACT, LASTRESORT, FACADE, ROUND, CONFIDE, HELPINGHAND, LASERFOCUS, STONEEDGE, ROCKTOMB, STEALTHROCK, FLASHCANNON, IRONHEAD, IRONDEFENSE, STEELBEAM, ASSURANCE, FIREFANG, THUNDERFANG, ICEFANG, PSYCHICFANGS, FAKETEARS, GUARDSWAP, PLAYROUGH, DRAININGKISS, MISTYTERRAIN
-- Dropped egg: POISONFANG, TICKLE, SUCKERPUNCH, ICEFANG, FIREFANG, THUNDERFANG, PUNISHMENT, GUARDSWAP, CAPTIVATE, METALBURST, MISTYTERRAIN, POWERUPPUNCH
return {
  {
    id = "MAWILE",
    slug = "mawile",
    name = "MAWILE",
    dex = 303,
    types = {"STEEL", "FAIRY"},
    baseStats = {hp = 50, attack = 85, defense = 85, specialAttack = 55, specialDefense = 55, speed = 50},
    catchRate = 45,
    baseExp = 133,
    growthRate = "GROWTH_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_FAIRY"},
    eggGroupsRaw = 86,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "GROWL"}, {level = 8, move = "BATON_PASS"}, {level = 12, move = "BITE"}, {level = 28, move = "CRUNCH"}, {level = 32, move = "SWEET_SCENT"}},
    tmhm = {"THUNDERPUNCH", "ROCK_SMASH", "FIRE_BLAST", "FLAMETHROWER", "SUNNY_DAY", "SHADOW_BALL", "SOLARBEAM", "ICE_BEAM", "ICE_PUNCH", "ICY_WIND", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "SNORE", "FALSE_SWIPE", "FRUSTRATION", "RETURN", "SUPER_FANG", "ATTRACT", "DOUBLE_TEAM", "PAIN_SPLIT", "PROTECT", "PSYCH_UP", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "SLUDGE_BOMB", "TOXIC", "REST", "ROCK_SLIDE", "SANDSTORM", "RAIN_DANCE", "ENDURE", "MEGA_KICK", "BODY_SLAM", "MEGA_PUNCH", "BATON_PASS", "CRUNCH"},
    eggMoves = {"ANCIENTPOWER", "SLAM", "SEISMIC_TOSS"},
    evolutions = {},
    items = {},
    cryBase = "SNUBBULL",
    anim = {tiles = 7, play = {{1, 6}, {2, 14}, {3, 10}, {2, 12}, {3, 8}}, idle = {{254, 3}, {4, 6}, {0, 6}, {253, 1}}},
    palette = {normal = {{239, 189, 82}, {90, 82, 82}}, shiny = {{239, 197, 115}, {173, 33, 99}}},
    dexEntry = {kind = "DECEIVER", heightFt = 2, heightIn = 0, weightLbs = 25.4, text = "Attached to its<NEXT>head is a huge set<NEXT>of jaws formed by", text2 = "horns. It can chew<NEXT>through iron<NEXT>beams."},
    entry_key = "pokemon:mawile:default:art:default",
    source = "official-stats",
  }
}
