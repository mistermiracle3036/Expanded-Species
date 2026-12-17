-- Dex entry source: alpha-sapphire.
-- Evolution: Magneton with a Thunder Stone (the current games) (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ELECTRIC_TERRAIN, MAGNETIC_FLUX, ELECTRO_BALL, GYRO_BALL, MAGNET_RISE, FLASH_CANNON, DISCHARGE, METAL_SOUND
return { {
  baseExp = 241,
  baseStats = {attack = 70, defense = 115, hp = 70, specialAttack = 130, specialDefense = 90, speed = 60},
  catchRate = 30,
  cryBase = "MAGNETON",
  dex = 462,
  dexEntry = {heightFt = 3, heightIn = 11, kind = "Magnet Area", text = "It evolved from<NEXT>exposure to a<NEXT>special magnetic", text2 = "field. Three units<NEXT>generate<NEXT>magnetism.", weightLbs = 396.8},
  eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
  eggGroupsRaw = 170,
  eggMoves = {},
  eggSteps = 20,
  entry_key = "pokemon:magnezone:default:art:default",
  evolutions = {},
  evolvesFrom = {{species = "MAGNETON", method = "EVOLVE_ITEM", item = "THUNDERSTONE"}},
  genderRatio = 255,
  growthRate = "GROWTH_MEDIUM_FAST",
  id = "MAGNEZONE",
  items = {"METAL_COAT"},
  levelMoves = {{level = 1, move = "MIRROR_COAT"}, {level = 1, move = "TRI_ATTACK"}, {level = 1, move = "TACKLE"}, {level = 1, move = "THUNDER_WAVE"}, {level = 1, move = "THUNDERSHOCK"}, {level = 1, move = "SUPERSONIC"}, {level = 20, move = "SPARK"}, {level = 24, move = "SCREECH"}, {level = 52, move = "LIGHT_SCREEN"}, {level = 58, move = "LOCK_ON"}, {level = 64, move = "ZAP_CANNON"}},
  name = "MAGNEZONE",
  anim = {tiles = 7, play = {{254, 7}, {1, 4}, {0, 4}, {253, 1}, {1, 4}, {254, 3}, {2, 5}, {3, 5}, {253, 6}}, idle = {{0, 8}, {3, 8}, {0, 8}, {3, 8}}},
  palette = {normal = {{123, 140, 197}, {255, 49, 16}}, shiny = {{107, 132, 148}, {8, 189, 222}}},
  slug = "magnezone",
  source = "polished-crystal data/pokemon/base_stats/magnezone.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
  tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "THUNDERBOLT", "THUNDER", "RETURN", "DOUBLE_TEAM", "REFLECT", "SWIFT", "SUBSTITUTE", "REST", "EXPLOSION", "FLASH", "THUNDER_WAVE", "AGILITY", "DOUBLE_EDGE", "ENDURE", "ROLLOUT", "SLEEP_TALK", "SWAGGER", "ZAP_CANNON"},
  types = {"ELECTRIC", "STEEL"},
} }
