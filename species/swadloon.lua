-- Source: official-stats | Gen 5 | PBS/pokemon.txt [541] and PBS/tm.txt | Dex: black-2
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_CATERPILLAR / CATERPIE
-- PROTECT evolution reminder at level 1 only
-- friendship at level up
-- omit uncommon MENTALHERB (no third slot)
-- Dropped tmhm: SIGNALBEAM, BUGBITE, STRUGGLEBUG, PAYBACK, ELECTROWEB, ENERGYBALL, SEEDBOMB, GRASSKNOT, WORRYSEED, FACADE, ROUND, CONFIDE, NATUREPOWER, CALMMIND, MAGICCOAT, IRONDEFENSE
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: BUG_BITE, STRUGGLE_BUG, STICKY_WEB, BUG_BUZZ
return {
  {
    id = "SWADLOON",
    slug = "swadloon",
    name = "SWADLOON",
    dex = 541,
    types = {"BUG", "GRASS"},
    baseStats = {hp = 55, attack = 63, defense = 90, specialAttack = 50, specialDefense = 80, speed = 42},
    catchRate = 120,
    baseExp = 133,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_BUG"},
    eggGroupsRaw = 51,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "PROTECT"}, {level = 1, move = "TACKLE"}, {level = 1, move = "RAZOR_LEAF"}, {level = 1, move = "STRING_SHOT"}, {level = 29, move = "ENDURE"}, {level = 43, move = "FLAIL"}},
    tmhm = {"SUNNY_DAY", "SOLARBEAM", "GIGA_DRAIN", "SYNTHESIS", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "LIGHT_SCREEN", "REST", "ENDURE"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_HAPPINESS", into = "LEAVANNY", time = "ANYTIME"}},
    items = {},
    cryBase = "CATERPIE",
    palette = {normal = {{179, 225, 141}, {53, 170, 118}}, shiny = {{0, 255, 66}, {131, 167, 0}}},
    dexEntry = {kind = "LEAF-WRAPPED", heightFt = 1, heightIn = 8, weightLbs = 16.1, text = "Preferring dark,<NEXT>damp places, it<NEXT>spends the entire", text2 = "day eating fallen<NEXT>leaves that lie<NEXT>around it."},
    entry_key = "pokemon:swadloon:default:art:default",
    source = "official-stats",
  }
}
