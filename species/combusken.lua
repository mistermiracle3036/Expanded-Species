-- Dex entry source: black.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: FLAME_CHARGE, AERIAL_ACE, BOUNCE, BLAZE_KICK, BULK_UP, FLARE_BLITZ
return { {
  baseExp = 142,
  baseStats = {attack = 85, defense = 60, hp = 60, specialAttack = 85, specialDefense = 60, speed = 55},
  catchRate = 45,
  cryBase = "CYNDAQUIL",
  dex = 256,
  dexEntry = {heightFt = 2, heightIn = 11, kind = "YOUNG FOWL", text = "Its kicking<NEXT>mastery lets it<NEXT>loose 10 kicks per", text2 = "second. It emits<NEXT>sharp cries to<NEXT>intimidate foes.", weightLbs = 43},
  eggGroups = {"EGG_GROUND", "EGG_GROUND"},
  eggGroupsRaw = 85,
  eggMoves = {},
  eggSteps = 20,
  entry_key = "pokemon:combusken:default:art:default",
  evolutions = {{into = "BLAZIKEN", level = 36, method = "EVOLVE_LEVEL"}},
  genderRatio = 31,
  growthRate = "GROWTH_MEDIUM_SLOW",
  id = "COMBUSKEN",
  items = {},
  levelMoves = {{level = 1, move = "DOUBLE_KICK"}, {level = 1, move = "SCRATCH"}, {level = 1, move = "GROWL"}, {level = 1, move = "EMBER"}, {level = 1, move = "QUICK_ATTACK"}, {level = 12, move = "DETECT"}, {level = 15, move = "SAND_ATTACK"}, {level = 25, move = "SLASH"}, {level = 35, move = "FOCUS_ENERGY"}, {level = 50, move = "REVERSAL"}},
  name = "COMBUSKEN",
  anim = {tiles = 7, play = {{0, 4}, {1, 20}, {2, 8}, {1, 28}, {0, 8}, {3, 8}}, idle = {{4, 6}, {0, 6}, {4, 6}}},
  palette = {normal = {{255, 206, 66}, {214, 49, 0}}, shiny = {{247, 197, 99}, {123, 49, 41}}},
  slug = "combusken",
  source = "official-stats",
  tmhm = {"THUNDERPUNCH", "ROCK_SMASH", "LOW_KICK", "FIRE_BLAST", "FLAMETHROWER", "FIRE_PUNCH", "SUNNY_DAY", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "TOXIC", "REST", "ROCK_SLIDE", "ENDURE", "MEGA_KICK", "BODY_SLAM", "MEGA_PUNCH", "FOCUS_ENERGY", "SWIFT", "AGILITY", "REVERSAL", "BATON_PASS", "FIRE_SPIN", "DIG"},
  types = {"FIRE", "FIGHTING"},
} }
