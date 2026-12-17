-- Source: official-stats
-- Dex: kit PBS/pokemon.txt Pokedex line, verbatim. National number only. Shared icon proposal: ICON_BLOB.
-- Art: Pokemon Essentials GSC kit group credit (front and back, Graphics/Battlers/344.png and 344b.png)
-- Built by Claude 2026-12-12 (Orchestrator relay of the developer; row 2490). cryBase is a proposal.
-- Dropped level: 9/ROCKTOMB, 12/POWERTRICK, 21/IMPRISON, 24/COSMICPOWER, 27/EXTRASENSORY, 30/EARTHPOWER, 38/GUARDSPLIT, 38/POWERSPLIT
-- Dropped tmhm: SIGNALBEAM, CHARGEBEAM, DAZZLINGGLEAM, GRASSKNOT, EARTHPOWER, DRILLRUN, BULLDOZE, GIGAIMPACT, FACADE, ROUND, CONFIDE, RECYCLE, PSYSHOCK, ZENHEADBUTT, ALLYSWITCH, CALMMIND, GRAVITY, MAGICCOAT, SKILLSWAP, TELEKINESIS, TRICK, TRICKROOM, WONDERROOM, STONEEDGE, ROCKTOMB, SMACKDOWN, ROCKPOLISH, STEALTHROCK, GYROBALL, IRONDEFENSE, BODYPRESS, SCORCHINGSANDS, NASTYPLOT, EXPANDINGFORCE, STOREDPOWER, GUARDSWAP, POWERSWAP, PSYCHICTERRAIN, IMPRISON, SANDTOMB, EERIEIMPULSE, HEX, COSMICPOWER
return {
  {
    id = "CLAYDOL",
    slug = "claydol",
    name = "CLAYDOL",
    dex = 344,
    types = {"GROUND", "PSYCHIC_TYPE"},
    baseStats = {hp = 60, attack = 70, defense = 105, specialAttack = 70, specialDefense = 120, speed = 75},
    catchRate = 90,
    baseExp = 175,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "HYPER_BEAM"}, {level = 1, move = "TELEPORT"}, {level = 1, move = "HARDEN"}, {level = 1, move = "MUD_SLAP"}, {level = 1, move = "RAPID_SPIN"}, {level = 1, move = "CONFUSION"}, {level = 15, move = "PSYBEAM"}, {level = 18, move = "ANCIENTPOWER"}, {level = 33, move = "SELFDESTRUCT"}, {level = 43, move = "SANDSTORM"}, {level = 48, move = "EXPLOSION"}},
    tmhm = {"ROCK_SMASH", "SUNNY_DAY", "SHADOW_BALL", "SOLARBEAM", "EARTHQUAKE", "ICE_BEAM", "EXPLOSION", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "PSYCHIC_M", "LIGHT_SCREEN", "REFLECT", "REST", "ROCK_SLIDE", "SANDSTORM", "RAIN_DANCE", "ENDURE", "SELFDESTRUCT", "DIG", "FUTURE_SIGHT"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "SLOWKING",
    palette = {normal = {{255, 82, 90}, {80, 115, 68}}, shiny = {{240, 216, 72}, {120, 72, 72}}},
    dexEntry = {kind = "CLAY DOLL", heightFt = 4, heightIn = 11, weightLbs = 238.1, text = "It is said that it<NEXT>originates from<NEXT>clay dolls made by", text2 = "an ancient<NEXT>civilization."},
    entry_key = "pokemon:claydol:default:art:default",
    source = "official-stats",
  }
}
