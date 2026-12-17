-- Source: polished-crystal data/pokemon/base_stats/lickilicky.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (front), Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (back)
-- Proposed icon ICON_MONSTER, cryBase LICKITUNG.
-- Two near-black pixels mapped to black
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: Lickitung levels up knowing Rollout (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: sword-shield (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: KNOCK_OFF, POWER_WHIP
return {
  {
    id = "LICKILICKY",
    slug = "lickilicky",
    name = "LICKILICKY",
    dex = 463,
    types = {"NORMAL"},
    baseStats = {hp = 110, attack = 85, defense = 95, specialAttack = 80, specialDefense = 95, speed = 50},
    catchRate = 30,
    baseExp = 180,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_MONSTER", "EGG_MONSTER"},
    eggGroupsRaw = 17,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "LICK"}, {level = 1, move = "DEFENSE_CURL"}, {level = 1, move = "ROLLOUT"}, {level = 1, move = "SUPERSONIC"}, {level = 18, move = "WRAP"}, {level = 24, move = "DISABLE"}, {level = 30, move = "STOMP"}, {level = 42, move = "SCREECH"}, {level = 48, move = "SLAM"}, {level = 60, move = "BELLY_DRUM"}},
    tmhm = {"DYNAMICPUNCH", "CURSE", "TOXIC", "HIDDEN_POWER", "SUNNY_DAY", "ICE_BEAM", "BLIZZARD", "HYPER_BEAM", "PROTECT", "RAIN_DANCE", "SOLARBEAM", "IRON_TAIL", "THUNDERBOLT", "THUNDER", "EARTHQUAKE", "RETURN", "DIG", "SHADOW_BALL", "ROCK_SMASH", "DOUBLE_TEAM", "FLAMETHROWER", "SANDSTORM", "FIRE_BLAST", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "THIEF", "ROCK_SLIDE", "EXPLOSION", "SWORDS_DANCE", "CUT", "SURF", "STRENGTH", "WHIRLPOOL", "BODY_SLAM", "COUNTER", "DEFENSE_CURL", "DOUBLE_EDGE", "DREAM_EATER", "ENDURE", "FIRE_PUNCH", "HEADBUTT", "ICE_PUNCH", "ICY_WIND", "ROLLOUT", "SEISMIC_TOSS", "SLEEP_TALK", "SWAGGER", "THUNDERPUNCH"},
    eggMoves = {},
    evolutions = {},
    evolvesFrom = {{species = "LICKITUNG", method = "EVOLVE_ES", conditions = {knowsMove = "ROLLOUT"}}},
    items = {},
    cryBase = "LICKITUNG",
    palette = {normal = {{248, 80, 144}, {208, 48, 40}}, shiny = {{198, 187, 71}, {255, 63, 124}}},
    dexEntry = {kind = "LICKING", heightFt = 5, heightIn = 7, weightLbs = 308.6, text = "The long tongue is<NEXT>always soggy with<NEXT>slobber. The", text2 = "saliva contains a<NEXT>solvent that<NEXT>causes numbness."},
    entry_key = "pokemon:lickilicky:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/lickilicky.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
