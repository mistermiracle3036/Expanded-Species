-- Source: official-stats | Gen 5 | PBS/pokemon.txt [542] and PBS/tm.txt | Dex: open
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_CATERPILLAR / CATERPIE
-- official SpDef 80 over PBS 70
-- SLASH evolution reminder at level 1 only
-- omit uncommon MENTALHERB (no third slot)
-- open dex text, pending developer
-- Dropped tmhm: XSCISSOR, SIGNALBEAM, BUGBITE, STRUGGLEBUG, THROATCHOP, KNOCKOFF, PAYBACK, ELECTROWEB, AERIALACE, SHADOWCLAW, ENERGYBALL, SEEDBOMB, GRASSKNOT, WORRYSEED, GIGAIMPACT, FACADE, ROUND, CONFIDE, HELPINGHAND, LASERFOCUS, NATUREPOWER, POISONJAB, CALMMIND, MAGICCOAT, IRONDEFENSE, RETALIATE
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: STRUGGLE_BUG, FELL_STINGER, HELPING_HAND, LEAF_BLADE, X_SCISSOR, ENTRAINMENT, LEAF_STORM
return {
  {
    id = "LEAVANNY",
    slug = "leavanny",
    name = "LEAVANNY",
    dex = 542,
    types = {"BUG", "GRASS"},
    baseStats = {hp = 75, attack = 103, defense = 80, specialAttack = 70, specialDefense = 80, speed = 92},
    catchRate = 45,
    baseExp = 225,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_BUG"},
    eggGroupsRaw = 51,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "SLASH"}, {level = 1, move = "TACKLE"}, {level = 1, move = "RAZOR_LEAF"}, {level = 1, move = "STRING_SHOT"}, {level = 1, move = "FALSE_SWIPE"}, {level = 46, move = "SWORDS_DANCE"}},
    tmhm = {"SUNNY_DAY", "SOLARBEAM", "GIGA_DRAIN", "SYNTHESIS", "HYPER_BEAM", "HIDDEN_POWER", "CUT", "SNORE", "FALSE_SWIPE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "HEAL_BELL", "PROTECT", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "TOXIC", "DREAM_EATER", "LIGHT_SCREEN", "REFLECT", "REST", "STEEL_WING", "ENDURE"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "CATERPIE",
    palette = {normal = {{179, 225, 141}, {53, 170, 118}}, shiny = {{249, 221, 0}, {145, 169, 0}}},
    dexEntry = {kind = "NURTURING", heightFt = 3, heightIn = 11, weightLbs = 45.2, text = "It warms its eggs<NEXT>with heat from<NEXT>fermenting leaves.", text2 = "It uses leaves to<NEXT>make warm wraps<NEXT>for Sewaddle."},
    entry_key = "pokemon:leavanny:default:art:default",
    source = "official-stats",
  }
}
