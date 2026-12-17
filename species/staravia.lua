-- Dex entry source: heartgold.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ENDEAVOR, AERIAL_ACE, BRAVE_BIRD, FINAL_GAMBIT
return { {
  baseExp = 119,
  baseStats = {attack = 75, defense = 50, hp = 55, specialAttack = 40, specialDefense = 40, speed = 80},
  catchRate = 120,
  cryBase = "PIDGEOTTO",
  dex = 397,
  dexEntry = {heightFt = 2, heightIn = 0, kind = "STARLING", text = "They maintain huge<NEXT>flocks, although<NEXT>fierce scuffles", text2 = "break out between<NEXT>various flocks.", weightLbs = 34.2},
  eggGroups = {"EGG_FLYING"},
  eggGroupsRaw = 68,
  eggMoves = {},
  eggSteps = 15,
  entry_key = "pokemon:staravia:default:art:default",
  evolutions = {{into = "STARAPTOR", level = 34, method = "EVOLVE_LEVEL"}},
  genderRatio = 127,
  growthRate = "GROWTH_MEDIUM_SLOW",
  iconFallback = "PIDGEY",
  id = "STARAVIA",
  items = {},
  levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 1, move = "QUICK_ATTACK"}, {level = 9, move = "WING_ATTACK"}, {level = 13, move = "DOUBLE_TEAM"}, {level = 23, move = "WHIRLWIND"}, {level = 33, move = "TAKE_DOWN"}, {level = 38, move = "AGILITY"}},
  name = "STARAVIA",
  palette = {normal = {{255, 146, 41}, {123, 115, 90}}, shiny = {{240, 176, 56}, {144, 104, 80}}},
  slug = "staravia",
  source = "official-stats",
  tmhm = {"THIEF", "SUNNY_DAY", "FLY", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "STEEL_WING", "RAIN_DANCE", "ENDURE", "SWIFT"},
  types = {"NORMAL", "FLYING"},
} }
