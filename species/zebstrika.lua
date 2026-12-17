-- Source: official-stats | Gen 5 | PBS/pokemon.txt [523] and PBS/tm.txt | Dex: black-2
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_EQUINE / PONYTA
-- single source mid repeated in unused palette slot
-- front uses three greys, owner review
-- back uses three greys, owner review
-- Dropped tmhm: SIGNALBEAM, SNATCH, WILDCHARGE, VOLTSWITCH, SHOCKWAVE, CHARGEBEAM, MAGNETRISE, OVERHEAT, FLAMECHARGE, BOUNCE, GIGAIMPACT, FACADE, ROUND, CONFIDE, LASERFOCUS, ALLYSWITCH
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: CHARGE, SHOCK_WAVE, FLAME_CHARGE, DISCHARGE, WILD_CHARGE
return {
  {
    id = "ZEBSTRIKA",
    slug = "zebstrika",
    name = "ZEBSTRIKA",
    dex = 523,
    types = {"ELECTRIC"},
    baseStats = {hp = 75, attack = 100, defense = 63, specialAttack = 80, specialDefense = 63, speed = 116},
    catchRate = 75,
    baseExp = 174,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "TAIL_WHIP"}, {level = 1, move = "THUNDER_WAVE"}, {level = 1, move = "QUICK_ATTACK"}, {level = 25, move = "SPARK"}, {level = 31, move = "STOMP"}, {level = 42, move = "AGILITY"}, {level = 53, move = "THRASH"}},
    tmhm = {"THUNDER", "THUNDERBOLT", "THUNDER_WAVE", "ROCK_SMASH", "LOW_KICK", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "LIGHT_SCREEN", "REST", "RAIN_DANCE", "ENDURE"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "PONYTA",
    palette = {normal = {{135, 90, 143}, {135, 90, 143}}, shiny = {{90, 0, 163}, {90, 0, 163}}},
    dexEntry = {kind = "THUNDERBOLT", heightFt = 5, heightIn = 3, weightLbs = 175.3, text = "When this ill-<NEXT>tempered Pokémon<NEXT>runs wild, it", text2 = "shoots lightning<NEXT>from its mane in<NEXT>all directions."},
    entry_key = "pokemon:zebstrika:default:art:default",
    source = "official-stats",
  }
}
