-- Source: official-stats
-- Dex: firered. National number only. Shared icon proposal: ICON_CATERPILLAR.
-- Only 1 level moves, no padding
-- Art: Nuuk
-- Dropped tmhm: BUGBITE, ELECTROWEB, IRONDEFENSE
return {
  {
    id = "CASCOON",
    slug = "cascoon",
    name = "CASCOON",
    dex = 268,
    types = {"BUG"},
    baseStats = {hp = 50, attack = 35, defense = 55, specialAttack = 25, specialDefense = 25, speed = 15},
    catchRate = 120,
    baseExp = 72,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_BUG"},
    eggGroupsRaw = 51,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "HARDEN"}},
    tmhm = {},
    eggMoves = {},
    evolutions = {{method = "EVOLVE_LEVEL", level = 10, into = "DUSTOX"}},
    items = {},
    cryBase = "METAPOD",
    anim = {tiles = 7, play = {{1, 16}, {2, 22}, {1, 10}}, idle = {{254, 2}, {3, 6}, {0, 6}, {253, 1}}},
    palette = {normal = {{189, 123, 148}, {173, 8, 0}}, shiny = {{123, 247, 132}, {173, 0, 58}}},
    dexEntry = {kind = "COCOON", heightFt = 2, heightIn = 4, weightLbs = 25.4, text = "Its body, which is<NEXT>made of soft silk,<NEXT>hardens over time.", text2 = "When cracks<NEXT>appear, evolution<NEXT>is near."},
    entry_key = "pokemon:cascoon:default:art:default",
    source = "official-stats",
  }
}
