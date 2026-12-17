-- Dex entry source: heartgold.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: HAMMER_ARM, SMACK_DOWN, BULLDOZE, ROCK_BLAST, DRILL_RUN, STONE_EDGE, ROCK_WRECKER
return { {
  baseExp = 241,
  baseStats = {attack = 140, defense = 130, hp = 115, specialAttack = 55, specialDefense = 55, speed = 40},
  catchRate = 30,
  cryBase = "RHYHORN",
  anim = {tiles = 7, play = {{0, 5}, {1, 5}, {2, 5}, {3, 5}, {4, 5}, {254, 2}, {5, 5}, {6, 5}, {253, 6}, {5, 5}, {254, 2}, {0, 5}, {4, 5}, {253, 14}, {0, 5}}, idle = {{254, 2}, {1, 5}, {0, 5}, {253, 1}, {4, 30}, {0, 5}}},
  dex = 464,
  dexEntry = {heightFt = 7, heightIn = 10, kind = "DRILL", text = "From holes in its<NEXT>palms, it fires<NEXT>out GEODUDE. Its", text2 = "carapace can<NEXT>withstand volcanic<NEXT>eruptions.", weightLbs = 623.5},
  eggGroups = {"EGG_MONSTER", "EGG_GROUND"},
  eggGroupsRaw = 21,
  eggMoves = {"CRUNCH", "MAGNITUDE", "PURSUIT", "REVERSAL", "THRASH", "ROCK_SLIDE", "COUNTER"},
  eggSteps = 20,
  entry_key = "pokemon:rhyperior:default:art:default",
  evolutions = {},
  genderRatio = 127,
  growthRate = "GROWTH_SLOW",
  id = "RHYPERIOR",
  items = {},
  levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "TAIL_WHIP"}, {level = 15, move = "HORN_ATTACK"}, {level = 20, move = "SCARY_FACE"}, {level = 25, move = "STOMP"}, {level = 40, move = "TAKE_DOWN"}, {level = 47, move = "EARTHQUAKE"}, {level = 61, move = "MEGAHORN"}, {level = 68, move = "HORN_DRILL"}},
  name = "RHYPERIOR",
  palette = {normal = {{214, 107, 25}, {132, 99, 99}}, shiny = {{239, 197, 58}, {156, 156, 132}}},
  slug = "rhyperior",
  source = "polished-crystal data/pokemon/base_stats/rhyperior.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
  tmhm = {"DYNAMICPUNCH", "CURSE", "ROAR", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "DIG", "ROCK_SMASH", "DOUBLE_TEAM", "FLAMETHROWER", "SANDSTORM", "FIRE_BLAST", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "ROCK_SLIDE", "SWORDS_DANCE", "CUT", "SURF", "STRENGTH", "WHIRLPOOL", "BODY_SLAM", "COUNTER", "DOUBLE_EDGE", "ENDURE", "FIRE_PUNCH", "HEADBUTT", "ICE_PUNCH", "ICY_WIND", "PAY_DAY", "ROLLOUT", "SEISMIC_TOSS", "SLEEP_TALK", "SWAGGER", "THUNDERPUNCH", "ZAP_CANNON"},
  types = {"GROUND", "ROCK"},
} }
