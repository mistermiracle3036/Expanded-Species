-- Source: official-stats | Gen 5 | PBS/pokemon.txt [521] and PBS/tm.txt | Dex: black-2
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_BIRD / PIDGEY
-- Dropped level: TAUNT, AIRCUTTER, FEATHERDANCE, AIRSLASH, ROOST, TAILWIND
-- Dropped tmhm: UTURN, TAUNT, HEATWAVE, AERIALACE, DEFOG, ROOST, TAILWIND, GIGAIMPACT, UPROAR, FACADE, ROUND, ECHOEDVOICE, CONFIDE, WORKUP, AIRSLASH, DUALWINGBEAT, BRAVEBIRD, HURRICANE
return {
  {
    id = "UNFEZANT",
    slug = "unfezant",
    name = "UNFEZANT",
    dex = 521,
    types = {"NORMAL", "FLYING"},
    baseStats = {hp = 80, attack = 115, defense = 80, specialAttack = 65, specialDefense = 55, speed = 93},
    catchRate = 45,
    baseExp = 220,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_FLYING", "EGG_FLYING"},
    eggGroupsRaw = 68,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "GUST"}, {level = 1, move = "GROWL"}, {level = 1, move = "LEER"}, {level = 1, move = "QUICK_ATTACK"}, {level = 20, move = "SWAGGER"}, {level = 36, move = "DETECT"}, {level = 66, move = "SKY_ATTACK"}},
    tmhm = {"SUNNY_DAY", "SKY_ATTACK", "FLY", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "STEEL_WING", "RAIN_DANCE", "ENDURE", "FOCUS_ENERGY", "SWIFT", "AGILITY"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "PIDGEY",
    palette = {normal = {{163, 153, 138}, {66, 106, 70}}, shiny = {{190, 157, 168}, {170, 0, 90}}},
    dexEntry = {kind = "PROUD", heightFt = 3, heightIn = 11, weightLbs = 63.9, text = "Males swing the<NEXT>plumage on their<NEXT>heads to threaten", text2 = "others, but<NEXT>females are better<NEXT>at flying."},
    entry_key = "pokemon:unfezant:default:art:default",
    source = "official-stats",
  }
}
