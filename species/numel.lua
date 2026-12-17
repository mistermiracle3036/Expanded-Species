-- Dex entry source: heartgold.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: BULLDOZE, INCINERATE, LAVA_PLUME, EARTH_POWER
return { {
  baseExp = 61,
  baseStats = {attack = 60, defense = 40, hp = 60, specialAttack = 65, specialDefense = 45, speed = 35},
  catchRate = 255,
  cryBase = "TAUROS",
  dex = 322,
  dexEntry = {heightFt = 2, heightIn = 4, kind = "NUMB", text = "The flaming magma<NEXT>it stores in the<NEXT>hump on its back", text2 = "is the source of<NEXT>its tremendous<NEXT>power.", weightLbs = 52.9},
  eggGroups = {"EGG_GROUND", "EGG_GROUND"},
  eggGroupsRaw = 85,
  eggMoves = {"SCARY_FACE", "BODY_SLAM", "ROLLOUT", "DEFENSE_CURL", "STOMP", "ANCIENTPOWER", "ENDURE", "GROWTH"},
  eggSteps = 20,
  entry_key = "pokemon:numel:default:art:default",
  evolutions = {{into = "CAMERUPT", level = 33, method = "EVOLVE_LEVEL"}},
  genderRatio = 127,
  growthRate = "GROWTH_MEDIUM_FAST",
  id = "NUMEL",
  items = {},
  levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 5, move = "EMBER"}, {level = 8, move = "FOCUS_ENERGY"}, {level = 19, move = "AMNESIA"}, {level = 29, move = "CURSE"}, {level = 31, move = "TAKE_DOWN"}, {level = 40, move = "EARTHQUAKE"}, {level = 43, move = "FLAMETHROWER"}, {level = 47, move = "DOUBLE_EDGE"}},
  name = "NUMEL",
  anim = {tiles = 7, play = {{1, 8}, {2, 8}, {3, 10}, {2, 10}, {3, 18}, {4, 6}}, idle = {{5, 8}, {0, 8}, {5, 8}}},
  palette = {normal = {{255, 197, 8}, {82, 140, 16}}, shiny = {{206, 165, 74}, {16, 123, 156}}},
  slug = "numel",
  source = "official-stats",
  tmhm = {"ROCK_SMASH", "FIRE_BLAST", "FLAMETHROWER", "SUNNY_DAY", "EARTHQUAKE", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "ROCK_SLIDE", "SANDSTORM", "ENDURE", "DIG"},
  types = {"FIRE", "GROUND"},
} }
