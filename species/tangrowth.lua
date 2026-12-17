-- Source: polished-crystal data/pokemon/base_stats/tangrowth.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: koolboyman (front), bloodless (back)
-- Proposed icon ICON_ODDISH, cryBase TANGELA.
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: Tangela levels up knowing Ancient Power (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: sword-shield (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: BLOCK, KNOCK_OFF, TICKLE, POWER_WHIP, INGRAIN, GRASSY_TERRAIN
return {
  {
    id = "TANGROWTH",
    slug = "tangrowth",
    name = "TANGROWTH",
    dex = 465,
    types = {"GRASS"},
    baseStats = {hp = 100, attack = 100, defense = 125, specialAttack = 110, specialDefense = 50, speed = 50},
    catchRate = 30,
    baseExp = 187,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_PLANT", "EGG_PLANT"},
    eggGroupsRaw = 119,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "ABSORB"}, {level = 1, move = "BIND"}, {level = 1, move = "STUN_SPORE"}, {level = 1, move = "GROWTH"}, {level = 12, move = "MEGA_DRAIN"}, {level = 16, move = "VINE_WHIP"}, {level = 20, move = "POISONPOWDER"}, {level = 24, move = "ANCIENTPOWER"}, {level = 32, move = "GIGA_DRAIN"}, {level = 36, move = "SLEEP_POWDER"}, {level = 40, move = "SLAM"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "HYPER_BEAM", "PROTECT", "GIGA_DRAIN", "SOLARBEAM", "EARTHQUAKE", "RETURN", "ROCK_SMASH", "DOUBLE_TEAM", "REFLECT", "SLUDGE_BOMB", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "ROCK_SLIDE", "FLASH", "SWORDS_DANCE", "CUT", "STRENGTH", "BODY_SLAM", "DOUBLE_EDGE", "ENDURE", "HEADBUTT", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {},
    evolutions = {},
    evolvesFrom = {{species = "TANGELA", method = "EVOLVE_ES", conditions = {knowsMove = "ANCIENTPOWER"}}},
    items = {},
    cryBase = "TANGELA",
    palette = {normal = {{184, 70, 112}, {61, 93, 177}}, shiny = {{254, 140, 136}, {107, 219, 92}}},
    dexEntry = {kind = "VINE", heightFt = 6, heightIn = 7, weightLbs = 283.5, text = "It ensnares prey<NEXT>by extending arms<NEXT>made of vines.", text2 = "Losing arms to<NEXT>predators do not<NEXT>trouble it."},
    entry_key = "pokemon:tangrowth:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/tangrowth.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
