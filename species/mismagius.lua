-- Dex entry source: omega-ruby.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASTONISH, MAGICAL_LEAF, POWER_GEM, PHANTOM_FORCE, MYSTICAL_FIRE
return { {
  baseExp = 173,
  baseStats = {attack = 60, defense = 60, hp = 60, specialAttack = 105, specialDefense = 105, speed = 105},
  catchRate = 45,
  cryBase = "MISDREAVUS",
  anim = {tiles = 7, play = {{0, 4}, {254, 7}, {3, 3}, {2, 3}, {253, 2}, {1, 30}}, idle = {{3, 5}, {0, 5}, {3, 5}}},
  dex = 429,
  dexEntry = {heightFt = 2, heightIn = 11, kind = "MAGICAL", text = "It chants<NEXT>incantations.<NEXT>While they usually", text2 = "torment targets,<NEXT>some chants bring<NEXT>happiness.", weightLbs = 9.7},
  eggGroups = {"EGG_INDETERMINATE", "EGG_INDETERMINATE"},
  eggGroupsRaw = 187,
  eggMoves = {},
  eggSteps = 25,
  entry_key = "pokemon:mismagius:default:art:default",
  evolutions = {},
  genderRatio = 127,
  growthRate = "GROWTH_FAST",
  id = "MISMAGIUS",
  items = {},
  levelMoves = {{level = 1, move = "GROWL"}, {level = 1, move = "SPITE"}},
  name = "MISMAGIUS",
  palette = {normal = {{230, 41, 140}, {66, 49, 99}}, shiny = {{222, 197, 58}, {132, 132, 41}}},
  slug = "mismagius",
  source = "polished-crystal data/pokemon/base_stats/mismagius.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
  tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "THUNDERBOLT", "THUNDER", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "DOUBLE_TEAM", "FLAMETHROWER", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "FLASH", "THUNDER_WAVE", "CHARM", "DEFENSE_CURL", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "HEADBUTT", "ICY_WIND", "SLEEP_TALK", "SWAGGER"},
  types = {"GHOST"},
} }
