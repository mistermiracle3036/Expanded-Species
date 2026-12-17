-- Source: official-stats
-- Dex source: diamond. National dex reference only.
-- Art: Nuuk
-- Proposed icon ICON_GHOST, cryBase GASTLY.
-- Fluctuating -> GROWTH_SLOW
-- growthRate GROWTH_FLUCTUATING is the real curve (was the stand-in GROWTH_SLOW). The Expanded Species runtime registers it; REQUESTS 2490.
return {
  {
    id = "DRIFLOON",
    slug = "drifloon",
    name = "DRIFLOON",
    dex = 425,
    types = {"GHOST", "FLYING"},
    baseStats = {hp = 90, attack = 50, defense = 34, specialAttack = 60, specialDefense = 44, speed = 70},
    catchRate = 125,
    baseExp = 70,
    growthRate = "GROWTH_FLUCTUATING",
    genderRatio = 127,
    eggGroups = {"EGG_INDETERMINATE", "EGG_INDETERMINATE"},
    eggGroupsRaw = 187,
    eggSteps = 30,
    levelMoves = {{level = 1, move = "MINIMIZE"}, {level = 4, move = "GUST"}, {level = 8, move = "FOCUS_ENERGY"}, {level = 20, move = "SHADOW_BALL"}, {level = 29, move = "SELFDESTRUCT"}, {level = 32, move = "DESTINY_BOND"}, {level = 36, move = "BATON_PASS"}, {level = 44, move = "EXPLOSION"}},
    tmhm = {"THIEF", "THUNDER", "THUNDERBOLT", "THUNDER_WAVE", "SUNNY_DAY", "SHADOW_BALL", "SPITE", "ICY_WIND", "EXPLOSION", "HIDDEN_POWER", "CUT", "SNORE", "BIND", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PAIN_SPLIT", "PROTECT", "PSYCH_UP", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "PSYCHIC_M", "REST", "RAIN_DANCE", "ENDURE", "BODY_SLAM", "SELFDESTRUCT", "FOCUS_ENERGY", "SWIFT", "BATON_PASS", "AMNESIA"},
    eggMoves = {"BODY_SLAM", "DESTINY_BOND", "DISABLE", "HAZE", "HYPNOSIS"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "DRIFBLIM", level = 28}},
    items = {},
    cryBase = "GASTLY",
    anim = {tiles = 7, play = {{1, 4}, {2, 8}, {1, 8}, {2, 8}, {254, 3}, {1, 4}, {2, 4}, {253, 5}, {3, 8}, {4, 8}}, idle = {{3, 8}, {4, 8}}},
    palette = {normal = {{255, 181, 33}, {148, 33, 181}}, shiny = {{107, 230, 239}, {214, 156, 0}}},
    dexEntry = {kind = "BALLOON", heightFt = 1, heightIn = 4, weightLbs = 2.6, text = "A Pokémon formed<NEXT>by the spirits of<NEXT>people and", text2 = "Pokémon. It loves<NEXT>damp, humid<NEXT>seasons."},
    entry_key = "pokemon:drifloon:default:art:default",
    source = "official-stats",
  }
}
