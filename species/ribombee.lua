-- Source: official-stats. Dex: moon. back palette differs, Fairy removed, 3 level moves
-- Art: Bummer (front), leParagon (back)
-- Shared icon proposal: ICON_MOTH. Cry proposal: BUTTERFREE. National reference only.
-- Uncommon held item omitted (no matching slot): HONEY
return { {
    id = "RIBOMBEE",
    slug = "ribombee",
    name = "RIBOMBEE",
    dex = 743,
    types = {"BUG", "FAIRY"},
    baseStats = {hp = 60, attack = 55, defense = 60, specialAttack = 95, specialDefense = 70, speed = 124},
    catchRate = 75,
    baseExp = 162,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_FAIRY"},
    eggGroupsRaw = 54,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "ABSORB"}, {level = 1, move = "STUN_SPORE"}, {level = 1, move = "SWEET_SCENT"}},
    tmhm = {"LEECH_LIFE", "THIEF", "SUNNY_DAY", "SOLARBEAM", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "PSYCHIC_M", "LIGHT_SCREEN", "REFLECT", "REST", "ENDURE", "SWIFT", "BATON_PASS", "CHARM"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "BUTTERFREE",
    palette = {normal = {{224, 196, 32}, {157, 118, 60}}, shiny = {{255, 140, 255}, {140, 49, 49}}},
    dexEntry = {kind = "BEE FLY", heightFt = 0, heightIn = 8, weightLbs = 1.1, text = "Some of Ribombee's<NEXT>pollen puffs<NEXT>are highly", text2 = "nutritious. They<NEXT>are sometimes sold<NEXT>as supplements."},
    entry_key = "pokemon:ribombee:default:art:default",
    source = "official-stats",
} }
