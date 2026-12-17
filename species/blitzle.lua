-- Source: official-stats | Gen 5 | PBS/pokemon.txt [522] and PBS/tm.txt | Dex: open
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_EQUINE / PONYTA
-- single source mid repeated in unused palette slot
-- front uses three greys, owner review
-- back uses three greys, owner review
-- open dex text, pending developer
-- Dropped tmhm: SIGNALBEAM, SNATCH, WILDCHARGE, VOLTSWITCH, SHOCKWAVE, CHARGEBEAM, MAGNETRISE, FLAMECHARGE, BOUNCE, FACADE, ROUND, CONFIDE
-- Dropped egg: MEFIRST, SHOCKWAVE, SNATCH, FEINT
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: CHARGE, SHOCK_WAVE, FLAME_CHARGE, DISCHARGE, WILD_CHARGE
return {
  {
    id = "BLITZLE",
    slug = "blitzle",
    name = "BLITZLE",
    dex = 522,
    types = {"ELECTRIC"},
    baseStats = {hp = 45, attack = 60, defense = 32, specialAttack = 50, specialDefense = 32, speed = 76},
    catchRate = 190,
    baseExp = 59,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "QUICK_ATTACK"}, {level = 4, move = "TAIL_WHIP"}, {level = 15, move = "THUNDER_WAVE"}, {level = 22, move = "SPARK"}, {level = 25, move = "STOMP"}, {level = 33, move = "AGILITY"}, {level = 40, move = "THRASH"}},
    tmhm = {"THUNDER", "THUNDERBOLT", "THUNDER_WAVE", "LOW_KICK", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "LIGHT_SCREEN", "REST", "RAIN_DANCE", "ENDURE"},
    eggMoves = {"TAKE_DOWN", "SAND_ATTACK", "DOUBLE_KICK", "SCREECH", "RAGE", "ENDURE", "DOUBLE_EDGE"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "ZEBSTRIKA", level = 27}},
    items = {},
    cryBase = "PONYTA",
    palette = {normal = {{135, 90, 143}, {135, 90, 143}}, shiny = {{90, 0, 163}, {90, 0, 163}}},
    dexEntry = {kind = "ELECTRIFIED", heightFt = 2, heightIn = 7, weightLbs = 65.7, text = "Its mane shines<NEXT>when it discharges<NEXT>electricity. They", text2 = "use flashing manes<NEXT>to communicate<NEXT>with one another."},
    entry_key = "pokemon:blitzle:default:art:default",
    source = "official-stats",
  }
}
