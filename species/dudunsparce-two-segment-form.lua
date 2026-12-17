-- Art: Polished Crystal Two-Segment @ 8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8; credit Sage Deoxys (catalog: SageDeoxys).
-- Dex entry source: OPEN - open, pending developer.
-- Evolution: Dunsparce levels up knowing Hyper Drill (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: DRILL_RUN, YAWN, HYPER_DRILL, ROOST, DRAGON_RUSH, COIL, ENDEAVOR, HURRICANE, BOOMBURST
return { {
  baseExp = 182,
  baseStats = {attack = 100, defense = 80, hp = 125, specialAttack = 85, specialDefense = 75, speed = 55},
  catchRate = 45,
  cryBase = "DUNSPARCE",
  anim = {tiles = 7, play = {{1, 6}, {2, 6}, {1, 6}, {3, 6}, {1, 6}, {4, 6}, {1, 6}, {0, 6}}, idle = {{1, 6}, {2, 6}, {1, 6}, {2, 6}}},
  dex = 982,
  dexEntry = {heightFt = 11, heightIn = 10, kind = "Land Snake", text = "", text2 = "", weightLbs = 86.4},
  eggGroups = {"EGG_GROUND", "EGG_GROUND"},
  eggGroupsRaw = 85,
  eggMoves = {},
  eggSteps = 20,
  entry_key = "pokemon:dudunsparce:two-segment-form:art:two-segment-form",
  evolutions = {},
  evolvesFrom = {{species = "DUNSPARCE", method = "EVOLVE_ES", conditions = {knowsMove = "HYPER_DRILL"}}},
  genderRatio = 127,
  growthRate = "GROWTH_MEDIUM_FAST",
  id = "DUDUNSPARCE",
  items = {},
  levelMoves = {{level = 1, move = "DEFENSE_CURL"}, {level = 1, move = "FLAIL"}, {level = 4, move = "MUD_SLAP"}, {level = 8, move = "ROLLOUT"}, {level = 12, move = "GLARE"}, {level = 16, move = "SCREECH"}, {level = 20, move = "ANCIENTPOWER"}, {level = 48, move = "DOUBLE_EDGE"}},
  name = "DUDUNSPARCE",
  palette = {normal = {{255, 197, 49}, {66, 123, 189}}, shiny = {{255, 197, 49}, {255, 41, 173}}},
  slug = "dudunsparce-two-segment-form",
  source = "polished-crystal data/pokemon/base_stats/dudunsparce.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
  tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "DIG", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "FLAMETHROWER", "FIRE_BLAST", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "ROCK_SLIDE", "THUNDER_WAVE", "STRENGTH", "AGILITY", "BATON_PASS", "BODY_SLAM", "COUNTER", "DEFENSE_CURL", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "HEADBUTT", "ROLLOUT", "SLEEP_TALK", "SWAGGER", "ZAP_CANNON"},
  types = {"NORMAL"},
} }
