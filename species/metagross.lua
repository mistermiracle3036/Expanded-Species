-- Source: official-stats
-- PBS WildItemUncommon=METALCOAT omitted: no corresponding Gen2 row slot
-- baseExp 270 -> 255 (Gen2 byte limit)
-- Dropped tmhm moves absent from Crystal moveOrder: SIGNALBEAM, BRUTALSWING, MAGNETRISE, BRICKBREAK, POWERUPPUNCH, AERIALACE, GRASSKNOT, STOMPINGTANTRUM, BULLDOZE, GIGAIMPACT, FACADE, ROUND, BLOCK, CONFIDE, LASERFOCUS, PSYSHOCK, ZENHEADBUTT, ALLYSWITCH, GRAVITY, TELEKINESIS, TRICK, ROCKTOMB, ROCKPOLISH, STEALTHROCK, FLASHCANNON, IRONHEAD, GYROBALL, IRONDEFENSE, STEELBEAM, STEELROLLER, BODYPRESS, EXPANDINGFORCE, PSYCHOCUT, METEORBEAM, COSMICPOWER
-- Same-move identifier normalization (accepted batch1 convention): METALCLAW=METAL_CLAW, TAKEDOWN=TAKE_DOWN, PSYCHIC=PSYCHIC_M, SCARYFACE=SCARY_FACE, HYPERBEAM=HYPER_BEAM, ROCKSMASH=ROCK_SMASH, SUNNYDAY=SUNNY_DAY, SHADOWBALL=SHADOW_BALL, ICEPUNCH=ICE_PUNCH, ICYWIND=ICY_WIND, HIDDENPOWER=HIDDEN_POWER, DOUBLETEAM=DOUBLE_TEAM, PSYCHUP=PSYCH_UP, SLEEPTALK=SLEEP_TALK, SLUDGEBOMB=SLUDGE_BOMB, LIGHTSCREEN=LIGHT_SCREEN, ROCKSLIDE=ROCK_SLIDE, RAINDANCE=RAIN_DANCE, BODYSLAM=BODY_SLAM
-- Art credit (catalog verbatim): RainbowDevs/Prism Team
-- Shared icon proposal: ICON_GEODUDE; cryBase proposal: MAGNEMITE; developer veto applies.
-- Dex source game: black.
-- dex is a National Dex reference/order hint; Expanded Species assigns runtime numbers; no index assigned here.
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: HAMMER_ARM, BULLET_PUNCH, ZEN_HEADBUTT, MAGNET_RISE, FLASH_CANNON, METEOR_MASH, IRON_DEFENSE
return {
  {
    id = "METAGROSS",
    slug = "metagross",
    name = "METAGROSS",
    dex = 376,
    types = {"STEEL", "PSYCHIC_TYPE"},
    baseStats = {hp = 80, attack = 135, defense = 130, specialAttack = 95, specialDefense = 90, speed = 70},
    catchRate = 3,
    baseExp = 255,
    baseExpFull = 270,
    growthRate = "GROWTH_SLOW",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 40,
    levelMoves = {{level = 1, move = "TACKLE"}, {level = 1, move = "CONFUSION"}, {level = 1, move = "METAL_CLAW"}, {level = 26, move = "TAKE_DOWN"}, {level = 34, move = "PSYCHIC_M"}, {level = 42, move = "SCARY_FACE"}, {level = 72, move = "AGILITY"}, {level = 82, move = "HYPER_BEAM"}},
    tmhm = {"THUNDERPUNCH", "ROCK_SMASH", "SUNNY_DAY", "SHADOW_BALL", "EARTHQUAKE", "ICE_PUNCH", "ICY_WIND", "EXPLOSION", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SLUDGE_BOMB", "TOXIC", "PSYCHIC_M", "LIGHT_SCREEN", "REFLECT", "REST", "ROCK_SLIDE", "SANDSTORM", "RAIN_DANCE", "ENDURE", "BODY_SLAM", "SELFDESTRUCT", "SWIFT", "SCARY_FACE", "AGILITY"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "MAGNEMITE",
    palette = {normal = {{96, 128, 208}, {0, 64, 168}}, shiny = {{136, 136, 144}, {104, 88, 120}}},
    dexEntry = {kind = "IRON LEG", heightFt = 5, heightIn = 3, weightLbs = 1212.5, text = "Metang combined to<NEXT>form it. With four<NEXT>brains, it has the", text2 = "intelligence of a<NEXT>supercomputer."},
    entry_key = "pokemon:metagross:default:art:default",
    source = "official-stats",
  }
}
