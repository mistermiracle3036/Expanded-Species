-- Source: official-stats | Gen 5 | PBS/pokemon.txt [622] and PBS/tm.txt | Dex: black-2
-- Art: Bummer (front), Bummer (back)
-- Proposed ICON_BIGMON / GOLEM
-- omit uncommon LIGHTCLAY (no third slot)
-- Dropped level: ASTONISH, SHADOWPUNCH, STOMPINGTANTRUM, IRONDEFENSE, HEAVYSLAM, PHANTOMFORCE, HAMMERARM
-- Dropped tmhm: SIGNALBEAM, FLING, SHOCKWAVE, FOCUSPUNCH, FOCUSBLAST, SUPERPOWER, BRICKBREAK, DRAINPUNCH, LOWSWEEP, POWERUPPUNCH, GRASSKNOT, EARTHPOWER, STOMPINGTANTRUM, BULLDOZE, FACADE, ROUND, BLOCK, CONFIDE, HELPINGHAND, ALLYSWITCH, GRAVITY, MAGICCOAT, TELEKINESIS, ROCKTOMB, ROCKPOLISH, STEALTHROCK, GYROBALL, IRONDEFENSE, HEAVYSLAM, SCORCHINGSANDS, IMPRISON, POLTERGEIST, PHANTOMFORCE
return {
  {
    id = "GOLETT",
    slug = "golett",
    name = "GOLETT",
    dex = 622,
    types = {"GROUND", "GHOST"},
    baseStats = {hp = 59, attack = 74, defense = 50, specialAttack = 35, specialDefense = 50, speed = 35},
    catchRate = 190,
    baseExp = 61,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 25,
    levelMoves = {{level = 1, move = "MUD_SLAP"}, {level = 4, move = "DEFENSE_CURL"}, {level = 8, move = "POUND"}, {level = 16, move = "CURSE"}, {level = 20, move = "NIGHT_SHADE"}, {level = 32, move = "MEGA_PUNCH"}, {level = 36, move = "SHADOW_BALL"}, {level = 52, move = "EARTHQUAKE"}, {level = 56, move = "DYNAMICPUNCH"}},
    tmhm = {"THIEF", "THUNDERPUNCH", "ROCK_SMASH", "LOW_KICK", "FIRE_PUNCH", "SHADOW_BALL", "EARTHQUAKE", "ICE_BEAM", "ICE_PUNCH", "ICY_WIND", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "PSYCHIC_M", "REST", "ROCK_SLIDE", "RAIN_DANCE", "ENDURE", "MEGA_KICK", "SELFDESTRUCT", "MEGA_PUNCH", "DIG"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "GOLURK", level = 43}},
    items = {},
    cryBase = "GOLEM",
    palette = {normal = {{140, 167, 255}, {188, 131, 33}}, shiny = {{0, 255, 190}, {152, 165, 0}}},
    dexEntry = {kind = "AUTOMATON", heightFt = 3, heightIn = 3, weightLbs = 202.8, text = "Ancient science<NEXT>fashioned this<NEXT>Pokémon from clay.", text2 = "It's been active<NEXT>for thousands of<NEXT>years."},
    entry_key = "pokemon:golett:default:art:default",
    source = "official-stats",
  }
}
