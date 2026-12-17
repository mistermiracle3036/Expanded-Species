-- Dex entry source: black.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ERUPTION, BULLDOZE, INCINERATE, LAVA_PLUME, EARTH_POWER, YAWN
return { {
  baseExp = 161,
  baseStats = {attack = 100, defense = 70, hp = 70, specialAttack = 105, specialDefense = 75, speed = 40},
  catchRate = 150,
  cryBase = "TAUROS",
  dex = 323,
  dexEntry = {heightFt = 6, heightIn = 3, kind = "Eruption", text = "It has volcanoes<NEXT>on its back. If<NEXT>magma builds up in", text2 = "its body, it<NEXT>shudders, then<NEXT>erupts violently.", weightLbs = 485},
  eggGroups = {"EGG_GROUND", "EGG_GROUND"},
  eggGroupsRaw = 85,
  eggMoves = {},
  eggSteps = 20,
  entry_key = "pokemon:camerupt:default:art:default",
  evolutions = {},
  genderRatio = 127,
  growthRate = "GROWTH_MEDIUM_FAST",
  id = "CAMERUPT",
  items = {},
  levelMoves = {{level = 1, move = "ROCK_SLIDE"}, {level = 1, move = "TACKLE"}, {level = 1, move = "GROWL"}, {level = 1, move = "EMBER"}, {level = 1, move = "FISSURE"}, {level = 1, move = "FOCUS_ENERGY"}, {level = 19, move = "AMNESIA"}, {level = 29, move = "CURSE"}, {level = 31, move = "TAKE_DOWN"}, {level = 46, move = "EARTHQUAKE"}},
  name = "CAMERUPT",
  anim = {tiles = 7, play = {{1, 10}, {2, 16}, {3, 14}, {2, 18}, {4, 8}, {0, 8}, {4, 8}}, idle = {{4, 10}}},
  palette = {normal = {{189, 173, 74}, {239, 58, 0}}, shiny = {{206, 123, 58}, {82, 58, 115}}},
  slug = "camerupt",
  source = "official-stats",
  tmhm = {"ROCK_SMASH", "FIRE_BLAST", "FLAMETHROWER", "SUNNY_DAY", "SOLARBEAM", "EARTHQUAKE", "EXPLOSION", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "ROCK_SLIDE", "SANDSTORM", "ENDURE", "DIG"},
  types = {"FIRE", "GROUND"},
} }
