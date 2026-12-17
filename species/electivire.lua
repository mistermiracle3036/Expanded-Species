-- Dex entry source: heartgold.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: CHARGE, SHOCK_WAVE, DISCHARGE, GIGA_IMPACT
return { {
  baseExp = 243,
  baseStats = {attack = 123, defense = 67, hp = 75, specialAttack = 95, specialDefense = 85, speed = 95},
  catchRate = 30,
  cryBase = "ELECTABUZZ",
  dex = 466,
  dexEntry = {heightFt = 5, heightIn = 11, kind = "Thunderbolt", text = "As its electric<NEXT>charge amplifies,<NEXT>blue sparks begin", text2 = "to crackle between<NEXT>its horns.", weightLbs = 305.6},
  eggGroups = {"EGG_HUMANSHAPE", "EGG_HUMANSHAPE"},
  eggGroupsRaw = 136,
  eggMoves = {},
  eggSteps = 25,
  entry_key = "pokemon:electivire:default:art:default",
  evolutions = {},
  genderRatio = 63,
  growthRate = "GROWTH_MEDIUM_FAST",
  id = "ELECTIVIRE",
  items = {},
  levelMoves = {{level = 1, move = "LEER"}, {level = 1, move = "THUNDERSHOCK"}, {level = 1, move = "QUICK_ATTACK"}, {level = 12, move = "SWIFT"}, {level = 20, move = "THUNDER_WAVE"}, {level = 24, move = "SCREECH"}, {level = 28, move = "THUNDERPUNCH"}, {level = 40, move = "LOW_KICK"}, {level = 46, move = "THUNDERBOLT"}, {level = 52, move = "LIGHT_SCREEN"}, {level = 58, move = "THUNDER"}},
  name = "ELECTIVIRE",
  anim = {tiles = 7, play = {{1, 8}, {2, 24}, {254, 4}, {3, 3}, {2, 3}, {253, 3}, {254, 2}, {3, 6}, {2, 6}, {253, 7}}, idle = {{254, 2}, {4, 6}, {0, 6}, {253, 1}, {5, 8}}},
  palette = {normal = {{255, 255, 41}, {197, 132, 41}}, shiny = {{255, 206, 0}, {148, 165, 0}}},
  slug = "electivire",
  source = "polished-crystal data/pokemon/base_stats/electivire.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
  tmhm = {"DYNAMICPUNCH", "CURSE", "TOXIC", "HIDDEN_POWER", "HYPER_BEAM", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "DIG", "PSYCHIC_M", "ROCK_SMASH", "DOUBLE_TEAM", "FLAMETHROWER", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "ROCK_SLIDE", "FLASH", "THUNDER_WAVE", "STRENGTH", "BODY_SLAM", "COUNTER", "DOUBLE_EDGE", "ENDURE", "FIRE_PUNCH", "HEADBUTT", "ICE_PUNCH", "SEISMIC_TOSS", "SLEEP_TALK", "SWAGGER", "THUNDERPUNCH", "ZAP_CANNON"},
  types = {"ELECTRIC"},
} }
