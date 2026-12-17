-- Source: official-stats. Dex: moon. extra RGB, Fairy removed, 3 level moves
-- Art: SupahSanti (front), Bummer (back)
-- Shared icon proposal: ICON_MOTH. Cry proposal: BUTTERFREE. National reference only.
-- Uncommon held item omitted (no matching slot): HONEY
return { {
    id = "CUTIEFLY",
    slug = "cutiefly",
    name = "CUTIEFLY",
    dex = 742,
    types = {"BUG", "FAIRY"},
    baseStats = {hp = 40, attack = 45, defense = 40, specialAttack = 55, specialDefense = 40, speed = 84},
    catchRate = 190,
    baseExp = 61,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_FAIRY"},
    eggGroupsRaw = 54,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "ABSORB"}, {level = 6, move = "STUN_SPORE"}, {level = 12, move = "SWEET_SCENT"}},
    tmhm = {"LEECH_LIFE", "THIEF", "SUNNY_DAY", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "PSYCHIC_M", "LIGHT_SCREEN", "REFLECT", "REST", "ENDURE", "SWIFT", "BATON_PASS", "CHARM"},
    eggMoves = {"BATON_PASS"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "RIBOMBEE", level = 25}},
    items = {},
    cryBase = "BUTTERFREE",
    palette = {normal = {{239, 219, 75}, {157, 118, 60}}, shiny = {{255, 140, 255}, {140, 49, 49}}},
    dexEntry = {kind = "BEE FLY", heightFt = 0, heightIn = 4, weightLbs = 0.4, text = "Myriads of<NEXT>Cutiefly flutter<NEXT>above the heads", text2 = "of people who have<NEXT>auras resembling<NEXT>those of flowers."},
    entry_key = "pokemon:cutiefly:default:art:default",
    source = "official-stats",
} }
