-- Source: polished-crystal data/pokemon/base_stats/mime_jr_.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (front), Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (back)
-- Proposed icon ICON_HUMANSHAPE, cryBase MR__MIME.
-- Pre-Fairy Psychic. Group credit both sides
-- Official level-up knowing Mimic. PC plain form uses level 30. No regional branch
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: levels up knowing Mimic (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: sword-shield (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: COPYCAT, ROLE_PLAY, RECYCLE, SUCKER_PUNCH, DAZZLING_GLEAM, TEETER_DANCE
return {
  {
    id = "MIME_JR",
    slug = "mime-jr",
    name = "MIME JR.",
    dex = 439,
    types = {"PSYCHIC_TYPE", "FAIRY"},
    baseStats = {hp = 20, attack = 25, defense = 45, specialAttack = 70, specialDefense = 90, speed = 60},
    catchRate = 145,
    baseExp = 62,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_NONE", "EGG_NONE"},
    eggGroupsRaw = 255,
    eggSteps = 25,
    levelMoves = {{level = 1, move = "POUND"}, {level = 4, move = "BATON_PASS"}, {level = 8, move = "ENCORE"}, {level = 12, move = "CONFUSION"}, {level = 20, move = "PROTECT"}, {level = 28, move = "PSYBEAM"}, {level = 32, move = "MIMIC"}, {level = 36, move = "LIGHT_SCREEN"}, {level = 36, move = "REFLECT"}, {level = 36, move = "SAFEGUARD"}, {level = 48, move = "PSYCHIC_M"}},
    tmhm = {"TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "SAFEGUARD", "SOLARBEAM", "THUNDERBOLT", "THUNDER", "RETURN", "PSYCHIC_M", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "REFLECT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "FLASH", "THUNDER_WAVE", "BATON_PASS", "CHARM", "DREAM_EATER", "ENDURE", "HEADBUTT", "ICY_WIND", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {"CONFUSE_RAY", "FUTURE_SIGHT", "HYPNOSIS"},
    evolutions = {{method = "EVOLVE_ES", into = "MR__MIME"}},
    evolutionConditions = {MR__MIME = {knowsMove = "MIMIC"}},
    items = {},
    cryBase = "MR__MIME",
    palette = {normal = {{246, 158, 181}, {72, 104, 184}}, shiny = {{248, 176, 184}, {72, 176, 120}}},
    dexEntry = {kind = "MIME", heightFt = 2, heightIn = 0, weightLbs = 28.7, text = "It mimics the<NEXT>expressions and<NEXT>motions of those", text2 = "it sees to under-<NEXT>stand the feelings<NEXT>of others."},
    entry_key = "pokemon:mime-jr:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/mime_jr_.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
