-- Source: official-stats | Gen 5 | PBS/pokemon.txt [540] and PBS/tm.txt | Dex: black-2
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_CATERPILLAR / CATERPIE
-- shiny index order by pixel correspondence
-- omit uncommon MENTALHERB (no third slot)
-- Dropped level: BUGBITE, STRUGGLEBUG, STICKYWEB, BUGBUZZ
-- Dropped tmhm: SIGNALBEAM, BUGBITE, STRUGGLEBUG, PAYBACK, ELECTROWEB, ENERGYBALL, SEEDBOMB, GRASSKNOT, WORRYSEED, FACADE, ROUND, CONFIDE, NATUREPOWER, CALMMIND, MAGICCOAT, IRONDEFENSE
-- Dropped egg: SILVERWIND, MEFIRST, CAMOUFLAGE, AIRSLASH, GRASSYTERRAIN
return {
  {
    id = "SEWADDLE",
    slug = "sewaddle",
    name = "SEWADDLE",
    dex = 540,
    types = {"BUG", "GRASS"},
    baseStats = {hp = 45, attack = 53, defense = 70, specialAttack = 40, specialDefense = 60, speed = 42},
    catchRate = 255,
    baseExp = 62,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_BUG"},
    eggGroupsRaw = 51,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "STRING_SHOT"}, {level = 15, move = "RAZOR_LEAF"}, {level = 29, move = "ENDURE"}, {level = 43, move = "FLAIL"}},
    tmhm = {"SUNNY_DAY", "SOLARBEAM", "GIGA_DRAIN", "SYNTHESIS", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "LIGHT_SCREEN", "REST", "ENDURE"},
    eggMoves = {"SCREECH", "RAZOR_WIND", "MIND_READER", "AGILITY", "BATON_PASS"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "SWADLOON", level = 20}},
    items = {},
    cryBase = "CATERPIE",
    palette = {normal = {{116, 206, 0}, {255, 132, 0}}, shiny = {{0, 146, 109}, {123, 224, 0}}},
    dexEntry = {kind = "SEWING", heightFt = 1, heightIn = 0, weightLbs = 5.5, text = "Since this Pokémon<NEXT>makes its own<NEXT>clothes out of", text2 = "leaves, it is a<NEXT>popular mascot for<NEXT>fashion designers."},
    entry_key = "pokemon:sewaddle:default:art:default",
    source = "official-stats",
  }
}
