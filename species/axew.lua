-- Source: official-stats | Gen 5 | PBS/pokemon.txt [610] and PBS/tm.txt | Dex: black
-- Art: Bummer (front), Bummer (back)
-- Proposed ICON_MONSTER / LARVITAR
-- Dropped tmhm: XSCISSOR, PAYBACK, FLING, TAUNT, DRACOMETEOR, DRAGONPULSE, DRAGONCLAW, DUALCHOP, SHOCKWAVE, SUPERPOWER, AERIALACE, GIGAIMPACT, FACADE, ROUND, ENDEAVOR, CONFIDE, POISONJAB, ROCKTOMB, AQUATAIL, ASSURANCE, BREAKINGSWIPE, SCALESHOT, DRAGONDANCE
-- Dropped egg: NIGHTSLASH, ENDEAVOR, DRAGONPULSE, FIRSTIMPRESSION
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASSURANCE, TAUNT, DRAGON_CLAW, DRAGON_DANCE, BREAKING_SWIPE, DRAGON_PULSE, GIGA_IMPACT
return {
  {
    id = "AXEW",
    slug = "axew",
    name = "AXEW",
    dex = 610,
    types = {"DRAGON"},
    baseStats = {hp = 46, attack = 87, defense = 60, specialAttack = 30, specialDefense = 40, speed = 57},
    catchRate = 75,
    baseExp = 64,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_MONSTER", "EGG_DRAGON"},
    eggGroupsRaw = 30,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "SCRATCH"}, {level = 1, move = "LEER"}, {level = 3, move = "BITE"}, {level = 6, move = "FALSE_SWIPE"}, {level = 15, move = "SLASH"}, {level = 21, move = "SCARY_FACE"}, {level = 24, move = "CRUNCH"}, {level = 33, move = "FOCUS_ENERGY"}, {level = 39, move = "SWORDS_DANCE"}, {level = 42, move = "OUTRAGE"}, {level = 45, move = "GUILLOTINE"}},
    tmhm = {"OUTRAGE", "ROCK_SMASH", "SUNNY_DAY", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FALSE_SWIPE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "TOXIC", "REST", "IRON_TAIL", "RAIN_DANCE", "ENDURE", "FOCUS_ENERGY", "SWIFT", "SCARY_FACE", "REVERSAL", "CRUNCH", "DIG"},
    eggMoves = {"COUNTER", "FOCUS_ENERGY", "REVERSAL", "ENDURE", "RAZOR_WIND", "IRON_TAIL", "HARDEN"},
    evolutions = {{method = "EVOLVE_LEVEL", into = "FRAXURE", level = 38}},
    items = {},
    cryBase = "LARVITAR",
    palette = {normal = {{183, 149, 86}, {64, 90, 21}}, shiny = {{206, 117, 104}, {175, 59, 35}}},
    dexEntry = {kind = "TUSK", heightFt = 2, heightIn = 0, weightLbs = 39.7, text = "They use their<NEXT>tusks to crush the<NEXT>berries they eat.", text2 = "Repeated regrowth<NEXT>makes their tusks<NEXT>strong and sharp."},
    entry_key = "pokemon:axew:default:art:default",
    source = "official-stats",
  }
}
