-- Source: official-stats | Gen 5 | PBS/pokemon.txt [519] and PBS/tm.txt | Dex: white
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_BIRD / PIDGEY
-- Dropped level: TAUNT, AIRCUTTER, FEATHERDANCE, AIRSLASH, ROOST, TAILWIND
-- Dropped tmhm: UTURN, TAUNT, HEATWAVE, AERIALACE, DEFOG, ROOST, TAILWIND, UPROAR, FACADE, ROUND, ECHOEDVOICE, CONFIDE, WORKUP, AIRSLASH, DUALWINGBEAT
-- Dropped egg: UPROAR, BESTOW, WISH, LUCKYCHANT, NIGHTSLASH, DEFOG
return {
  {
    id = "PIDOVE",
    slug = "pidove",
    name = "PIDOVE",
    dex = 519,
    types = {"NORMAL", "FLYING"},
    baseStats = {hp = 50, attack = 55, defense = 50, specialAttack = 36, specialDefense = 30, speed = 43},
    catchRate = 255,
    baseExp = 53,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_FLYING", "EGG_FLYING"},
    eggGroupsRaw = 68,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "GUST"}, {level = 1, move = "GROWL"}, {level = 4, move = "LEER"}, {level = 8, move = "QUICK_ATTACK"}, {level = 20, move = "SWAGGER"}, {level = 28, move = "DETECT"}, {level = 44, move = "SKY_ATTACK"}},
    tmhm = {"SUNNY_DAY", "SKY_ATTACK", "FLY", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "STEEL_WING", "RAIN_DANCE", "ENDURE", "FOCUS_ENERGY", "SWIFT", "AGILITY"},
    eggMoves = {"STEEL_WING", "HYPNOSIS", "MORNING_SUN"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "TRANQUILL", level = 21}},
    items = {},
    cryBase = "PIDGEY",
    palette = {normal = {{163, 153, 138}, {66, 106, 70}}, shiny = {{170, 158, 168}, {86, 86, 68}}},
    dexEntry = {kind = "TINY PIGEON", heightFt = 1, heightIn = 0, weightLbs = 4.6, text = "These Pokémon live<NEXT>in cities. They<NEXT>are accustomed", text2 = "to people. Flocks<NEXT>often gather in<NEXT>parks and plazas."},
    entry_key = "pokemon:pidove:default:art:default",
    source = "official-stats",
  }
}
