-- Source: official-stats
-- Dex: diamond. National number only. Shared icon proposal: ICON_MOTH.
-- Art: Nuuk
-- Dropped tmhm: SIGNALBEAM, UTURN, BUGBITE, STRUGGLEBUG, INFESTATION, ELECTROWEB, AERIALACE, ACROBATICS, DEFOG, ROOST, TAILWIND, ENERGYBALL, GIGAIMPACT, FACADE, ROUND, CONFIDE, LASERFOCUS, VENOSHOCK
-- Level moves: brilliant-diamond-shining-pearl (PokeAPI), Crystal moves only; REQUESTS 2490.
-- Dropped level moves absent from Crystal: BUG_BITE, VENOSHOCK, BUG_BUZZ, QUIVER_DANCE
return {
  {
    id = "DUSTOX",
    slug = "dustox",
    name = "DUSTOX",
    dex = 269,
    types = {"BUG", "POISON"},
    baseStats = {hp = 60, attack = 50, defense = 70, specialAttack = 50, specialDefense = 90, speed = 65},
    catchRate = 45,
    baseExp = 173,
    growthRate = "GROWTH_MEDIUM_FAST",
    genderRatio = 127,
    eggGroups = {"EGG_BUG", "EGG_BUG"},
    eggGroupsRaw = 51,
    eggSteps = 15,
    levelMoves = {{level = 1, move = "GUST"}, {level = 1, move = "TACKLE"}, {level = 1, move = "STRING_SHOT"}, {level = 1, move = "HARDEN"}, {level = 1, move = "POISON_STING"}, {level = 12, move = "CONFUSION"}, {level = 15, move = "POISONPOWDER"}, {level = 17, move = "MOONLIGHT"}, {level = 22, move = "PSYBEAM"}, {level = 25, move = "LEECH_LIFE"}, {level = 27, move = "LIGHT_SCREEN"}, {level = 30, move = "WHIRLWIND"}, {level = 32, move = "TOXIC"}, {level = 37, move = "PROTECT"}},
    tmhm = {"THIEF", "SUNNY_DAY", "SHADOW_BALL", "SOLARBEAM", "GIGA_DRAIN", "HYPER_BEAM", "HIDDEN_POWER", "SNORE", "FRUSTRATION", "RETURN", "ATTRACT", "DOUBLE_TEAM", "PROTECT", "SLEEP_TALK", "SUBSTITUTE", "SWAGGER", "SLUDGE_BOMB", "TOXIC", "PSYCHIC_M", "LIGHT_SCREEN", "REST", "ENDURE", "SWIFT"},
    eggMoves = {},
    evolutions = {},
    items = {},
    cryBase = "VENOMOTH",
    anim = {tiles = 7, play = {{1, 34}, {0, 10}, {254, 3}, {2, 6}, {0, 6}, {253, 3}}, idle = {{3, 12}, {0, 10}, {3, 8}}},
    palette = {normal = {{99, 189, 74}, {165, 58, 123}}, shiny = {{197, 132, 82}, {165, 58, 123}}},
    dexEntry = {kind = "POISON MOTH", heightFt = 3, heightIn = 11, weightLbs = 69.7, text = "A nocturnal<NEXT>Pokémon. Drawn by<NEXT>streetlights, they", text2 = "messily eat the<NEXT>leaves of trees<NEXT>lining boulevards."},
    entry_key = "pokemon:dustox:default:art:default",
    source = "official-stats",
  }
}
