-- Source: official-stats | Gen 5 | PBS/pokemon.txt [623] and PBS/tm.txt | Dex: black-2
-- Art: Bummer (front), Bummer (back)
-- Proposed ICON_BIGMON / GOLEM
-- omit uncommon LIGHTCLAY (no third slot)
-- Dropped tmhm: SIGNALBEAM, FLING, SHOCKWAVE, CHARGEBEAM, FOCUSPUNCH, FOCUSBLAST, SUPERPOWER, BRICKBREAK, DRAINPUNCH, LOWSWEEP, POWERUPPUNCH, GRASSKNOT, EARTHPOWER, STOMPINGTANTRUM, BULLDOZE, GIGAIMPACT, FACADE, ROUND, BLOCK, CONFIDE, HELPINGHAND, ZENHEADBUTT, ALLYSWITCH, GRAVITY, MAGICCOAT, TELEKINESIS, TRICK, STONEEDGE, ROCKTOMB, ROCKPOLISH, STEALTHROCK, FLASHCANNON, GYROBALL, IRONDEFENSE, HEAVYSLAM, DARKESTLARIAT, BODYPRESS, HIGHHORSEPOWER, SCORCHINGSANDS, IMPRISON, HEATCRASH, CLOSECOMBAT, POLTERGEIST, PHANTOMFORCE
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: ASTONISH, HIGH_HORSEPOWER, SHADOW_PUNCH, STOMPING_TANTRUM, IRON_DEFENSE, HEAVY_SLAM, PHANTOM_FORCE, HAMMER_ARM
return {
  {
    id = "GOLURK",
    slug = "golurk",
    name = "GOLURK",
    dex = 623,
    types = {"GROUND", "GHOST"},
    baseStats = {hp = 89, attack = 124, defense = 80, specialAttack = 55, specialDefense = 80, speed = 55},
    catchRate = 90,
    baseExp = 169,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 25,
    levelMoves = {{level = 1, move = "POUND"}, {level = 1, move = "DEFENSE_CURL"}, {level = 16, move = "CURSE"}, {level = 20, move = "NIGHT_SHADE"}, {level = 32, move = "MEGA_PUNCH"}, {level = 36, move = "SHADOW_BALL"}, {level = 58, move = "EARTHQUAKE"}, {level = 64, move = "DYNAMICPUNCH"}},
    tmhm = {"THIEF", "THUNDERBOLT", "THUNDERPUNCH", "ROCK_SMASH", "LOW_KICK", "FIRE_PUNCH", "FLY", "SHADOW_BALL", "SOLARBEAM", "EARTHQUAKE", "ICE_BEAM", "ICE_PUNCH", "ICY_WIND", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "PSYCHIC_M", "REST", "ROCK_SLIDE", "RAIN_DANCE", "ENDURE", "MEGA_KICK", "BODY_SLAM", "SELFDESTRUCT", "MEGA_PUNCH", "DIG"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "GOLEM",
    palette = {normal = {{140, 167, 255}, {195, 148, 0}}, shiny = {{157, 169, 135}, {150, 139, 0}}},
    dexEntry = {kind = "AUTOMATON", heightFt = 9, heightIn = 2, weightLbs = 727.5, text = "Golurk were<NEXT>created to<NEXT>protect people and", text2 = "Pokémon. They run<NEXT>on a mysterious<NEXT>energy."},
    entry_key = "pokemon:golurk:default:art:default",
    source = "official-stats",
  }
}
