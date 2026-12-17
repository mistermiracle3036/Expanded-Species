-- Source: polished-crystal data/pokemon/base_stats/mantyke.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f
-- Dex source: Polished Crystal. National dex reference only.
-- Art: Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (front), Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (back)
-- Proposed icon ICON_FISH, cryBase MANTINE.
-- Official level-up with Remoraid in party. Proposed friendship, party condition unsupported
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
-- Evolution: levels up with a Remoraid in the party (developer 2026-12-12 (no evolution stand-ins)).
-- Level moves: sword-shield (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: WATER_PULSE, WIDE_GUARD, AIR_SLASH, AQUA_RING, BOUNCE
return {
  {
    id = "MANTYKE",
    slug = "mantyke",
    name = "MANTYKE",
    dex = 458,
    types = {"WATER", "FLYING"},
    baseStats = {hp = 45, attack = 20, defense = 50, specialAttack = 60, specialDefense = 120, speed = 50},
    catchRate = 25,
    baseExp = 69,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_NONE", "EGG_NONE"},
    eggGroupsRaw = 255,
    eggSteps = 25,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "WATER_GUN"}, {level = 4, move = "SUPERSONIC"}, {level = 8, move = "WING_ATTACK"}, {level = 20, move = "AGILITY"}, {level = 24, move = "BUBBLEBEAM"}, {level = 28, move = "HEADBUTT"}, {level = 44, move = "TAKE_DOWN"}, {level = 48, move = "HYDRO_PUMP"}},
    tmhm = {"TOXIC", "HIDDEN_POWER", "ICE_BEAM", "BLIZZARD", "PROTECT", "RAIN_DANCE", "EARTHQUAKE", "RETURN", "DOUBLE_TEAM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "ROCK_SLIDE", "FLY", "SURF", "WHIRLPOOL", "WATERFALL", "AGILITY", "DOUBLE_EDGE", "ENDURE", "HEADBUTT", "ICY_WIND", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {"HAZE", "MIRROR_COAT", "SPLASH", "HYDRO_PUMP"},
    evolutions = {{method = "EVOLVE_ES", into = "MANTINE"}},
    evolutionConditions = {MANTINE = {partySpecies = "REMORAID"}},
    items = {},
    cryBase = "MANTINE",
    palette = {normal = {{148, 198, 255}, {74, 66, 198}}, shiny = {{120, 216, 232}, {40, 128, 136}}},
    dexEntry = {kind = "KITE", heightFt = 3, heightIn = 3, weightLbs = 143.3, text = "People organize<NEXT>tours to see this<NEXT>Pokémon frolic and", text2 = "skim the tops of<NEXT>the waves with<NEXT>Remoraid."},
    entry_key = "pokemon:mantyke:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/mantyke.asm@79db6f5c5e048bf191ac586a5e2197ce33e7001f",
  }
}
