-- Source: official-stats | Gen 5 | PBS/pokemon.txt [587] and PBS/tm.txt | Dex: white
-- Art: COMBOY (front), COMBOY (back)
-- Proposed ICON_PIKACHU / PIKACHU
-- Dropped level: NUZZLE, CHARGE, ACROBATICS, VOLTSWITCH, DISCHARGE
-- Dropped tmhm: SIGNALBEAM, UTURN, KNOCKOFF, FLING, TAUNT, WILDCHARGE, VOLTSWITCH, SHOCKWAVE, ELECTROWEB, CHARGEBEAM, AERIALACE, ACROBATICS, DEFOG, ROOST, TAILWIND, ENERGYBALL, LASTRESORT, FACADE, COVET, ROUND, CONFIDE, HELPINGHAND, ELECTROBALL, AIRSLASH, DUALWINGBEAT, RISINGVOLTAGE, EERIEIMPULSE, SPEEDSWAP
-- Dropped egg: ROOST, ASTONISH, AIRSLASH, SHOCKWAVE, COVET, TICKLE, IONDELUGE, SPEEDSWAP
return {
  {
    id = "EMOLGA",
    slug = "emolga",
    name = "EMOLGA",
    dex = 587,
    types = {"ELECTRIC", "FLYING"},
    baseStats = {hp = 55, attack = 75, defense = 60, specialAttack = 75, specialDefense = 60, speed = 103},
    catchRate = 200,
    baseExp = 150,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "TAIL_WHIP"}, {level = 5, move = "DOUBLE_TEAM"}, {level = 10, move = "QUICK_ATTACK"}, {level = 15, move = "THUNDERSHOCK"}, {level = 30, move = "SPARK"}, {level = 35, move = "ENCORE"}, {level = 45, move = "LIGHT_SCREEN"}, {level = 55, move = "AGILITY"}},
    tmhm = {"THUNDER", "THUNDERBOLT", "THUNDER_WAVE", "SOLARBEAM", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "LIGHT_SCREEN", "REST", "IRON_TAIL", "RAIN_DANCE", "ENDURE", "SWIFT", "AGILITY", "BATON_PASS", "CHARM", "ENCORE"},
    eggMoves = {"IRON_TAIL", "CHARM", "BATON_PASS"},
    evolutions = {},
    items = {},
    cryBase = "PIKACHU",
    palette = {normal = {{224, 184, 104}, {72, 64, 192}}, shiny = {{255, 230, 131}, {115, 82, 65}}},
    dexEntry = {kind = "SKY SQUIRREL", heightFt = 1, heightIn = 4, weightLbs = 11.0, text = "They live on tree-<NEXT>tops and glide us-<NEXT>ing the inside of", text2 = "a cape-like membr-<NEXT>ane while dischar-<NEXT>ging electricity."},
    entry_key = "pokemon:emolga:default:art:default",
    source = "official-stats",
  }
}
