-- Source: official-stats
-- Dex source: diamond. National dex reference only.
-- Art: RZC (front), RZC (back)
-- Proposed icon ICON_ODDISH, cryBase BELLSPROUT.
-- Shiny dark slot from 238 matches, two black outliers
-- Daytime friendship to catalog Roselia
-- Only 3 level moves, no padding
-- Wild item data omitted per batch 1. See ROW_AUDIT.json.
return {
  {
    id = "BUDEW",
    slug = "budew",
    name = "BUDEW",
    dex = 406,
    types = {"GRASS", "POISON"},
    baseStats = {hp = 40, attack = 30, defense = 35, specialAttack = 50, specialDefense = 70, speed = 55},
    catchRate = 255,
    baseExp = 56,
    growthRate = "GROWTH_MEDIUM_SLOW",
    genderRatio = 127,
    eggGroups = {"EGG_NONE", "EGG_NONE"},
    eggGroupsRaw = 255,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "ABSORB"}, {level = 1, move = "GROWTH"}, {level = 1, move = "STUN_SPORE"}},
    tmhm = {"SUNNY_DAY", "SHADOW_BALL", "SOLARBEAM", "GIGA_DRAIN", "SYNTHESIS", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "PSYCH_UP", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "SLUDGE_BOMB", "TOXIC", "REST", "RAIN_DANCE", "ENDURE", "SWIFT", "SPIKES", "PIN_MISSILE"},
    eggMoves = {"SPIKES", "SYNTHESIS", "PIN_MISSILE", "COTTON_SPORE", "SLEEP_POWDER", "RAZOR_LEAF", "MIND_READER", "GIGA_DRAIN"},
    evolutions = {{method = "EVOLVE_HAPPINESS", into = "ROSELIA", time = "MORNDAY"}},
    items = {},
    cryBase = "BELLSPROUT",
    palette = {normal = {{232, 208, 40}, {74, 165, 41}}, shiny = {{232, 208, 40}, {107, 156, 8}}},
    dexEntry = {kind = "BUD", heightFt = 0, heightIn = 8, weightLbs = 2.6, text = "Over the winter,<NEXT>it closes its bud<NEXT>and endures the", text2 = "cold. In spring,<NEXT>the bud opens and<NEXT>releases pollen."},
    entry_key = "pokemon:budew:default:art:default",
    source = "official-stats",
  }
}
