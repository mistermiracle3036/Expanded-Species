-- Dex entry source: diamond.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: POISON_JAB, THUNDER_FANG, ICE_FANG, FIRE_FANG, KNOCK_OFF, ACROBATICS, NIGHT_SLASH, U_TURN, X_SCISSOR
return { {
  baseExp = 179,
  baseStats = {attack = 95, defense = 125, hp = 75, specialAttack = 45, specialDefense = 75, speed = 95},
  catchRate = 30,
  cryBase = "GLIGAR",
  anim = {tiles = 7, play = {{0, 4}, {1, 18}, {254, 4}, {2, 4}, {3, 4}, {253, 3}, {2, 8}, {3, 8}}, idle = {{4, 24}, {0, 8}, {4, 10}}},
  dex = 472,
  dexEntry = {heightFt = 6, heightIn = 7, kind = "FangScorpio", text = "It observes prey<NEXT>while hanging<NEXT>inverted from", text2 = "branches. When the<NEXT>chance presents<NEXT>itself, it swoops!", weightLbs = 93.7},
  eggGroups = {"EGG_BUG", "EGG_BUG"},
  eggGroupsRaw = 51,
  eggMoves = {"AGILITY", "BATON_PASS", "METAL_CLAW", "WING_ATTACK", "COUNTER"},
  eggSteps = 20,
  entry_key = "pokemon:gliscor:default:art:default",
  evolutions = {},
  genderRatio = 127,
  growthRate = "GROWTH_MEDIUM_SLOW",
  id = "GLISCOR",
  items = {},
  levelMoves = {{level = 1, move = "SAND_ATTACK"}, {level = 1, move = "HARDEN"}, {level = 13, move = "QUICK_ATTACK"}, {level = 16, move = "FURY_CUTTER"}, {level = 35, move = "SCREECH"}, {level = 45, move = "CRABHAMMER"}, {level = 50, move = "SWORDS_DANCE"}},
  name = "GLISCOR",
  palette = {normal = {{148, 74, 222}, {140, 16, 16}}, shiny = {{82, 123, 230}, {115, 90, 0}}},
  slug = "gliscor",
  source = "polished-crystal data/pokemon/base_stats/gliscor.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
  tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "EARTHQUAKE", "RETURN", "DIG", "ROCK_SMASH", "DOUBLE_TEAM", "SLUDGE_BOMB", "SANDSTORM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "STEEL_WING", "ROCK_SLIDE", "FALSE_SWIPE", "SWORDS_DANCE", "CUT", "FLY", "STRENGTH", "AGILITY", "BATON_PASS", "COUNTER", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "HEADBUTT", "SLEEP_TALK", "SWAGGER"},
  types = {"GROUND", "FLYING"},
} }
