-- Source: official-stats
-- Dex source: diamond. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_GHOST, cryBase GASTLY.
-- Fluctuating -> GROWTH_SLOW
-- growthRate GROWTH_FLUCTUATING is the real curve (was the stand-in GROWTH_SLOW). The Expanded Species runtime registers it; REQUESTS 2490.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: PHANTOM_FORCE, ASTONISH, STRENGTH_SAP, PAYBACK, HEX, SPIT_UP, SWALLOW, STOCKPILE, TAILWIND
return {
  {
    id = "DRIFBLIM",
    slug = "drifblim",
    name = "DRIFBLIM",
    dex = 426,
    types = {"GHOST", "FLYING"},
    baseStats = {hp = 150, attack = 80, defense = 44, specialAttack = 90, specialDefense = 54, speed = 80},
    catchRate = 60,
    baseExp = 174,
    growthRate = "GROWTH_FLUCTUATING",
    genderRatio = 127,
    eggGroups = {"EGG_INDETERMINATE", "EGG_INDETERMINATE"},
    eggGroupsRaw = 187,
    eggSteps = 30,
    levelMoves = {{level = 1, move = "GUST"}, {level = 1, move = "FOCUS_ENERGY"}, {level = 1, move = "MINIMIZE"}, {level = 20, move = "SHADOW_BALL"}, {level = 31, move = "SELFDESTRUCT"}, {level = 36, move = "DESTINY_BOND"}, {level = 42, move = "BATON_PASS"}, {level = 54, move = "EXPLOSION"}},
    tmhm = {"THIEF", "THUNDER", "THUNDERBOLT", "THUNDER_WAVE", "SUNNY_DAY", "FLY", "SHADOW_BALL", "SPITE", "ICY_WIND", "EXPLOSION", "HYPER_BEAM", "HIDDEN_POWER", "CUT", "SNORE", "BIND", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PAIN_SPLIT", "PROTECT", "PSYCH_UP", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "PSYCHIC_M", "REST", "RAIN_DANCE", "ENDURE", "BODY_SLAM", "SELFDESTRUCT", "FOCUS_ENERGY", "SWIFT", "BATON_PASS", "AMNESIA"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "GASTLY",
    anim = {tiles = 7, play = {{254, 3}, {1, 10}, {2, 6}, {3, 8}, {253, 1}, {4, 18}}, idle = {{4, 8}, {0, 8}, {4, 8}}},
    palette = {normal = {{255, 181, 33}, {148, 33, 181}}, shiny = {{107, 230, 239}, {214, 156, 0}}},
    dexEntry = {kind = "BLIMP", heightFt = 3, heightIn = 11, weightLbs = 33.1, text = "It's drowzy in<NEXT>daytime, but flies<NEXT>off in the evening", text2 = "in big groups. No<NEXT>one knows where<NEXT>they go."},
    entry_key = "pokemon:drifblim:default:art:default",
    source = "official-stats",
  }
}
