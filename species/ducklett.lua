-- Source: official-stats | Gen 5 | PBS/pokemon.txt [580] and PBS/tm.txt | Dex: white
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_BIRD / PSYDUCK
-- Dropped level: WATERSPORT, DEFOG, WATERPULSE, AERIALACE, FEATHERDANCE, AQUARING, AIRSLASH, ROOST, TAILWIND, BRAVEBIRD, HURRICANE
-- Dropped tmhm: AERIALACE, DEFOG, ROOST, TAILWIND, HAIL, UPROAR, FACADE, ROUND, ENDEAVOR, CONFIDE, LIQUIDATION, DIVE, SCALD, WATERPULSE
-- Dropped egg: BRINE, AIRCUTTER, MEFIRST, LUCKYCHANT, MUDSPORT, AQUAJET
return {
  {
    id = "DUCKLETT",
    slug = "ducklett",
    name = "DUCKLETT",
    dex = 580,
    types = {"WATER", "FLYING"},
    baseStats = {hp = 62, attack = 44, defense = 50, specialAttack = 44, specialDefense = 50, speed = 55},
    catchRate = 190,
    baseExp = 61,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_WATER_1", "EGG_FLYING"},
    eggGroupsRaw = 36,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "WATER_GUN"}, {level = 9, move = "WING_ATTACK"}, {level = 19, move = "BUBBLEBEAM"}, {level = 34, move = "RAIN_DANCE"}},
    tmhm = {"FLY", "ICE_BEAM", "ICY_WIND", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "STEEL_WING", "SURF", "RAIN_DANCE", "ENDURE"},
    eggMoves = {"STEEL_WING", "GUST", "MIRROR_MOVE"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "SWANNA", level = 35}},
    items = {},
    cryBase = "PSYDUCK",
    palette = {normal = {{101, 223, 247}, {0, 140, 192}}, shiny = {{246, 130, 235}, {167, 57, 228}}},
    dexEntry = {kind = "WATER BIRD", heightFt = 1, heightIn = 8, weightLbs = 12.1, text = "When attacked, it<NEXT>uses its feathers<NEXT>to splash water,", text2 = "escaping under<NEXT>cover of the<NEXT>spray."},
    entry_key = "pokemon:ducklett:default:art:default",
    source = "official-stats",
  }
}
