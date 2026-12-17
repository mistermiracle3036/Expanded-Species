-- Source: official-stats | Gen 5 | PBS/pokemon.txt [530] and PBS/tm.txt | Dex: shield
-- Art: Nuuk
-- Proposed ICON_DIGLETT / DIGLETT
-- HORNDRILL evolution reminder at level 1 only
-- Dropped tmhm: XSCISSOR, BRUTALSWING, FLING, MAGNETRISE, FOCUSBLAST, BRICKBREAK, AERIALACE, SHADOWCLAW, EARTHPOWER, DRILLRUN, STOMPINGTANTRUM, BULLDOZE, GIGAIMPACT, FACADE, ROUND, CONFIDE, POISONJAB, ROCKTOMB, STEALTHROCK, IRONHEAD, SMARTSTRIKE, IRONDEFENSE, STEELBEAM, HIGHHORSEPOWER, MUDSHOT, SCORCHINGSANDS, SANDTOMB, ROCKBLAST
-- Level moves: scarlet-violet (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: HONE_CLAWS, CRUSH_CLAW, DRILL_RUN
return {
  {
    id = "EXCADRILL",
    slug = "excadrill",
    name = "EXCADRILL",
    dex = 530,
    types = {"GROUND", "STEEL"},
    baseStats = {hp = 110, attack = 135, defense = 60, specialAttack = 50, specialDefense = 65, speed = 88},
    catchRate = 60,
    baseExp = 178,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_GROUND", "EGG_GROUND"},
    eggGroupsRaw = 85,
    eggSteps = 20,
    levelMoves = {{level = 1, move = "HORN_DRILL"}, {level = 1, move = "SCRATCH"}, {level = 1, move = "MUD_SLAP"}, {level = 1, move = "RAPID_SPIN"}, {level = 12, move = "FURY_SWIPES"}, {level = 16, move = "METAL_CLAW"}, {level = 20, move = "SANDSTORM"}, {level = 28, move = "ROCK_SLIDE"}, {level = 34, move = "DIG"}, {level = 40, move = "SWORDS_DANCE"}, {level = 52, move = "EARTHQUAKE"}, {level = 58, move = "FISSURE"}},
    tmhm = {"ROCK_SMASH", "EARTHQUAKE", "HYPER_BEAM", "STRENGTH", "HIDDEN_POWER", "CUT", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SWORDS_DANCE", "SLUDGE_BOMB", "TOXIC", "REST", "ROCK_SLIDE", "SANDSTORM", "ENDURE", "DIG"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "DIGLETT",
    anim = {tiles = 7, play = {{0, 4}, {1, 46}, {2, 16}, {254, 2}, {3, 8}, {2, 8}, {253, 4}}, idle = {{4, 10}, {0, 10}, {4, 10}, {254, 3}, {5, 6}, {0, 6}, {253, 4}}},
    palette = {normal = {{214, 66, 41}, {99, 74, 49}}, shiny = {{99, 181, 198}, {181, 49, 107}}},
    dexEntry = {kind = "SUBTERRENE", heightFt = 2, heightIn = 4, weightLbs = 89.1, text = "Known as the Drill<NEXT>King, this Pokémon<NEXT>can tunnel through", text2 = "the terrain at<NEXT>speeds of over 90<NEXT>mph."},
    entry_key = "pokemon:excadrill:default:art:default",
    source = "official-stats",
  }
}
