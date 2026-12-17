-- Source: official-stats
-- Dex: kit PBS/pokemon.txt Pokedex line, verbatim. National number only. Shared icon proposal: ICON_BLOB.
-- Art: Pokemon Essentials GSC kit group credit (front and back, Graphics/Battlers/343.png and 343b.png)
-- Built by Claude 2026-12-12 (Orchestrator relay of the developer; row 2490). cryBase is a proposal.
-- Dropped level: 9/ROCKTOMB, 12/POWERTRICK, 21/IMPRISON, 24/COSMICPOWER, 27/EXTRASENSORY, 30/EARTHPOWER, 36/GUARDSPLIT, 36/POWERSPLIT
-- Dropped tmhm: SIGNALBEAM, CHARGEBEAM, DAZZLINGGLEAM, GRASSKNOT, EARTHPOWER, DRILLRUN, BULLDOZE, FACADE, ROUND, CONFIDE, RECYCLE, PSYSHOCK, ZENHEADBUTT, ALLYSWITCH, CALMMIND, GRAVITY, MAGICCOAT, SKILLSWAP, TELEKINESIS, TRICK, TRICKROOM, WONDERROOM, ROCKTOMB, SMACKDOWN, ROCKPOLISH, STEALTHROCK, GYROBALL, SCORCHINGSANDS, EXPANDINGFORCE, GUARDSWAP, POWERSWAP, PSYCHICTERRAIN, IMPRISON, SANDTOMB, EERIEIMPULSE, HEX, COSMICPOWER
return {
  {
    id = "BALTOY",
    slug = "baltoy",
    name = "BALTOY",
    dex = 343,
    types = {"GROUND", "PSYCHIC_TYPE"},
    baseStats = {hp = 40, attack = 40, defense = 55, specialAttack = 40, specialDefense = 70, speed = 55},
    catchRate = 255,
    baseExp = 60,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "HARDEN"}, {level = 1, move = "MUD_SLAP"}, {level = 3, move = "RAPID_SPIN"}, {level = 6, move = "CONFUSION"}, {level = 15, move = "PSYBEAM"}, {level = 18, move = "ANCIENTPOWER"}, {level = 33, move = "SELFDESTRUCT"}, {level = 39, move = "SANDSTORM"}, {level = 42, move = "EXPLOSION"}},
    tmhm = {"SUNNY_DAY", "SHADOW_BALL", "SOLARBEAM", "EARTHQUAKE", "ICE_BEAM", "EXPLOSION", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "PSYCHIC_M", "LIGHT_SCREEN", "REFLECT", "REST", "ROCK_SLIDE", "SANDSTORM", "RAIN_DANCE", "ENDURE", "SELFDESTRUCT", "DIG"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", level = 36, into = "CLAYDOL"}},
    items = {},
    cryBase = "UNOWN",
    palette = {normal = {{205, 156, 82}, {230, 41, 49}}, shiny = {{216, 168, 56}, {32, 168, 32}}},
    dexEntry = {kind = "CLAY DOLL", heightFt = 1, heightIn = 8, weightLbs = 47.4, text = "It moves by<NEXT>spinning on its<NEXT>foot. It is a rare", text2 = "POKéMON that was<NEXT>discovered in<NEXT>ancient ruins."},
    entry_key = "pokemon:baltoy:default:art:default",
    source = "official-stats",
  }
}
