-- Source: polished-crystal data/pokemon/base_stats/sylveon.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8
-- Art: Nuuk
-- Dex: Polished Crystal
-- Proposed ICON_FOX / EEVEE
-- PC Faithful, Fairy Feather omitted
-- Fairy only, provisional NORMAL pending developer
-- Dropped tmhm: CALM_MIND, FACADE, DAZZLINGLEAM, HYPER_VOICE, SKILL_SWAP
-- Evolution: Eevee levels up knowing a Fairy-type move with friendship 160 or more (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: DISARMING_VOICE, COPYCAT, COVET, HELPING_HAND, BABY_DOLL_EYES, DRAINING_KISS, MISTY_TERRAIN, SKILL_SWAP, MOONBLAST, LAST_RESORT
return { {
  id = "SYLVEON",
  slug = "sylveon",
  name = "SYLVEON",
  dex = 700,
  types = {"FAIRY"},
  baseStats = {hp = 95, attack = 65, defense = 65, specialAttack = 110, specialDefense = 130, speed = 60},
  catchRate = 45,
  baseExp = 184,
  growthRate = "GROWTH_MEDIUM_FAST",
  genderRatio = 31,
  eggGroups = {"EGG_GROUND", "EGG_GROUND"},
  eggGroupsRaw = 85,
  eggSteps = 35,
  levelMoves = {{level = 1, move = "BATON_PASS"}, {level = 1, move = "TACKLE"}, {level = 1, move = "TAKE_DOWN"}, {level = 1, move = "DOUBLE_EDGE"}, {level = 1, move = "TAIL_WHIP"}, {level = 1, move = "BITE"}, {level = 1, move = "GROWL"}, {level = 1, move = "CHARM"}, {level = 5, move = "SAND_ATTACK"}, {level = 10, move = "QUICK_ATTACK"}, {level = 20, move = "SWIFT"}, {level = 25, move = "LIGHT_SCREEN"}, {level = 45, move = "PSYCH_UP"}},
  tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "SAFEGUARD", "IRON_TAIL", "RETURN", "DIG", "SHADOW_BALL", "DOUBLE_TEAM", "REFLECT", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "FLASH", "CUT", "DOUBLE_EDGE", "ENDURE", "PAY_DAY", "SLEEP_TALK", "SWAGGER"},
  eggMoves = {"CHARM"},
  evolutions = {},
  evolvesFrom = {{species = "EEVEE", method = "EVOLVE_ES", conditions = {knowsMoveType = "FAIRY", minHappiness = 160}}},
  items = {},
  cryBase = "EEVEE",
  anim = {tiles = 7, play = {{0, 4}, {1, 18}, {2, 8}, {3, 10}, {1, 12}, {2, 10}, {3, 12}}, idle = {{4, 6}, {0, 6}, {4, 6}}},
  palette = {normal = {{66, 156, 222}, {247, 49, 82}}, shiny = {{247, 107, 123}, {33, 140, 230}}},
  dexEntry = {kind = "INTERTWINED", heightFt = 3, heightIn = 3, weightLbs = 51.8, text = "It wraps its<NEXT>ribbonlike feelers<NEXT>around the arm of", text2 = "its beloved train-<NEXT>er and walks with<NEXT>them."},
  entry_key = "pokemon:sylveon:default:art:default",
  source = "polished-crystal data/pokemon/base_stats/sylveon.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
} }
