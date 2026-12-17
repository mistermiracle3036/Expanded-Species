-- Source: official-stats | Gen 5 | PBS/pokemon.txt [611] and PBS/tm.txt | Dex: white
-- Art: Bummer (front), Bummer (back)
-- Proposed ICON_MONSTER / LARVITAR
-- shiny index order by pixel correspondence
-- Dropped tmhm: XSCISSOR, PAYBACK, FLING, TAUNT, DRACOMETEOR, DRAGONPULSE, DRAGONCLAW, DRAGONTAIL, DUALCHOP, SHOCKWAVE, SUPERPOWER, AERIALACE, SHADOWCLAW, STOMPINGTANTRUM, GIGAIMPACT, FACADE, ROUND, ENDEAVOR, CONFIDE, POISONJAB, ROCKTOMB, AQUATAIL, ASSURANCE, BREAKINGSWIPE, SCALESHOT, DRAGONDANCE
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASSURANCE, TAUNT, DRAGON_CLAW, DRAGON_DANCE, BREAKING_SWIPE, DRAGON_PULSE, GIGA_IMPACT
return {
  {
    id = "FRAXURE",
    slug = "fraxure",
    name = "FRAXURE",
    dex = 611,
    types = {"DRAGON"},
    baseStats = {hp = 66, attack = 117, defense = 70, specialAttack = 40, specialDefense = 50, speed = 67},
    catchRate = 60,
    baseExp = 144,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_MONSTER", "EGG_DRAGON"},
    eggGroupsRaw = 30,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "SCRATCH"}, {level = 1, move = "LEER"}, {level = 1, move = "BITE"}, {level = 1, move = "FALSE_SWIPE"}, {level = 15, move = "SLASH"}, {level = 21, move = "SCARY_FACE"}, {level = 24, move = "CRUNCH"}, {level = 33, move = "FOCUS_ENERGY"}, {level = 41, move = "SWORDS_DANCE"}, {level = 46, move = "OUTRAGE"}, {level = 51, move = "GUILLOTINE"}},
    tmhm = {"OUTRAGE", "ROCK_SMASH", "LOW_KICK", "SUNNY_DAY", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FALSE_SWIPE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "TOXIC", "REST", "IRON_TAIL", "RAIN_DANCE", "ENDURE", "FOCUS_ENERGY", "SWIFT", "SCARY_FACE", "REVERSAL", "CRUNCH", "DIG"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "HAXORUS", level = 48}},
    items = {},
    cryBase = "LARVITAR",
    palette = {normal = {{163, 153, 138}, {0, 176, 50}}, shiny = {{49, 70, 79}, {110, 138, 92}}},
    dexEntry = {kind = "AXE JAW", heightFt = 3, heightIn = 3, weightLbs = 79.4, text = "Their tusks can<NEXT>shatter rocks.<NEXT>Territory battles", text2 = "between Fraxure<NEXT>can be intensely<NEXT>violent."},
    entry_key = "pokemon:fraxure:default:art:default",
    source = "official-stats",
  }
}
