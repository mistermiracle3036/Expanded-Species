-- Source: official-stats | Gen 5 | PBS/pokemon.txt [581] and PBS/tm.txt | Dex: black
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_BIRD / PSYDUCK
-- Dropped tmhm: AERIALACE, DEFOG, ROOST, TAILWIND, HAIL, GIGAIMPACT, UPROAR, FACADE, ROUND, ENDEAVOR, CONFIDE, LIQUIDATION, DIVE, SCALD, WATERPULSE
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: DEFOG, WATER_PULSE, AERIAL_ACE, FEATHER_DANCE, AQUA_RING, AIR_SLASH, ROOST, TAILWIND, BRAVE_BIRD, HURRICANE
return {
  {
    id = "SWANNA",
    slug = "swanna",
    name = "SWANNA",
    dex = 581,
    types = {"WATER", "FLYING"},
    baseStats = {hp = 75, attack = 87, defense = 63, specialAttack = 87, specialDefense = 63, speed = 98},
    catchRate = 45,
    baseExp = 166,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_WATER_1", "EGG_FLYING"},
    eggGroupsRaw = 36,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "WING_ATTACK"}, {level = 1, move = "WATER_GUN"}, {level = 19, move = "BUBBLEBEAM"}, {level = 34, move = "RAIN_DANCE"}},
    tmhm = {"SKY_ATTACK", "FLY", "ICE_BEAM", "ICY_WIND", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "STEEL_WING", "SURF", "RAIN_DANCE", "ENDURE"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "PSYDUCK",
    palette = {normal = {{146, 170, 251}, {47, 87, 147}}, shiny = {{239, 177, 255}, {141, 86, 203}}},
    dexEntry = {kind = "WHITE BIRD", heightFt = 4, heightIn = 3, weightLbs = 53.4, text = "Swanna start to<NEXT>dance at dusk.<NEXT>The one dancing", text2 = "in the middle is<NEXT>the leader of the<NEXT>flock."},
    entry_key = "pokemon:swanna:default:art:default",
    source = "official-stats",
  }
}
