-- Source: official-stats | Gen 5 | PBS/pokemon.txt [520] and PBS/tm.txt | Dex: black
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_BIRD / PIDGEY
-- Dropped level: TAUNT, AIRCUTTER, FEATHERDANCE, AIRSLASH, ROOST, TAILWIND
-- Dropped tmhm: UTURN, TAUNT, HEATWAVE, AERIALACE, DEFOG, ROOST, TAILWIND, UPROAR, FACADE, ROUND, ECHOEDVOICE, CONFIDE, WORKUP, AIRSLASH, DUALWINGBEAT
return {
  {
    id = "TRANQUILL",
    slug = "tranquill",
    name = "TRANQUILL",
    dex = 520,
    types = {"NORMAL", "FLYING"},
    baseStats = {hp = 62, attack = 77, defense = 62, specialAttack = 50, specialDefense = 42, speed = 65},
    catchRate = 120,
    baseExp = 125,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_FLYING", "EGG_FLYING"},
    eggGroupsRaw = 68,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "GUST"}, {level = 1, move = "GROWL"}, {level = 1, move = "LEER"}, {level = 1, move = "QUICK_ATTACK"}, {level = 20, move = "SWAGGER"}, {level = 34, move = "DETECT"}, {level = 56, move = "SKY_ATTACK"}},
    tmhm = {"SUNNY_DAY", "SKY_ATTACK", "FLY", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "STEEL_WING", "RAIN_DANCE", "ENDURE", "FOCUS_ENERGY", "SWIFT", "AGILITY"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "UNFEZANT", level = 32}},
    items = {},
    cryBase = "PIDGEY",
    palette = {normal = {{163, 153, 138}, {66, 106, 70}}, shiny = {{106, 169, 71}, {73, 112, 11}}},
    dexEntry = {kind = "WILD PIGEON", heightFt = 2, heightIn = 0, weightLbs = 33.1, text = "It can return<NEXT>to its Trainer's<NEXT>location", text2 = "regardless of<NEXT>the distance<NEXT>separating them."},
    entry_key = "pokemon:tranquill:default:art:default",
    source = "official-stats",
  }
}
