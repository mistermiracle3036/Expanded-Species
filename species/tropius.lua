-- Source: official-stats
-- Dex: diamond. National number only. Shared icon proposal: ICON_BULBASAUR.
-- Art: Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (front), Pokemon Essentials GSC (Xaveriux and the Essentials GSC Team); 3rd, 4th and 5th generation devamped sprites by COMBOY, DarkDoom3000, Koolboyman, Akailsamu, Neslug, NICKtendo DS, Wes, pokekicks, Alpha Six, Jeremy, Lockerz102, josthR69, Koopaul, Parasect047, Ike, ClawdNyasu, Layle, SengirDev, Devicho, Metalflygon08, Nurseblissey, Lichen, Jphyper, MrDustman, Sadfish, PoisonousGas, SageDeoxys, Taynathon. (back)
-- Dropped tmhm: BRUTALSWING, DRAGONPULSE, AERIALACE, DEFOG, ROOST, TAILWIND, ENERGYBALL, SEEDBOMB, GRASSKNOT, WORRYSEED, STOMPINGTANTRUM, BULLDOZE, GIGAIMPACT, FACADE, ROUND, CONFIDE, NATUREPOWER, BULLETSEED
-- Dropped egg: NATUREPOWER, LEAFSTORM, LEAFBLADE, DRAGONDANCE, BULLETSEED, NATURALGIFT, DRAGONHAMMER
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: LEAF_STORM, MAGICAL_LEAF, WIDE_GUARD, AIR_SLASH
return {
  {
    id = "TROPIUS",
    slug = "tropius",
    name = "TROPIUS",
    dex = 357,
    types = {"GRASS", "FLYING"},
    baseStats = {hp = 99, attack = 68, defense = 83, specialAttack = 72, specialDefense = 87, speed = 51},
    catchRate = 200,
    baseExp = 161,
    growthRate = "GROWTH_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_MONSTER", "EGG_PLANT"},
    eggGroupsRaw = 23,
    eggSteps = 25,
    levelMoves = {{level = 1, move = "GUST"}, {level = 1, move = "LEER"}, {level = 1, move = "GROWTH"}, {level = 1, move = "RAZOR_LEAF"}, {level = 6, move = "SWEET_SCENT"}, {level = 10, move = "STOMP"}, {level = 21, move = "WHIRLWIND"}, {level = 41, move = "BODY_SLAM"}, {level = 46, move = "OUTRAGE"}, {level = 50, move = "SYNTHESIS"}, {level = 56, move = "SOLARBEAM"}},
    tmhm = {"OUTRAGE", "ROCK_SMASH", "SUNNY_DAY", "FLY", "SOLARBEAM", "GIGA_DRAIN", "SYNTHESIS", "EARTHQUAKE", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "ROAR", "SAFEGUARD", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "TOXIC", "REST", "STEEL_WING", "ENDURE"},
    eggMoves = {"HEADBUTT", "SLAM", "RAZOR_WIND", "LEECH_SEED", "SYNTHESIS", "CURSE"},
    evolutions = {},
    items = {},
    cryBase = "MEGANIUM",
    palette = {normal = {{56, 160, 48}, {160, 104, 48}}, shiny = {{113, 203, 0}, {178, 141, 1}}},
    dexEntry = {kind = "FRUIT", heightFt = 6, heightIn = 7, weightLbs = 220.5, text = "Because it<NEXT>continually ate<NEXT>only its favorite", text2 = "fruit, the fruit<NEXT>started growing<NEXT>around its neck."},
    entry_key = "pokemon:tropius:default:art:default",
    source = "official-stats",
  }
}
