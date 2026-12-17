-- Source: official-stats | Gen 5 | PBS/pokemon.txt [612] and PBS/tm.txt | Dex: white
-- Art: Bummer (front), Bummer (back)
-- Proposed ICON_MONSTER / LARVITAR
-- Dropped tmhm: XSCISSOR, BRUTALSWING, SNARL, PAYBACK, FLING, TAUNT, DRACOMETEOR, DRAGONPULSE, DRAGONCLAW, DRAGONTAIL, DUALCHOP, SHOCKWAVE, FOCUSBLAST, SUPERPOWER, BRICKBREAK, AERIALACE, SHADOWCLAW, GRASSKNOT, STOMPINGTANTRUM, BULLDOZE, GIGAIMPACT, FACADE, ROUND, ENDEAVOR, CONFIDE, LASERFOCUS, POISONJAB, ROCKTOMB, AQUATAIL, ASSURANCE, BREAKINGSWIPE, SCALESHOT, PSYCHOCUT, DRAGONDANCE, CLOSECOMBAT
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASSURANCE, TAUNT, DRAGON_CLAW, DRAGON_DANCE, BREAKING_SWIPE, DRAGON_PULSE, GIGA_IMPACT
return {
  {
    id = "HAXORUS",
    slug = "haxorus",
    name = "HAXORUS",
    dex = 612,
    types = {"DRAGON"},
    baseStats = {hp = 76, attack = 147, defense = 90, specialAttack = 60, specialDefense = 70, speed = 97},
    catchRate = 45,
    baseExp = 243,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_MONSTER", "EGG_DRAGON"},
    eggGroupsRaw = 30,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "SCRATCH"}, {level = 1, move = "LEER"}, {level = 1, move = "BITE"}, {level = 1, move = "FALSE_SWIPE"}, {level = 15, move = "SLASH"}, {level = 21, move = "SCARY_FACE"}, {level = 24, move = "CRUNCH"}, {level = 33, move = "FOCUS_ENERGY"}, {level = 41, move = "SWORDS_DANCE"}, {level = 46, move = "OUTRAGE"}, {level = 53, move = "GUILLOTINE"}},
    tmhm = {"OUTRAGE", "ROCK_SMASH", "LOW_KICK", "SUNNY_DAY", "EARTHQUAKE", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FALSE_SWIPE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "TOXIC", "REST", "ROCK_SLIDE", "IRON_TAIL", "SURF", "RAIN_DANCE", "ENDURE", "FOCUS_ENERGY", "SWIFT", "SCARY_FACE", "REVERSAL", "CRUNCH", "DIG"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "LARVITAR",
    palette = {normal = {{162, 174, 0}, {49, 90, 52}}, shiny = {{137, 133, 160}, {86, 114, 68}}},
    dexEntry = {kind = "AXE JAW", heightFt = 5, heightIn = 11, weightLbs = 232.6, text = "Their sturdy tusks<NEXT>will stay sharp e-<NEXT>ven if used to cut", text2 = "steel beams. These<NEXT>Pokémon are cover-<NEXT>ed in hard armor."},
    entry_key = "pokemon:haxorus:default:art:default",
    source = "official-stats",
  }
}
