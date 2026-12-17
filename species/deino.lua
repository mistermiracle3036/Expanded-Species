-- Source: official-stats | Gen 5 | PBS/pokemon.txt [633] and PBS/tm.txt | Dex: black
-- Art: Bummer (front), COMBOY (back)
-- Proposed ICON_GYARADOS / DRATINI
-- Dropped level: ASSURANCE, WORKUP, DRAGONPULSE, HYPERVOICE, DRAGONRUSH, NASTYPLOT
-- Dropped tmhm: DARKPULSE, TAUNT, TORMENT, DRACOMETEOR, DRAGONPULSE, DRAGONTAIL, SHOCKWAVE, SUPERPOWER, EARTHPOWER, HYPERVOICE, UPROAR, FACADE, ROUND, CONFIDE, WORKUP, ZENHEADBUTT, AQUATAIL, ASSURANCE, FIREFANG, THUNDERFANG, ICEFANG, NASTYPLOT
-- Dropped egg: FIREFANG, THUNDERFANG, ICEFANG, DOUBLEHIT, ASTONISH, EARTHPOWER, HEADSMASH, ASSURANCE, DARKPULSE, BELCH
return {
  {
    id = "DEINO",
    slug = "deino",
    name = "DEINO",
    dex = 633,
    types = {"DARK", "DRAGON"},
    baseStats = {hp = 52, attack = 65, defense = 50, specialAttack = 45, specialDefense = 50, speed = 38},
    catchRate = 45,
    baseExp = 60,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_DRAGON", "EGG_DRAGON"},
    eggGroupsRaw = 238,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "FOCUS_ENERGY"}, {level = 4, move = "DRAGONBREATH"}, {level = 8, move = "BITE"}, {level = 12, move = "ROAR"}, {level = 20, move = "HEADBUTT"}, {level = 28, move = "SLAM"}, {level = 32, move = "CRUNCH"}, {level = 36, move = "SCARY_FACE"}, {level = 44, move = "BODY_SLAM"}, {level = 60, move = "OUTRAGE"}},
    tmhm = {"THIEF", "OUTRAGE", "THUNDER_WAVE", "ROCK_SMASH", "SUNNY_DAY", "SPITE", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "RAIN_DANCE", "ENDURE", "BODY_SLAM", "SCREECH", "FOCUS_ENERGY", "SCARY_FACE", "CRUNCH"},
    eggMoves = {"SCREECH"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "ZWEILOUS", level = 50}},
    items = {},
    cryBase = "DRATINI",
    palette = {normal = {{105, 182, 255}, {201, 54, 117}}, shiny = {{137, 184, 0}, {159, 95, 163}}},
    dexEntry = {kind = "IRATE", heightFt = 2, heightIn = 7, weightLbs = 38.1, text = "It tends to bite<NEXT>everything, and<NEXT>it is not a picky", text2 = "eater. Approaching<NEXT>it carelessly is<NEXT>dangerous."},
    entry_key = "pokemon:deino:default:art:default",
    source = "official-stats",
  }
}
