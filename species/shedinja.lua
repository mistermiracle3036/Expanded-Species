-- Source: official-stats
-- Dex: firered. National number only. Shared icon proposal: ICON_BUG.
-- Erratic to GROWTH_FAST
-- Art: Nuuk
-- Dropped level: 1/SHADOWCLAW, 1/GRUDGE, 29/SHADOWSNEAK, 64/PHANTOMFORCE
-- Dropped tmhm: XSCISSOR, BUGBITE, STRUGGLEBUG, WILLOWISP, AERIALACE, SHADOWCLAW, GIGAIMPACT, FACADE, ROUND, CONFIDE, ALLYSWITCH, TELEKINESIS, TRICK, BUGBUZZ, SKITTERSMACK, HEX, POLTERGEIST, PHANTOMFORCE
-- growthRate GROWTH_ERRATIC is the real curve (was the stand-in GROWTH_FAST). The Expanded Species runtime registers it; REQUESTS 2490.
return {
  {
    id = "SHEDINJA",
    slug = "shedinja",
    name = "SHEDINJA",
    dex = 292,
    types = {"BUG", "GHOST"},
    baseStats = {hp = 1, attack = 90, defense = 45, specialAttack = 30, specialDefense = 30, speed = 40},
    catchRate = 45,
    baseExp = 83,
    growthRate = "GROWTH_ERRATIC",
    genderRatio = 255,
    eggGroups = {"EGG_MINERAL", "EGG_MINERAL"},
    eggGroupsRaw = 170,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "MUD_SLAP"}, {level = 1, move = "METAL_CLAW"}, {level = 1, move = "DIG"}, {level = 1, move = "SCRATCH"}, {level = 1, move = "SAND_ATTACK"}, {level = 1, move = "HARDEN"}, {level = 1, move = "FALSE_SWIPE"}, {level = 15, move = "CONFUSE_RAY"}, {level = 23, move = "ABSORB"}, {level = 36, move = "FURY_SWIPES"}, {level = 43, move = "MIND_READER"}, {level = 50, move = "SHADOW_BALL"}, {level = 57, move = "SPITE"}},
    tmhm = {"LEECH_LIFE", "THIEF", "SUNNY_DAY", "SHADOW_BALL", "SPITE", "SOLARBEAM", "GIGA_DRAIN", "HYPER_BEAM", "HIDDEN_POWER", "CUT", "SNORE", "FALSE_SWIPE", "FRUSTRATION", "RETURN", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "TOXIC", "DREAM_EATER", "REST", "SANDSTORM", "ENDURE", "AGILITY", "DIG"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "PARAS",
    anim = {tiles = 7, play = {{0, 6}, {1, 32}, {2, 10}}, idle = {{1, 14}, {2, 10}}},
    palette = {normal = {{214, 165, 41}, {115, 90, 58}}, shiny = {{230, 173, 115}, {107, 82, 74}}},
    dexEntry = {kind = "SHED", heightFt = 2, heightIn = 7, weightLbs = 2.6, text = "A most peculiar<NEXT>POKéMON that<NEXT>somehow appears in", text2 = "a POKé BALL when a<NEXT>NINCADA evolves."},
    entry_key = "pokemon:shedinja:default:art:default",
    source = "official-stats",
  }
}
