-- Source: official-stats | Gen 5 | PBS/pokemon.txt [635] and PBS/tm.txt | Dex: scarlet
-- Art: Bronzeswagger (front), Bummer (back)
-- Proposed ICON_GYARADOS / DRATINI
-- shiny index order by pixel correspondence
-- baseExp 270 -> 255, byte limit
-- Dropped tmhm: SIGNALBEAM, UTURN, DARKPULSE, THROATCHOP, BRUTALSWING, SNARL, PAYBACK, TAUNT, TORMENT, DRACOMETEOR, DRAGONPULSE, DRAGONTAIL, SHOCKWAVE, CHARGEBEAM, FOCUSBLAST, SUPERPOWER, HEATWAVE, ACROBATICS, DEFOG, ROOST, TAILWIND, EARTHPOWER, BULLDOZE, GIGAIMPACT, HYPERVOICE, UPROAR, FACADE, ROUND, ECHOEDVOICE, CONFIDE, HELPINGHAND, WORKUP, ZENHEADBUTT, STONEEDGE, ROCKTOMB, FLASHCANNON, AQUATAIL, ASSURANCE, FIREFANG, BREAKINGSWIPE, SCALESHOT, THUNDERFANG, ICEFANG, NASTYPLOT, DUALWINGBEAT, DRAGONDANCE
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: DOUBLE_HIT, ASSURANCE, WORK_UP, DRAGON_PULSE, HYPER_VOICE, DRAGON_RUSH, NASTY_PLOT
return {
  {
    id = "HYDREIGON",
    slug = "hydreigon",
    name = "HYDREIGON",
    dex = 635,
    types = {"DARK", "DRAGON"},
    baseStats = {hp = 92, attack = 105, defense = 90, specialAttack = 125, specialDefense = 90, speed = 98},
    catchRate = 45,
    baseExp = 255,
    baseExpFull = 270,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_DRAGON", "EGG_DRAGON"},
    eggGroupsRaw = 238,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "BITE"}, {level = 1, move = "DRAGONBREATH"}, {level = 1, move = "FOCUS_ENERGY"}, {level = 1, move = "TRI_ATTACK"}, {level = 12, move = "ROAR"}, {level = 20, move = "HEADBUTT"}, {level = 28, move = "SLAM"}, {level = 32, move = "CRUNCH"}, {level = 36, move = "SCARY_FACE"}, {level = 44, move = "BODY_SLAM"}, {level = 68, move = "OUTRAGE"}, {level = 76, move = "HYPER_BEAM"}},
    tmhm = {"THIEF", "OUTRAGE", "THUNDER_WAVE", "ROCK_SMASH", "FIRE_BLAST", "FLAMETHROWER", "SUNNY_DAY", "FLY", "SPITE", "EARTHQUAKE", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REFLECT", "REST", "ROCK_SLIDE", "IRON_TAIL", "STEEL_WING", "SURF", "RAIN_DANCE", "ENDURE", "BODY_SLAM", "SCREECH", "FOCUS_ENERGY", "SCARY_FACE", "FIRE_SPIN", "HYDRO_PUMP", "CRUNCH", "BEAT_UP", "TRI_ATTACK"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "DRATINI",
    palette = {normal = {{133, 133, 218}, {191, 54, 54}}, shiny = {{0, 128, 0}, {159, 95, 163}}},
    dexEntry = {kind = "BRUTAL", heightFt = 5, heightIn = 11, weightLbs = 352.7, text = "Only the central<NEXT>head has a<NEXT>brain. It is very", text2 = "intelligent, but<NEXT>it thinks only of<NEXT>destruction."},
    entry_key = "pokemon:hydreigon:default:art:default",
    source = "official-stats",
  }
}
