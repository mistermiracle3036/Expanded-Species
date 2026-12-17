-- Source: polished-crystal data/pokemon/base_stats/azurill.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8
-- Dex: Polished Crystal. National number only. Shared icon proposal: ICON_PIKACHU.
-- Pre-Fairy NORMAL
-- Friendship at any time to MARILL
-- Art: Nuuk
-- Dropped tmhm: HAIL, FACADE, SCALD, WATER_PULSE, HYPER_VOICE, KNOCK_OFF
-- Dropped egg: CALM_MIND
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: HELPING_HAND, BOUNCE
return {
  {
    id = "AZURILL",
    slug = "azurill",
    name = "AZURILL",
    dex = 298,
    types = {"NORMAL", "FAIRY"},
    baseStats = {hp = 50, attack = 20, defense = 40, specialAttack = 20, specialDefense = 40, speed = 20},
    catchRate = 150,
    baseExp = 38,
    growthRate = "GROWTH_FAST",
    genderRatio = 191,
    eggGroups = {"EGG_NONE", "EGG_NONE"},
    eggGroupsRaw = 255,
    eggSteps = 10,
    levelMoves = {{level = 1, move = "TAIL_WHIP"}, {level = 1, move = "WATER_GUN"}, {level = 1, move = "SPLASH"}, {level = 6, move = "BUBBLEBEAM"}, {level = 9, move = "CHARM"}, {level = 12, move = "SLAM"}},
    tmhm = {"CURSE", "TOXIC", "HIDDEN_POWER", "ICE_BEAM", "BLIZZARD", "LIGHT_SCREEN", "PROTECT", "RAIN_DANCE", "IRON_TAIL", "RETURN", "DOUBLE_TEAM", "SWIFT", "SUBSTITUTE", "REST", "ATTRACT", "SURF", "WHIRLPOOL", "WATERFALL", "BODY_SLAM", "CHARM", "DEFENSE_CURL", "DOUBLE_EDGE", "ENDURE", "HEADBUTT", "ICY_WIND", "ROLLOUT", "SLEEP_TALK", "SWAGGER"},
    eggMoves = {"BELLY_DRUM", "FORESIGHT", "FUTURE_SIGHT", "PERISH_SONG", "SUPERSONIC", "LIGHT_SCREEN", "AMNESIA"},
    evolutions = {{method = "EVOLVE_HAPPINESS", time = "ANYTIME", into = "MARILL"}},
    items = {},
    cryBase = "MARILL",
    anim = {tiles = 7, play = {{0, 4}, {1, 24}, {2, 12}, {3, 12}, {2, 8}, {3, 8}}, idle = {{4, 10}, {0, 10}, {4, 10}}},
    palette = {normal = {{99, 123, 255}, {222, 82, 74}}, shiny = {{123, 222, 148}, {214, 90, 107}}},
    dexEntry = {kind = "POLKA DOT", heightFt = 0, heightIn = 8, weightLbs = 4.4, text = "Its tail is filled<NEXT>with the nutrients<NEXT>necessary for", text2 = "growth. It plays<NEXT>by bouncing on its<NEXT>tail."},
    entry_key = "pokemon:azurill:default:art:default",
    source = "polished-crystal data/pokemon/base_stats/azurill.asm@8f3c7e9651e988d876e32a4c7ad9ef1bb76702a8",
  }
}
