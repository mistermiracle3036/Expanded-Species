-- Source: official-stats | Gen 5 | PBS/pokemon.txt [634] and PBS/tm.txt | Dex: black-2
-- Art: Bummer (front), Bummer (back)
-- Proposed ICON_GYARADOS / DRATINI
-- Dropped tmhm: DARKPULSE, TAUNT, TORMENT, DRACOMETEOR, DRAGONPULSE, DRAGONTAIL, SHOCKWAVE, SUPERPOWER, EARTHPOWER, HYPERVOICE, UPROAR, FACADE, ROUND, CONFIDE, HELPINGHAND, WORKUP, ZENHEADBUTT, AQUATAIL, ASSURANCE, FIREFANG, THUNDERFANG, ICEFANG, NASTYPLOT
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: DOUBLE_HIT, ASSURANCE, WORK_UP, DRAGON_PULSE, HYPER_VOICE, DRAGON_RUSH, NASTY_PLOT
return {
  {
    id = "ZWEILOUS",
    slug = "zweilous",
    name = "ZWEILOUS",
    dex = 634,
    types = {"DARK", "DRAGON"},
    baseStats = {hp = 72, attack = 85, defense = 70, specialAttack = 65, specialDefense = 70, speed = 58},
    catchRate = 45,
    baseExp = 147,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_DRAGON", "EGG_DRAGON"},
    eggGroupsRaw = 238,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "BITE"}, {level = 1, move = "FOCUS_ENERGY"}, {level = 1, move = "DRAGONBREATH"}, {level = 12, move = "ROAR"}, {level = 20, move = "HEADBUTT"}, {level = 28, move = "SLAM"}, {level = 32, move = "CRUNCH"}, {level = 36, move = "SCARY_FACE"}, {level = 44, move = "BODY_SLAM"}, {level = 66, move = "OUTRAGE"}},
    tmhm = {"THIEF", "OUTRAGE", "THUNDER_WAVE", "ROCK_SMASH", "SUNNY_DAY", "SPITE", "STRENGTH", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "ROAR", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "REST", "RAIN_DANCE", "ENDURE", "BODY_SLAM", "SCREECH", "FOCUS_ENERGY", "SCARY_FACE", "CRUNCH", "BEAT_UP"},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", into = "HYDREIGON", level = 64}},
    items = {},
    cryBase = "DRATINI",
    palette = {normal = {{105, 182, 255}, {201, 54, 117}}, shiny = {{137, 184, 0}, {159, 95, 163}}},
    dexEntry = {kind = "HOSTILE", heightFt = 4, heightIn = 7, weightLbs = 110.2, text = "The two heads do<NEXT>not get along.<NEXT>Whichever head", text2 = "eats more than the<NEXT>other gets to be<NEXT>the leader."},
    entry_key = "pokemon:zweilous:default:art:default",
    source = "official-stats",
  }
}
