local VERSION = "0.11.1"
local API_VERSION = 1
local FIRST_CUSTOM_DEX = 252
local BASE_ENCOUNTER_WEIGHT = 100
local SAVE_GUARDIAN_FORMAT = 1
local CHECKPOINT_PROFILE_FORMAT = 1
local PARTY_SIZE = 6
local GEN1_NUM_BOXES = 12
local GEN2_NUM_BOXES = 14
local MONS_PER_BOX = 20
local GRASS_TIMES = { "MORN", "DAY", "NITE" }
local FISHING_RODS = {
    OLD_ROD = "OLD_ROD",
    GOOD_ROD = "GOOD_ROD",
    SUPER_ROD = "SUPER_ROD",
    old = "OLD_ROD",
    good = "GOOD_ROD",
    super = "SUPER_ROD",
}
local FISHING_TIMES = {
    MORN = "DAY",
    DAY = "DAY",
    NITE = "NITE",
    DARK = "NITE",
    day = "DAY",
    night = "NITE",
    nite = "NITE",
}
local SHINY_DVS = { attack = 14, defense = 10, speed = 10, special = 10 }
local TRAINER_TYPES = {
    TRAINERTYPE_NORMAL = true,
    TRAINERTYPE_MOVES = true,
    TRAINERTYPE_ITEM = true,
    TRAINERTYPE_ITEM_MOVES = true,
}
local TRADE_GENDERS = {
    either = "TRADE_GENDER_EITHER",
    male = "TRADE_GENDER_MALE",
    female = "TRADE_GENDER_FEMALE",
    TRADE_GENDER_EITHER = "TRADE_GENDER_EITHER",
    TRADE_GENDER_MALE = "TRADE_GENDER_MALE",
    TRADE_GENDER_FEMALE = "TRADE_GENDER_FEMALE",
}
local CAPABILITIES = {
    batchRegistration = true,
    capabilityQueries = true,
    customDex = true,
    customPalettes = true,
    checkpointProfiles = true,
    compatibilityReports = true,
    cosmeticForms = true,
    diagnostics = true,
    extendedBugContest = true,
    extendedFishing = true,
    extendedGrass = true,
    extendedSwarms = true,
    extendedWater = true,
    goldFormScreens = true,
    goldNestScreen = true,
    gifts = true,
    metadataQueries = true,
    localizedSpecies = true,
    preflight = true,
    runtimeWildBattles = true,
    scriptedStationary = true,
    scriptedTrades = true,
    scriptedTrainers = true,
    safeDefaults = true,
    saveGuardian = true,
    vanillaTrainerPatches = true,
}

-- These API 1 names remain available on every edition, but their behavior is
-- only implemented by the shared Gen 2 runtime.  supports()/capabilities()
-- mask them on Red, Blue, and Yellow so a provider can branch before it calls
-- an unavailable helper.
local GEN2_ONLY_CAPABILITIES = {
    cosmeticForms = true,
    customDex = true,
    customPalettes = true,
    extendedBugContest = true,
    extendedFishing = true,
    extendedSwarms = true,
    gifts = true,
    goldFormScreens = true,
    goldNestScreen = true,
    localizedSpecies = true,
    scriptedStationary = true,
    scriptedTrades = true,
    scriptedTrainers = true,
    vanillaTrainerPatches = true,
}

local GEN1_EVOLUTION_METHODS = {
    LEVEL = "LEVEL",
    ITEM = "ITEM",
    TRADE = "TRADE",
    EVOLVE_LEVEL = "LEVEL",
    EVOLVE_ITEM = "ITEM",
    EVOLVE_TRADE = "TRADE",
}

local GEN1_GROWTH_RATES = {
    GROWTH_MEDIUM_FAST = "MEDIUM_FAST",
    GROWTH_MEDIUM_SLOW = "MEDIUM_SLOW",
    GROWTH_FAST = "FAST",
    GROWTH_SLOW = "SLOW",
    -- 0.10.2 (REQUESTS 2551): Gen 1 knows the two slightly curves by these names
    -- (engine src/pokemon/Growth.lua CURVES); the two below are registered by this runtime.
    GROWTH_SLIGHTLY_FAST = "SLIGHTLY_FAST",
    GROWTH_SLIGHTLY_SLOW = "SLIGHTLY_SLOW",
    GROWTH_ERRATIC = "ERRATIC",
    GROWTH_FLUCTUATING = "FLUCTUATING",
}

-- 0.10.2 (REQUESTS 2551; developer 2026-12-12: ported Pokemon work as in the real games): the two
-- experience curves Gen 3 added, which neither cart has. Total experience to BE level n, every
-- step floored, as the games compute them (600,000 and 1,640,000 at level 100). Keyed without the
-- GROWTH_ prefix: Gen 2 registers GROWTH_ERRATIC, Gen 1 ERRATIC (GEN1_GROWTH_RATES above).
local ES_GROWTH_CURVES = {
    ERRATIC = function(n)
        if n < 50 then return math.floor(n * n * n * (100 - n) / 50) end
        if n < 68 then return math.floor(n * n * n * (150 - n) / 100) end
        if n < 98 then return math.floor(n * n * n * math.floor((1911 - 10 * n) / 3) / 500) end
        return math.floor(n * n * n * (160 - n) / 100)
    end,
    FLUCTUATING = function(n)
        if n < 15 then return math.floor(n * n * n * (math.floor((n + 1) / 3) + 24) / 50) end
        if n < 36 then return math.floor(n * n * n * (n + 14) / 50) end
        return math.floor(n * n * n * (math.floor(n / 2) + 32) / 50)
    end,
}

local function isInteger(value)
    return type(value) == "number" and value >= 1 and value % 1 == 0
end

local function copy(value, seen)
    if type(value) ~= "table" then
        return value
    end

    seen = seen or {}
    if seen[value] then
        return seen[value]
    end

    local out = {}
    seen[value] = out
    for key, item in pairs(value) do
        out[copy(key, seen)] = copy(item, seen)
    end
    return out
end

local function arrayContains(items, wanted)
    for _, item in ipairs(items or {}) do
        if item == wanted then
            return true
        end
    end
    return false
end

local function appendUnique(items, value)
    if not arrayContains(items, value) then
        items[#items + 1] = value
    end
end

local function encounterRandom(random, total)
    local value
    if type(random) == "function" then
        -- Gen 2 supplies love.math.random through the encounter hook context;
        -- it returns 1..total while the encounter tables use a zero-based roll.
        value = (tonumber(random(total)) or 1) - 1
    elseif love and love.math and love.math.random then
        value = love.math.random(total) - 1
    else
        value = math.random(total) - 1
    end
    return math.max(0, math.floor(value)) % total
end

local function customEncounter(pool, random, pokemon)
    local active = {}
    local addedWeight = 0
    for _, placement in ipairs(pool or {}) do
        -- A provider's encounter journal is removed when that pack unloads.
        -- Keep the framework-side weight dormant as soon as its species is no
        -- longer present in the live merged registry.
        if type(pokemon) ~= "table" or pokemon[placement.species] ~= nil then
            active[#active + 1] = placement
            addedWeight = addedWeight + placement.weight
        end
    end
    if addedWeight <= 0 then
        return nil
    end

    local value = encounterRandom(random, BASE_ENCOUNTER_WEIGHT + addedWeight)
    if value < BASE_ENCOUNTER_WEIGHT then
        return nil
    end

    local cumulative = BASE_ENCOUNTER_WEIGHT
    for index, placement in ipairs(active) do
        cumulative = cumulative + placement.weight
        if value < cumulative then
            return {
                species = placement.species,
                level = placement.level,
                slot = placement.baseSlots + index,
            }, placement
        end
    end
    return nil
end

local function customContestEncounter(pool, random, pokemon)
    local picked, placement = customEncounter(pool, random, pokemon)
    if not picked then return nil end
    local minimum = placement and placement.minLevel or picked.level
    local maximum = placement and placement.maxLevel or minimum
    if maximum > minimum then
        picked.level = minimum + encounterRandom(random, maximum - minimum + 1)
    else
        picked.level = minimum
    end
    return picked
end

local function normalizedRods(placement)
    local supplied = placement.rods
    if supplied == nil and placement.rod ~= nil then supplied = { placement.rod } end
    if supplied == nil then supplied = { "OLD_ROD", "GOOD_ROD", "SUPER_ROD" } end
    assert(type(supplied) == "table" and #supplied > 0,
        "Expanded Species: fishing rods must be a non-empty list")
    local rods, seen = {}, {}
    for _, value in ipairs(supplied) do
        local rod = FISHING_RODS[value]
        assert(rod, "Expanded Species: unknown fishing rod " .. tostring(value))
        if not seen[rod] then
            rods[#rods + 1] = rod
            seen[rod] = true
        end
    end
    return rods
end

local function markerFor(definition)
    if type(definition) ~= "table" then
        return nil
    end
    if type(definition.expandedSpecies) == "table" then
        return definition.expandedSpecies
    end
    return nil
end

local function isCustomSpecies(definition)
    if markerFor(definition) then
        return true
    end

    return (isInteger(definition.dex) and definition.dex >= FIRST_CUSTOM_DEX)
        or (isInteger(definition.index) and definition.index >= FIRST_CUSTOM_DEX)
end

local function requestedDex(speciesId, definition)
    local marker = markerFor(definition)
    local requested = marker and marker.requestedDex or definition.dex
    if not isInteger(requested) or requested < FIRST_CUSTOM_DEX then
        requested = nil
    end
    return requested, speciesId
end

local function sortedCustomSpecies(pokemon)
    local result = {}
    for speciesId, definition in pairs(pokemon or {}) do
        if type(speciesId) == "string"
            and type(definition) == "table"
            and isCustomSpecies(definition) then
            result[#result + 1] = speciesId
        end
    end

    table.sort(result, function(left, right)
        local leftDex = requestedDex(left, pokemon[left]) or math.huge
        local rightDex = requestedDex(right, pokemon[right]) or math.huge
        if leftDex ~= rightDex then
            return leftDex < rightDex
        end
        return left < right
    end)
    return result
end

-- species id -> the catalog's own feet/inches/pounds, captured where a Gen 2
-- dexEntry is converted to metric (applySpeciesDefaults, 0.8.2)
local SOURCE_IMPERIAL = {}

local function customDexEntry(speciesId, definition)
    local marker = markerFor(definition) or {}
    local supplied = marker.dexEntry
    if type(supplied) ~= "table" and type(definition.dexEntry) == "table" then
        supplied = definition.dexEntry
    end
    supplied = supplied or {}

    -- 0.8.2: a Gen 2 record carries metric only (REQUESTS 123). Engines from
    -- v0.3.61 draw heightM/weightKg; older ones draw the packed imperial
    -- pair, so derive it back from the metric when the imperial is gone.
    local heightM, weightKg = tonumber(supplied.heightM), tonumber(supplied.weightKg)
    local imperial = SOURCE_IMPERIAL[speciesId]
    if imperial and supplied.heightFt == nil and supplied.weightLbs == nil then
        supplied = setmetatable({ heightFt = imperial.heightFt,
            heightIn = imperial.heightIn, weightLbs = imperial.weightLbs },
            { __index = supplied })
    end
    local height = supplied.height
    if not isInteger(height) then
        local feet = tonumber(supplied.heightFt)
        local inches = tonumber(supplied.heightIn)
        if feet == nil and inches == nil and heightM then
            local total = math.floor(heightM / 0.0254 + 0.5)
            feet, inches = math.floor(total / 12), total % 12
        end
        height = math.max(0, math.floor(feet or 0)) * 100 + math.max(0, math.floor(inches or 0))
    end

    local weight = supplied.weight
    if type(weight) ~= "number" then
        local pounds = tonumber(supplied.weightLbs)
        if pounds == nil and weightKg then pounds = weightKg / 0.45359237 end
        weight = pounds and math.floor(pounds * 10 + 0.5) or 0
    end

    return {
        id = speciesId,
        dex = definition.dex,
        kind = supplied.kind or "CUSTOM",
        height = height,
        weight = weight,
        heightM = heightM,
        weightKg = weightKg,
        text = supplied.text or "A custom species.<NEXT>Added by a mod.",
        -- Gemini 0.8.8 low (0.8.9): same words, three rows; "virtual species ID." is 19 columns
        -- and the description box is 18 (PokedexMenu ClearBox(2,11), three <NEXT> rows).
        text2 = supplied.text2 or "Its data uses a<NEXT>virtual species<NEXT>ID.",
    }
end

local function rebuildPokedex(data, pokemon, customIds)
    local dex = data.gen2Pokedex
    if type(dex) ~= "table" then
        return
    end

    dex.entries = dex.entries or {}
    dex.newOrder = dex.newOrder or {}

    local customSet = {}
    for _, speciesId in ipairs(customIds) do
        customSet[speciesId] = true
        dex.entries[speciesId] = customDexEntry(speciesId, pokemon[speciesId])
    end

    local newOrder = {}
    for _, speciesId in ipairs(dex.newOrder) do
        if not customSet[speciesId] and pokemon[speciesId] then
            appendUnique(newOrder, speciesId)
        end
    end
    for _, speciesId in ipairs(customIds) do
        appendUnique(newOrder, speciesId)
    end
    dex.newOrder = newOrder

    local alphabetical = {}
    for speciesId, entry in pairs(dex.entries) do
        if pokemon[speciesId] and type(entry) == "table" then
            alphabetical[#alphabetical + 1] = speciesId
        end
    end
    table.sort(alphabetical, function(left, right)
        local leftName = tostring(pokemon[left].name or left):upper()
        local rightName = tostring(pokemon[right].name or right):upper()
        if leftName ~= rightName then
            return leftName < rightName
        end
        return left < right
    end)
    dex.alphabeticalOrder = alphabetical
end

local function safeIconId(speciesId)
    return "ICON_EXPANDED_SPECIES_" .. speciesId
end

local function installVisuals(data, pokemon, customIds)
    local iconData = data.gen2Icons
    local paletteData = data.gen2Palettes

    for _, speciesId in ipairs(customIds) do
        local definition = pokemon[speciesId]
        local marker = markerFor(definition) or {}

        if type(iconData) == "table" then
            iconData.icons = iconData.icons or {}
            iconData.species = iconData.species or {}

            local suppliedIcon = marker.icon or definition.icon
            if type(suppliedIcon) == "string" then
                suppliedIcon = { image = suppliedIcon }
            end

            if type(suppliedIcon) == "table" and type(suppliedIcon.image) == "string" then
                local iconId = safeIconId(speciesId)
                iconData.icons[iconId] = {
                    id = iconId,
                    image = suppliedIcon.image,
                    width = suppliedIcon.width or 16,
                    height = suppliedIcon.height or 32,
                    frames = suppliedIcon.frames or 2,
                }
                iconData.species[speciesId] = iconId
            else
                local fallback = marker.iconFallback or definition.iconFallback or "DITTO"
                iconData.species[speciesId] = iconData.species[fallback]
                    or iconData.species.DITTO
            end
        end

        if type(paletteData) == "table" then
            paletteData.pokemon = paletteData.pokemon or {}
            local suppliedPalette = marker.palette or definition.palette
            if type(suppliedPalette) == "table" then
                paletteData.pokemon[speciesId] = copy(suppliedPalette)
            else
                local fallback = marker.paletteFallback or definition.paletteFallback or "DITTO"
                local fallbackPalette = paletteData.pokemon[fallback]
                    or paletteData.pokemon.DITTO
                if fallbackPalette then
                    paletteData.pokemon[speciesId] = copy(fallbackPalette)
                end
            end
        end
    end
end

local function addIssue(items, path, message)
    items[#items + 1] = { path = path, message = message }
end

local function issueText(items)
    local lines = {}
    for _, issue in ipairs(items or {}) do
        lines[#lines + 1] = tostring(issue.path) .. ": " .. tostring(issue.message)
    end
    return table.concat(lines, "; ")
end

-- 0.8.4 (REQUESTS 863): `artFrom = "PIKACHU"` borrows that vanilla species' own picture, back and animation
-- sheet: the game's own imported battle files (the same ones the game's own PIKACHU
-- record holds), so nothing of the game's art ships in a zip; the definition's palette recolours it.
-- Explicit spriteFront / spriteBack / anim.sheet in the definition still win.
-- 0.8.5 (REQUESTS 999): one LITERAL dataset call per file, the only form modkit's ROM-content gate
-- (MK301) admits in a shipped .lua; add a row here to let another vanilla species lend its art.
local VANILLA_ART = {
    PIKACHU = function(v)
        return v.assets:path("assets/generated/battle/front/pikachu.png"),
            v.assets:path("assets/generated/battle/back/pikachu_back.png"),
            v.assets:path("assets/generated/battle/anim/pikachu.png")
    end,
    RAICHU = function(v)
        return v.assets:path("assets/generated/battle/front/raichu.png"),
            v.assets:path("assets/generated/battle/back/raichu_back.png"),
            v.assets:path("assets/generated/battle/anim/raichu.png")
    end,
}
local artViews = setmetatable({}, { __mode = "k" })

-- the player's own imported game, seen through the provider mod's dataset view (never bundled)
local function vanillaArt(id, providerMod)
    local find = VANILLA_ART[id]
    if not find or type(providerMod) ~= "table" then return nil end
    local view = artViews[providerMod]
    if view == nil then
        local ok, GameVersion = pcall(require, "src.core.GameVersion")
        local version = ok and type(GameVersion) == "table" and GameVersion.get and GameVersion.get()
        local datasets = providerMod.datasets
        view = (datasets and version and datasets:open(version)) or false
        artViews[providerMod] = view
    end
    if not (view and view.assets) then return nil end
    return find(view)
end

local function applySpeciesDefaults(definition, generation, providerMod)
    local record = copy(definition)
    if type(record.artFrom) == "string" and record.artFrom ~= "" then
        local front, back, sheet = vanillaArt(record.artFrom, providerMod)
        if record.spriteFront == nil then record.spriteFront = front end
        if record.spriteBack == nil then record.spriteBack = back end
        if type(record.anim) == "table" and record.anim.sheet == nil then
            record.anim.sheet = sheet
        end
    end
    if record.types == nil then record.types = { "NORMAL" } end
    if record.catchRate == nil then record.catchRate = 45 end
    if record.baseExp == nil then record.baseExp = 100 end
    if record.growthRate == nil then record.growthRate = "GROWTH_MEDIUM_FAST" end
    if record.evolutions == nil then record.evolutions = {} end

    if generation == 1 then
        record.growthRate = GEN1_GROWTH_RATES[record.growthRate]
            or record.growthRate
        local stats = type(record.baseStats) == "table" and record.baseStats or nil
        if stats then
            local special = stats.special
            if special == nil then
                special = math.max(tonumber(stats.specialAttack) or 0,
                    tonumber(stats.specialDefense) or 0)
            end
            record.baseStats = {
                hp = stats.hp,
                attack = stats.attack,
                defense = stats.defense,
                speed = stats.speed,
                special = special,
            }
        end

        local levelMoves = type(record.levelMoves) == "table"
            and record.levelMoves or {}
        if record.level1Moves == nil then
            record.level1Moves = {}
            for _, row in ipairs(levelMoves) do
                if type(row) == "table" and tonumber(row.level) == 1
                    and type(row.move) == "string" then
                    record.level1Moves[#record.level1Moves + 1] = row.move
                end
            end
        end
        if record.learnset == nil then record.learnset = copy(levelMoves) end
        if record.frontSize == nil then record.frontSize = record.picSize or 7 end

        local evolutions = {}
        for _, row in ipairs(record.evolutions or {}) do
            if type(row) == "table" then
                local method = GEN1_EVOLUTION_METHODS[row.method]
                local species = row.species or row.into
                if method and type(species) == "string" then
                    evolutions[#evolutions + 1] = {
                        method = method,
                        species = species,
                        level = row.level,
                        item = row.item,
                    }
                end
            end
        end
        record.evolutions = evolutions

        if type(record.dexEntry) == "table" then
            local source = record.dexEntry
            local packedHeight = tonumber(source.height)
            local dex = {
                kind = source.kind or "CUSTOM",
                heightM = source.heightM,
                weightKg = source.weightKg,
                text = source.text or "A custom species.",
            }
            dex.heightFt = math.max(0, math.floor(tonumber(source.heightFt)
                or (packedHeight and packedHeight / 100) or 0))
            dex.heightIn = math.max(0, math.min(11,
                math.floor(tonumber(source.heightIn)
                    or (packedHeight and packedHeight % 100) or 0)))
            dex.weight = tonumber(source.weight)
                or ((tonumber(source.weightLbs) or 0) * 10)
            record.dexEntry = dex
        end
    else
        if record.levelMoves == nil then record.levelMoves = {} end
        if record.picSize == nil then record.picSize = 7 end
        -- 0.8.2 (REQUESTS 123): engine v0.3.61+ (722c2fc4) closed Gen 2's
        -- dexEntry to { kind, text, text2, heightM, weightKg }, and the
        -- catalog definitions carry imperial heightFt/heightIn/weightLbs, so
        -- every shared species was refused ("dexEntry.weightLbs: unknown
        -- field"). Converted here, once, for every provider -- the formula
        -- is IPC 1.1.75's shim, byte for byte, so its records still compare
        -- equal. v0.3.51 declares no Gen 2 dexEntry shape and takes either.
        local d = record.dexEntry
        if type(d) == "table" and (d.heightFt or d.heightIn or d.weightLbs) then
            -- the exact imperial, for engines before v0.3.61 that still draw
            -- it (customDexEntry); kept OUT of the record, so a provider
            -- that converted before calling compares equal to one that did not
            -- ChatGPT 0.8.6 medium (0.8.9): no id yet means preflight must still reach its own
            -- "id is required" error below, not throw on a nil table key here.
            if record.id ~= nil then
                SOURCE_IMPERIAL[record.id] = { heightFt = d.heightFt,
                    heightIn = d.heightIn, weightLbs = d.weightLbs }
            end
            local inches = (tonumber(d.heightFt) or 0) * 12 + (tonumber(d.heightIn) or 0)
            record.dexEntry = {
                kind = d.kind, text = d.text, text2 = d.text2,
                heightM = d.heightM or math.floor(inches * 0.254 + 0.5) / 10,
                weightKg = d.weightKg or (tonumber(d.weightLbs)
                    and math.floor(tonumber(d.weightLbs) * 4.5359237 + 0.5) / 10),
            }
        end
    end
    return record
end

local function speciesPreflight(providerMod, definition, generation)
    generation = generation == 1 and 1 or 2
    local errors, warnings = {}, {}
    if type(providerMod) ~= "table" or type(providerMod.id) ~= "string"
        or providerMod.id == "" then
        addIssue(errors, "provider", "a provider mod with a non-empty id is required")
    end
    if type(definition) ~= "table" then
        addIssue(errors, "definition", "must be a table")
        return { ok = false, errors = errors, warnings = warnings }
    end

    local record = applySpeciesDefaults(definition, generation, providerMod)
    if type(record.id) ~= "string" or record.id == "" then
        addIssue(errors, "id", "must be a non-empty globally namespaced string")
    end
    if type(record.name) ~= "string" or record.name == "" then
        addIssue(errors, "name", "must be a non-empty string")
    end
    if type(record.types) ~= "table" or #record.types < 1 or #record.types > 2 then
        addIssue(errors, "types", "must contain one or two type ids")
    else
        for index, typeId in ipairs(record.types) do
            if type(typeId) ~= "string" or typeId == "" then
                addIssue(errors, "types[" .. index .. "]", "must be a type id string")
            end
        end
    end

    local statNames = generation == 1
        and { "hp", "attack", "defense", "speed", "special" }
        or { "hp", "attack", "defense", "speed",
            "specialAttack", "specialDefense" }
    if type(record.baseStats) ~= "table" then
        addIssue(errors, "baseStats", generation == 1
            and "must contain all five Gen 1 stats"
            or "must contain all six Gen 2 stats")
    else
        for _, name in ipairs(statNames) do
            local value = record.baseStats[name]
            if not isInteger(value) or value > 255 then
                addIssue(errors, "baseStats." .. name,
                    "must be an integer from 1 through 255")
            end
        end
    end

    local function boundedInteger(path, value, minimum, maximum)
        if type(value) ~= "number" or value % 1 ~= 0
            or value < minimum or value > maximum then
            addIssue(errors, path, ("must be an integer from %d through %d")
                :format(minimum, maximum))
        end
    end
    boundedInteger("catchRate", record.catchRate, 0, 255)
    boundedInteger("baseExp", record.baseExp, 0, 255)
    local sizeField = generation == 1 and "frontSize" or "picSize"
    boundedInteger(sizeField, record[sizeField], 1, 7)

    if type(record.growthRate) ~= "string" or record.growthRate == "" then
        addIssue(errors, "growthRate", "must be a growth-rate id")
    end
    if generation == 1 then
        if type(record.level1Moves) ~= "table" then
            addIssue(errors, "level1Moves", "must be a list")
        end
        if type(record.learnset) ~= "table" then
            addIssue(errors, "learnset", "must be a list")
        end
    elseif type(record.levelMoves) ~= "table" then
        addIssue(errors, "levelMoves", "must be a list")
    end
    if type(record.evolutions) ~= "table" then
        addIssue(errors, "evolutions", "must be a list")
    end
    if type(record.spriteFront) ~= "string" or record.spriteFront == "" then
        addIssue(errors, "spriteFront", "must be an owned asset path")
    end
    if type(record.spriteBack) ~= "string" or record.spriteBack == "" then
        addIssue(errors, "spriteBack", "must be an owned asset path")
    end

    if record.forms ~= nil then
        if type(record.forms) ~= "table" then
            addIssue(errors, "forms", "must be a map keyed by form id")
        else
            for formId, form in pairs(record.forms) do
                local path = "forms." .. tostring(formId)
                if type(formId) ~= "string" or formId == "" then
                    addIssue(errors, path, "form ids must be non-empty strings")
                elseif type(form) ~= "table" then
                    addIssue(errors, path, "must be a table")
                else
                    local visual = false
                    for _, field in ipairs({ "spriteFront", "spriteBack", "icon" }) do
                        local value = form[field]
                        if value ~= nil then
                            if type(value) ~= "string" or value == "" then
                                addIssue(errors, path .. "." .. field,
                                    "must be an owned asset path")
                            else
                                visual = true
                            end
                        end
                    end
                    if form.trueColor ~= nil and type(form.trueColor) ~= "boolean" then
                        addIssue(errors, path .. ".trueColor", "must be true or false")
                    end
                    if not visual then
                        addIssue(warnings, path,
                            "has no spriteFront, spriteBack, or icon override")
                    end
                end
            end
        end
    end
    if record.defaultForm ~= nil then
        if type(record.defaultForm) ~= "string" or record.defaultForm == "" then
            addIssue(errors, "defaultForm", "must be a non-empty form id")
        elseif type(record.forms) ~= "table"
            or type(record.forms[record.defaultForm]) ~= "table" then
            addIssue(errors, "defaultForm", "does not name a declared form")
        end
    end

    if record.index ~= nil then
        addIssue(warnings, "index", "is ignored; Expanded Species allocates it")
    end
    if record.cry == nil then
        addIssue(warnings, "cry", "no cry is assigned")
    end
    if record.dexEntry == nil then
        addIssue(warnings, "dexEntry", generation == 1
            and "no Gen 1 dex entry is assigned"
            or "the framework's generic custom entry will be used")
    end
    if record.trueColor and record.palette ~= nil then
        addIssue(warnings, "palette", "is bypassed while trueColor is enabled")
    end
    if generation == 1 then
        for index, evolution in ipairs(definition.evolutions or {}) do
            if type(evolution) == "table"
                and not GEN1_EVOLUTION_METHODS[evolution.method] then
                addIssue(warnings, "evolutions[" .. index .. "]",
                    "uses a Gen 2-only method and is skipped on Gen 1")
            end
        end
        if record.forms ~= nil then
            addIssue(warnings, "forms", "cosmetic forms are ignored on Gen 1")
        end
        if type(record.palette) == "table" then
            addIssue(warnings, "palette",
                "Gen 2 inline palettes are ignored on Gen 1")
        end
    end

    return {
        ok = #errors == 0,
        errors = errors,
        warnings = warnings,
        definition = record,
        provider = providerMod and providerMod.id or nil,
    }
end

local function normalizeForRegistration(providerMod, definition, generation)
    assert(type(providerMod) == "table", "Expanded Species: provider mod is required")
    assert(type(providerMod.id) == "string" and providerMod.id ~= "",
        "Expanded Species: provider mod must have an id")
    assert(type(definition) == "table", "Expanded Species: species definition must be a table")
    assert(type(definition.id) == "string" and definition.id ~= "",
        "Expanded Species: species definition must have a string id")

    generation = generation == 1 and 1 or 2
    local record = applySpeciesDefaults(definition, generation, providerMod)
    local marker = type(record.expandedSpecies) == "table" and record.expandedSpecies or {}
    local desiredDex = record.dex
    if not isInteger(desiredDex) or desiredDex < FIRST_CUSTOM_DEX then
        desiredDex = record.index
    end
    if not isInteger(desiredDex) or desiredDex < FIRST_CUSTOM_DEX then
        desiredDex = marker.requestedDex
    end
    if not isInteger(desiredDex) or desiredDex < FIRST_CUSTOM_DEX then
        desiredDex = nil
    end

    marker.api = API_VERSION
    marker.provider = providerMod.id
    marker.requestedDex = desiredDex
    marker.dexEntry = copy(record.dexEntry or marker.dexEntry)
    marker.icon = copy(record.icon or marker.icon)
    marker.iconFallback = record.iconFallback or marker.iconFallback
    marker.palette = copy(record.palette or marker.palette)
    marker.paletteFallback = record.paletteFallback or marker.paletteFallback
    marker.forms = copy(record.forms or marker.forms)
    marker.defaultForm = record.defaultForm or marker.defaultForm
    marker.sourceName = marker.sourceName or record.name
    marker.sourceDexEntry = copy(marker.sourceDexEntry or marker.dexEntry)
    record.expandedSpecies = marker

    if generation == 1 then
        -- Gen 1 has one-byte cartridge indices and no Gen 2 breeding, held
        -- item, happiness, form, or split-special record fields.  Keep the
        -- provider metadata in expandedSpecies, but write only Gen 1's
        -- supported species shape into the shared registry.
        record.levelMoves = nil
        -- 0.10.0: Gen 2's evolution conditions (EVOLVE_ES) have no Gen 1 seam; the rows
        -- themselves go through GEN1_EVOLUTION_METHODS, which skips EVOLVE_ES with a warning.
        record.evolutionConditions = nil
        record.evolvesFrom = nil
        record.evolutionShed = nil
        record.picSize = nil
        record.growthRateId = nil
        record.gender = nil
        record.happiness = nil
        record.heldItem = nil
        record.items = nil
        record.eggGroups = nil
        record.eggGroupsRaw = nil
        record.eggMoves = nil
        record.eggSteps = nil
        record.genderRatio = nil
        record.forms = nil
        record.defaultForm = nil
        record.paletteFallback = nil
        if type(record.palette) ~= "string" then record.palette = nil end
        if type(record.icon) == "table" then
            record.icon = {
                image = record.icon.image,
                frames = record.icon.frames,
            }
        end
    end

    -- Both schemas validate the optional cartridge index as one byte. Leave it
    -- unset during content validation; game.ready owns virtual allocation.
    record.index = nil
    record.dex = desiredDex or FIRST_CUSTOM_DEX
    return record
end

-- Shared species runtime (0.8.0, checker A-0079; exchange/CONTRACTS.md,
-- "Shared Pokemon identity").  This file is ALSO the embeddable runtime: a
-- standalone consumer (IPC, JQP) copies it byte-for-byte to
-- lib/expanded_species_runtime.lua and runs
--     local api = load(mod:read("lib/expanded_species_runtime.lua"))()(mod, { embedded = true })
-- so a player gets its species without installing Expanded Species.
--
-- Several copies may load in one boot (the framework and N consumers).
-- Exactly one -- the RUNNER -- allocates indices, rebuilds the Pokedex,
-- installs visuals and bridges, and guards the save; every other copy's
-- events and hooks pass straight through.  The election is deterministic
-- and independent of load order (engine facts, v0.3.51):
--   * `mods.loaded` fires once after every mod has loaded, and every
--     listener receives the SAME payload table (src/mods/Loader.lua:2163,
--     src/mods/Events.lua:46-60) -- each copy enrols there;
--   * save.created and game.ready fire later (src/core/Game2.lua:1251-1255),
--     by which point the roll is complete.
-- Rule: the installed framework always runs (it alone holds encounter,
-- gift, trainer and trade state); otherwise the highest runtime VERSION,
-- ties to the lowest host mod id.  No _G, no engine change.
--
-- Guardian storage is the fixed namespace below, not the host's id, so the
-- save protection survives whichever copy runs (it was mod.id, which equals
-- this namespace for the framework itself -- unchanged for existing saves).
local SAVE_NAMESPACE = "expanded_species"

-- What an embedded copy offers: species registration, queries, the save
-- guardian and shared identity.  Encounter, gift, trainer and trade helpers
-- keep per-instance state, so they stay framework-only.
local EMBEDDED_FEATURE_APIS = {
    "addGrassEncounter", "addWaterEncounter", "addSwarmGrassEncounter",
    "addSwarmWaterEncounter", "addFishingEncounter", "addBugContestEncounter",
    "givePokemon", "startWildBattle", "registerGift",
    "registerStationaryEncounter", "registerTrainerEncounter",
    "patchVanillaTrainer", "registerTrade", "resetHelper",
}
local EMBEDDED_CAPABILITIES_OFF = {
    extendedBugContest = true, extendedFishing = true, extendedGrass = true,
    extendedSwarms = true, extendedWater = true, gifts = true,
    runtimeWildBattles = true, scriptedStationary = true,
    scriptedTrades = true, scriptedTrainers = true,
    vanillaTrainerPatches = true,
}

local function versionParts(v)
    local out = {}
    for n in tostring(v or ""):gmatch("%d+") do out[#out + 1] = tonumber(n) end
    return out
end

local function versionCompare(a, b)
    local pa, pb = versionParts(a), versionParts(b)
    for i = 1, math.max(#pa, #pb) do
        local x, y = pa[i] or 0, pb[i] or 0
        if x ~= y then return x < y and -1 or 1 end
    end
    return 0
end

-- `candidates` is the enrolment roll: { host, version, standalone }.
local function electRunner(candidates)
    local best
    for _, c in ipairs(candidates or {}) do
        if best == nil then
            best = c
        elseif c.standalone ~= best.standalone then
            if c.standalone then best = c end
        else
            local cmp = versionCompare(c.version, best.version)
            if cmp > 0 or (cmp == 0 and tostring(c.host) < tostring(best.host)) then
                best = c
            end
        end
    end
    return best
end

-- A path names the provider's own file; the identity of the art is checked
-- by hash in exchange/species_gate.py, so it is not compared here.
-- Deliberately loose: ANY two strings that both contain "/" (or end in a
-- short extension) compare equal, so a label like "Psychic/Fairy" would too.
-- Safe only because the catalog pins every shared payload and the gate
-- compares definition hashes; do not rely on this for unpinned data.
local function pathLike(value)
    return type(value) == "string" and (value:find("/", 1, true) ~= nil
        or value:match("%.%a%a%a?%a?$") ~= nil)
end

-- Top-level keys the ENGINE writes into a stored species record, never the
-- provider. Gen 2's registry normaliser (engine v0.4.8 src/mods/Schemas.lua,
-- the Gen 2 index pass, ~lines 907-928) stamps `index` on a new species and
-- sets `eggMoves = {}` when the definition has none. The first carrier's
-- STORED record carries them; the next carrier's fresh definition does not,
-- so comparing them refused every shared species on the phone (PIPLUP 296 vs
-- nil, STARLY 310 vs nil: phone-exact boot, 2026-11-30, 0.8.7).
local ENGINE_STAMPED = { index = true }

local function emptyOrNil(v)
    return v == nil or (type(v) == "table" and next(v) == nil)
end

-- Same species data, ignoring provider-local paths, the provenance stamp
-- and engine-stamped keys: two providers of one catalog entry produce
-- records that differ only there.
local function sameSpeciesData(a, b, key, depth)
    depth = depth or 0
    if key == "provider" or key == "api" then return true end
    if depth == 1 then
        if ENGINE_STAMPED[key] then return true end
        if key == "eggMoves" and emptyOrNil(a) and emptyOrNil(b) then return true end
    end
    if pathLike(a) and pathLike(b) then return true end
    if type(a) ~= type(b) then return false end
    if type(a) ~= "table" then return a == b end
    for k, v in pairs(a) do
        if not sameSpeciesData(v, b[k], k, depth + 1) then return false end
    end
    for k, v in pairs(b) do
        if a[k] == nil and not sameSpeciesData(nil, v, k, depth + 1) then return false end
    end
    return true
end

return function(mod, opts)
    opts = type(opts) == "table" and opts or {}
    local EMBEDDED = opts.embedded == true
    -- the framework publishes on its own exports; an embedded copy hands
    -- its API back to the host instead of taking over the host's exports
    local API = EMBEDDED and {} or mod.exports
    local SELF = { host = mod.id, version = VERSION, standalone = not EMBEDDED }
    local roll -- this boot's enrolment roll, shared through mods.loaded
    local legacyReported = false

    -- An installed framework OLDER than 0.8.0 never enrols (it predates the
    -- election), so without this an embedded copy would elect itself and run
    -- BESIDE it: two allocators and two guardians on one save namespace
    -- (Fable's review, 2026-10-12). mod.find reports any active mod and its
    -- version (src/mods/Loader.lua:1642-1649); a framework that is active
    -- but absent from the roll is that case. Every embedded copy stands
    -- down, answers queries from the old framework, and says so once.
    local function legacyFramework()
        if not EMBEDDED or type(mod.find) ~= "function" then return nil end
        local found = mod.find(SAVE_NAMESPACE)
        if not found then return nil end
        for _, c in ipairs(roll or {}) do
            if c.standalone and c.host == SAVE_NAMESPACE then return nil end
        end
        return { host = SAVE_NAMESPACE, version = found.version, standalone = true,
                 legacy = true, api = found.exports }
    end

    local function runner()
        if roll == nil then return SELF end -- nothing enrolled (harness, early call)
        local legacy = legacyFramework()
        if legacy then
            if not legacyReported then
                legacyReported = true
                local message = "update Expanded Species to 0.8.x (found "
                    .. tostring(legacy.version) .. ")"
                local ok, Runtime = pcall(require, "src.mods.Runtime")
                if ok and type(Runtime) == "table" and type(Runtime.reportError) == "function" then
                    pcall(Runtime.reportError, mod.id, message)
                end
                mod.log:warn("Expanded Species runtime in %s stands down: %s",
                    tostring(mod.id), message)
            end
            return legacy
        end
        return electRunner(roll) or SELF
    end

    local function isRunner()
        return runner() == SELF
    end

    mod.events:on("mods.loaded", function(payload)
        if type(payload) ~= "table" then return end
        payload.expandedSpeciesRuntimes = payload.expandedSpeciesRuntimes or {}
        local list = payload.expandedSpeciesRuntimes
        list[#list + 1] = SELF
        roll = list
    end)

    -- Every event and hook this runtime installs goes through these: only
    -- the elected runner acts; any other copy passes the call along.
    -- REQUESTS 860 / 898: the guardian listens at a LOW priority (Events.lua runs higher first), so every
    -- other mod's restore on the same event -- Kanto-Contests' two contest-party stash pairs in main.lua
    -- and species_support.lua -- has put its Pokemon back before the guardian looks at the party.
    local GUARDIAN_PRIORITY = -100
    local function onEvent(name, callback)
        mod.events:on(name, function(...)
            if isRunner() then return callback(...) end
        end, GUARDIAN_PRIORITY)
    end

    local function wrapHook(name, callback)
        mod.hooks:wrap(name, function(next_, ...)
            if isRunner() then return callback(next_, ...) end
            return next_(...)
        end)
    end

    local state = {
        activeGame = nil,
        species = {},
        order = {},
        nextIndex = FIRST_CUSTOM_DEX,
        encounters = {
            grass = {}, water = {},
            swarmGrass = {}, swarmWater = {},
            fishing = {}, bugContest = {},
        },
        encounterKeys = {},
        providerSequences = {},
        scriptCommands = {},
        scriptHelpers = {
            gift = {},
            stationary = {},
            trainer = {},
            trade = {},
        },
        trades = {},
        tradeRuntimeIds = {},
        trainerPatches = {},
        trainerPatchWarnings = {},
        guardianNotice = nil,
        formBridge = {
            installed = false,
            adapters = {},
            errors = {},
        },
        nestBridge = {
            installed = false,
            error = nil,
        },
    }

    -- GameVersion is the authority before a save exists; once one is live,
    -- its edition tag keeps diagnostics and test harnesses explicit.  Engine
    -- source: src/core/GameVersion.lua:126-164.
    local function activeGeneration()
        local game = state.activeGame or mod.game
        local version = game and game.save and game.save.version
        local ok, GameVersion = pcall(require, "src.core.GameVersion")
        if ok and type(GameVersion) == "table"
            and type(GameVersion.generation) == "function" then
            return GameVersion.generation(version)
        end
        -- The 0.6.x harness predates multi-generation setup and has no engine
        -- module loader.  Preserve its Gen 2 default when no edition exists.
        return 2
    end

    local function isGen2()
        return activeGeneration() == 2
    end

    -- REQUESTS 1383 (0.8.9): the live engine count, not a fixed 14. A PC mod (WoobleDex's Bigger PC)
    -- raises src.core.gen2.Boxes.NUM_BOXES to 40, and the guardian must visit every box the PC shows,
    -- as Kanto Contests' species_support does. Falls back to the vanilla counts if the module is absent.
    local function boxCount()
        if not isGen2() then return GEN1_NUM_BOXES end
        local ok, Boxes = pcall(require, "src.core.gen2.Boxes")
        return (ok and type(Boxes) == "table" and tonumber(Boxes.NUM_BOXES)) or GEN2_NUM_BOXES
    end

    -- REQUESTS 1383 (0.8.9): the save's box list without ever leaving an EMPTY outer table on Gen 1.
    -- src.pokemon.Boxes.ensure builds the twelve inner boxes only when save.boxes is absent, so a
    -- guardian that wrote `save.boxes = {}` on save.created left Bill's PC with no boxes at all
    -- (WITHDRAW / DEPOSIT took #nil). Gen 1: the engine's own ensure (which also migrates an old
    -- single `box` list). Gen 2: boxes are sparse and made on demand, so an empty table is legal.
    local function saveBoxes(save, create)
        if type(save.boxes) == "table" then return save.boxes end
        if not create then return nil end
        if not isGen2() then
            local ok, Boxes = pcall(require, "src.pokemon.Boxes")
            if ok and type(Boxes) == "table" and type(Boxes.ensure) == "function" then
                return Boxes.ensure(save)
            end
        end
        save.boxes = {}
        if not isGen2() then
            for index = 1, GEN1_NUM_BOXES do save.boxes[index] = {} end
        end
        return save.boxes
    end

    local function availableCapabilities()
        local result = copy(CAPABILITIES)
        result.sharedIdentity = true
        if not isGen2() then
            for name in pairs(GEN2_ONLY_CAPABILITIES) do result[name] = false end
        end
        if EMBEDDED then
            for name in pairs(EMBEDDED_CAPABILITIES_OFF) do result[name] = false end
        end
        return result
    end

    local function providerKey(providerMod, kind, id)
        return table.concat({ providerMod.id, kind, id }, "|")
    end

    local function saveKey(kind, id)
        return "expanded_species." .. kind .. "." .. id
    end

    local function saveGet(providerMod, key, default)
        local save = providerMod and providerMod.save
        if save and type(save.get) == "function" then
            return save:get(key, default)
        end
        return default
    end

    local function saveSet(providerMod, key, value)
        local save = providerMod and providerMod.save
        if save and type(save.set) == "function" then
            save:set(key, value)
        end
    end

    local function providerActive(providerId)
        if type(providerId) ~= "string" or providerId == "" then return false end
        if type(mod.find) ~= "function" then return true end
        return mod.find(providerId) ~= nil
    end

    local function contentProfile(pokemon)
        local rows = {}
        for speciesId, definition in pairs(pokemon or {}) do
            local marker = markerFor(definition)
            if type(definition) == "table" and isCustomSpecies(definition) then
                rows[#rows + 1] = {
                    id = speciesId,
                    provider = marker and marker.provider or nil,
                }
            end
        end
        table.sort(rows, function(left, right)
            if left.id == right.id then
                return tostring(left.provider or "") < tostring(right.provider or "")
            end
            return left.id < right.id
        end)
        local signature = {}
        for _, row in ipairs(rows) do
            signature[#signature + 1] = tostring(row.provider or "?") .. ":" .. row.id
        end
        return {
            format = CHECKPOINT_PROFILE_FORMAT,
            framework = VERSION,
            species = rows,
            signature = table.concat(signature, "|"),
        }
    end

    local function compareContentProfiles(saved, current)
        local result = { ok = true, missing = {}, added = {}, changed = {} }
        if type(saved) ~= "table" or type(saved.species) ~= "table"
            or saved.format ~= CHECKPOINT_PROFILE_FORMAT then
            result.ok = false
            result.unknown = true
            result.expectedFormat = CHECKPOINT_PROFILE_FORMAT
            result.actualFormat = type(saved) == "table" and saved.format or nil
            return result
        end
        local old, now = {}, {}
        for _, row in ipairs(saved.species or {}) do
            if type(row) == "table" and type(row.id) == "string" then
                old[row.id] = row.provider or false
            end
        end
        for _, row in ipairs((current and current.species) or {}) do
            if type(row) == "table" and type(row.id) == "string" then
                now[row.id] = row.provider or false
            end
        end
        for speciesId, provider in pairs(old) do
            if now[speciesId] == nil then
                result.missing[#result.missing + 1] = {
                    id = speciesId, provider = provider or nil,
                }
            elseif now[speciesId] ~= provider then
                result.changed[#result.changed + 1] = {
                    id = speciesId, before = provider or nil,
                    current = now[speciesId] or nil,
                }
            end
        end
        for speciesId, provider in pairs(now) do
            if old[speciesId] == nil then
                result.added[#result.added + 1] = {
                    id = speciesId, provider = provider or nil,
                }
            end
        end
        local function sortRows(rows)
            table.sort(rows, function(left, right) return left.id < right.id end)
        end
        sortRows(result.missing)
        sortRows(result.added)
        sortRows(result.changed)
        result.ok = #result.missing == 0 and #result.changed == 0
        return result
    end

    -- Missing species cannot stay in Gen 2's ordinary party/box/Day-Care
    -- tables: several engine screens index data.pokemon[mon.species]
    -- directly. Keep the complete records in Expanded Species' own save
    -- bucket until the defining pack comes back. This is deliberately NOT a
    -- fifteenth PC box and is never exposed as an editable list.
    local function saveGuardian(save)
        if type(save) ~= "table" then return nil end
        save.modData = type(save.modData) == "table" and save.modData or {}
        -- SAVE_NAMESPACE, not mod.id: the guardian must survive whichever
        -- copy of this runtime is running (an embedded host has its own id)
        local bucket = save.modData[SAVE_NAMESPACE]
        if type(bucket) ~= "table" then
            bucket = {}
            save.modData[SAVE_NAMESPACE] = bucket
        end
        local guardian = bucket.saveGuardian
        if type(guardian) ~= "table" then
            guardian = {}
            bucket.saveGuardian = guardian
        end
        guardian.format = SAVE_GUARDIAN_FORMAT
        guardian.catalog = type(guardian.catalog) == "table" and guardian.catalog or {}
        guardian.missing = type(guardian.missing) == "table" and guardian.missing or {}
        guardian.nextSequence = math.max(1,
            math.floor(tonumber(guardian.nextSequence) or 1))
        return guardian
    end

    local function catalogLiveSpecies(guardian, pokemon)
        if not guardian or type(pokemon) ~= "table" then return end
        for speciesId, definition in pairs(pokemon) do
            if type(speciesId) == "string" and type(definition) == "table"
                and isCustomSpecies(definition) then
                local marker = markerFor(definition) or {}
                guardian.catalog[speciesId] = {
                    species = speciesId,
                    provider = marker.provider,
                    name = definition.name or speciesId,
                    frameworkApi = marker.api or API_VERSION,
                }
            end
        end
    end

    local function stampOwnedMon(mon, pokemon, catalog)
        if type(mon) ~= "table" or type(mon.species) ~= "string" then return end
        local definition = pokemon and pokemon[mon.species]
        if not (definition and isCustomSpecies(definition)) then return end
        local row = catalog and catalog[mon.species] or {}
        local marker = type(mon.expandedSpecies) == "table"
            and mon.expandedSpecies or {}
        marker.api = API_VERSION
        marker.species = mon.species
        marker.provider = row and row.provider
            or (markerFor(definition) or {}).provider
        mon.expandedSpecies = marker
    end

    -- 0.9.0 (REQUESTS 2485): a saved mon keeps the types it was made with
    -- (src/battle/gen2/Mon.lua copies def.types; Modern-Battles' Fairy.refresh
    -- exists for the same reason). Six catalog species landed with pre-Fairy
    -- types and now carry their real ones, so bring a saved mon up to its
    -- species' Fairy typing. Only ever ADDS Fairy, only for a mod-added
    -- species, only with no form; stats, moves and DVs are untouched.
    local function refreshFairyTypes(mon, pokemon)
        if type(mon) ~= "table" or type(mon.species) ~= "string" then return end
        if mon.expandedForm ~= nil then return end
        local definition = pokemon and pokemon[mon.species]
        if not (definition and isCustomSpecies(definition)
                and type(definition.types) == "table") then return end
        local wantsFairy, hasFairy = false, false
        for _, typeId in ipairs(definition.types) do
            if typeId == "FAIRY" then wantsFairy = true end
        end
        for _, typeId in ipairs(type(mon.types) == "table" and mon.types or {}) do
            if typeId == "FAIRY" then hasFairy = true end
        end
        if not wantsFairy or hasFairy then return end
        mon.types = {}
        for i, typeId in ipairs(definition.types) do mon.types[i] = typeId end
    end

    -- 0.10.2 (REQUESTS 2551): catalog 2026-12-12.29 put 37 species on their real curves
    -- (Erratic, Fluctuating). A saved mon keeps its experience total, which on the new curve can
    -- name another level. Keep the level the player saw and set experience to that level's floor
    -- (Gen 2 mon.experience, Gen 1 mon.exp). Only a mod-added species, never an egg, only when the
    -- total does not fit the level; level, stats, moves and DVs are untouched.
    local function settleExperience(mon, data)
        if type(mon) ~= "table" or type(mon.species) ~= "string" then return end
        if mon.isEgg or mon.species == "EGG" then return end
        local definition = data and type(data.pokemon) == "table" and data.pokemon[mon.species]
        if not (definition and isCustomSpecies(definition)) then return end
        local record = type(data.growth_rates) == "table" and data.growth_rates[definition.growthRate]
        if not (type(record) == "table" and type(record.expForLevel) == "function") then return end
        local level = tonumber(mon.level)
        if not level or level < 1 or level > 100 or level % 1 ~= 0 then return end
        local field = (mon.experience ~= nil and "experience") or (mon.exp ~= nil and "exp") or nil
        if not field then return end
        local total = tonumber(mon[field]) or 0
        local floor = math.max(0, math.floor(record.expForLevel(level) or 0))
        if level == 100 then
            if total == floor then return end
        else
            local nextFloor = math.max(0, math.floor(record.expForLevel(level + 1) or 0))
            if total >= floor and total < nextFloor then return end
        end
        mon[field] = floor
    end

    -- 0.10.3 (REQUESTS 2551; developer via the Desk 2026-12-12, key base-exp-2551: "Newer games' numbers"):
    -- 74 catalog species give more base experience in the current games than a byte holds. The
    -- registration schema caps baseExp at 255 (engine src/mods/Schemas.lua R.pokemon), so a definition
    -- registers 255 and carries the real number as baseExpFull. Once the merge is done, the merged
    -- species takes baseExpFull. The experience formulas read baseExp with no byte limit (Gen 2
    -- src/battle/gen2/Mon.lua experienceGain, Gen 1 src/battle/Experience.lua gainFor). Only a
    -- mod-added species, only an integer above its baseExp; idempotent.
    local function applyFullBaseExp(data)
        local pokemon = data and data.pokemon
        if type(pokemon) ~= "table" then return 0 end
        local applied = 0
        for _, definition in pairs(pokemon) do
            if type(definition) == "table" and isCustomSpecies(definition) then
                local full = definition.baseExpFull
                if type(full) == "number" and full % 1 == 0 and full > (tonumber(definition.baseExp) or 0) then
                    definition.baseExp = full
                    applied = applied + 1
                end
            end
        end
        return applied
    end

    local function eachActiveSaveMon(save, fn)
        if type(save) ~= "table" or type(fn) ~= "function" then return end
        for index, mon in ipairs(save.party or {}) do
            fn(mon, { kind = "party", index = index })
        end
        for boxIndex = 1, boxCount() do
            local box = save.boxes and save.boxes[boxIndex]
            if type(box) == "table" then
                for index, mon in ipairs(box) do
                    fn(mon, { kind = "box", box = boxIndex, index = index })
                end
            end
        end
        local dayCare = save.dayCare
        if type(dayCare) == "table" then
            if dayCare.man and dayCare.man.mon then
                fn(dayCare.man.mon, { kind = "dayCare", side = "man" })
            end
            if dayCare.lady and dayCare.lady.mon then
                fn(dayCare.lady.mon, { kind = "dayCare", side = "lady" })
            end
            if dayCare.egg then fn(dayCare.egg, { kind = "dayCare", side = "egg" }) end
        end
        if save.daycare and save.daycare.mon then
            fn(save.daycare.mon, { kind = "legacyDayCare" })
        end
        local contest = save.bugContest
        if type(contest) == "table" then
            for index, mon in ipairs(contest.stash or {}) do
                fn(mon, { kind = "bugContestStash", index = index })
            end
            if contest.caught then
                fn(contest.caught, { kind = "bugContestCaught" })
            end
        end
    end

    local function partyMail(save)
        save.mail = type(save.mail) == "table" and save.mail or {}
        save.mail.party = type(save.mail.party) == "table" and save.mail.party or {}
        return save.mail.party
    end

    local function removePartyMail(save, index)
        local rows = partyMail(save)
        local removed = rows[index]
        for slot = index, PARTY_SIZE - 1 do rows[slot] = rows[slot + 1] end
        rows[PARTY_SIZE] = nil
        return removed
    end

    -- REQUESTS 1290 / 1354 (0.8.9): the party is PARKED while a contest holds the real team elsewhere:
    -- Kanto Contests' save.kcPartyStash (CONTRACTS "party-parked"; readers never write it) or the
    -- engine's Bug-Catching Contest stash (BugContest.dropOffMons moves party 2-6 into
    -- save.bugContest.stash; returnMons appends them back). A party restore into the masked one-mon
    -- party made seven on return and the next save trimmed one, or was overwritten by Kanto's own
    -- restore: the Pokemon was lost. While parked, party entries stay hidden and the masked party is
    -- not scanned; the next pass after the team comes home restores them exactly.
    local function partyParked(save)
        if type(save) ~= "table" then return false end
        if type(save.kcPartyStash) == "table" then return true end
        local contest = save.bugContest
        return type(contest) == "table" and type(contest.stash) == "table"
    end

    local function insertPartyMail(save, index, entry)
        -- Gemini 0.8.8 low: Gen 1 has no party mail; never create save.mail there.
        if not isGen2() then return end
        local rows = partyMail(save)
        for slot = PARTY_SIZE, index + 1, -1 do
            rows[slot] = rows[slot - 1]
        end
        rows[index] = entry
    end

    local function missingDefinition(mon, pokemon)
        return type(mon) == "table" and type(mon.species) == "string"
            and mon.species ~= "EGG" and not (pokemon and pokemon[mon.species])
    end

    local function quarantineEntry(guardian, mon, source, mail)
        local catalog = guardian.catalog[mon.species] or {}
        local monMarker = type(mon.expandedSpecies) == "table"
            and mon.expandedSpecies or {}
        local entry = {
            sequence = guardian.nextSequence,
            species = mon.species,
            provider = catalog.provider or monMarker.provider,
            name = mon.nickname or mon.name or catalog.name or mon.species,
            mon = mon,
            source = copy(source),
        }
        if mail ~= nil then entry.mail = mail end
        guardian.nextSequence = guardian.nextSequence + 1
        guardian.missing[#guardian.missing + 1] = entry
        return entry
    end

    -- REQUESTS 860 / 898: an indexed source (party, a box, the bug-contest stash) stores its index in the
    -- FULL frame: the list as it would be with every hidden mon of that container still in it. So two
    -- packs hidden in the same load or in separate loads both come back in their original order:
    -- restoreAvailable inserts each at its full index minus the hidden entries still ahead of it.
    local function containerKey(source)
        if type(source) ~= "table" then return nil end
        if source.kind == "party" then return "party" end
        if source.kind == "box" then return "box:" .. tostring(source.box) end
        if source.kind == "bugContestStash" then return "stash" end
        return nil
    end

    -- fullIndexOf[p] for p = 1..count live slots, skipping the full-frame indices already hidden
    local function fullFrame(guardian, key, count)
        local hidden = {}
        for _, entry in ipairs(guardian.missing or {}) do
            local source = type(entry) == "table" and entry.source
            if containerKey(source) == key and tonumber(source.index) then
                hidden[math.floor(tonumber(source.index))] = true
            end
        end
        local out, f = {}, 1
        for p = 1, count do
            while hidden[f] do f = f + 1 end
            out[p] = f
            f = f + 1
        end
        return out
    end

    local function quarantineMissing(save, pokemon, guardian)
        local moved = 0
        save.party = type(save.party) == "table" and save.party or {}
        local partyFull = fullFrame(guardian, "party", #save.party)
        local partyFirst = partyParked(save) and 0 or #save.party
        for index = partyFirst, 1, -1 do
            local mon = save.party[index]
            if missingDefinition(mon, pokemon) then
                local mail = isGen2() and partyMail(save)[index] or nil
                table.remove(save.party, index)
                if isGen2() then removePartyMail(save, index) end
                quarantineEntry(guardian, mon,
                    { kind = "party", index = partyFull[index] }, mail)
                moved = moved + 1
            end
        end

        local boxes = saveBoxes(save, false) or {}
        for boxIndex = 1, boxCount() do
            local box = boxes[boxIndex]
            if type(box) == "table" then
                local boxFull = fullFrame(guardian, "box:" .. tostring(boxIndex), #box)
                for index = #box, 1, -1 do
                    local mon = box[index]
                    if missingDefinition(mon, pokemon) then
                        table.remove(box, index)
                        quarantineEntry(guardian, mon,
                            { kind = "box", box = boxIndex, index = boxFull[index] })
                        moved = moved + 1
                    end
                end
            end
        end

        local dayCare = save.dayCare
        if type(dayCare) == "table" then
            for _, side in ipairs({ "man", "lady" }) do
                local slot = dayCare[side]
                if type(slot) == "table" and missingDefinition(slot.mon, pokemon) then
                    local mon = slot.mon
                    slot.mon = nil
                    local entry = quarantineEntry(guardian, mon,
                        { kind = "dayCare", side = side })
                    -- REQUESTS 1385 (Gemini, 0.8.9): a parent leaving stops the egg countdown, as
                    -- the engine's own withdraw does (Breeding.lua:899); otherwise dayCareStep
                    -- runs with one nil parent and can set hasEgg with no egg.
                    entry.dayCareCompatible = dayCare.compatible == true or nil
                    dayCare.compatible = false
                    moved = moved + 1
                end
            end
            if missingDefinition(dayCare.egg, pokemon) then
                local mon = dayCare.egg
                dayCare.egg = nil
                local entry = quarantineEntry(guardian, mon,
                    { kind = "dayCare", side = "egg" })
                -- REQUESTS 1383 / 1385 (0.8.9): hasEgg is what puts the Day-Care Man outside on
                -- Route 34 (ENGINE_DAY_CARE_MAN_HAS_EGG). Clearing only the egg left him offering
                -- one, then refusing it as "no room". The flags travel with the egg.
                entry.dayCareHasEgg = dayCare.hasEgg == true or nil
                entry.dayCareCompatible = entry.dayCareCompatible
                    or (dayCare.compatible == true or nil)
                dayCare.hasEgg = false
                dayCare.compatible = false
                moved = moved + 1
            end
        end

        if type(save.daycare) == "table"
            and missingDefinition(save.daycare.mon, pokemon) then
            local mon = save.daycare.mon
            -- REQUESTS 1383 (ChatGPT 0.8.8 high, 0.8.9): the walking EXP is banked BESIDE the mon
            -- (daycare.steps, story2.lua:1028) with the fee baseline (depositLevel). Depositing
            -- another Pokemon replaces the whole table, so the companions travel with the entry.
            local fields = {}
            for key, value in pairs(save.daycare) do
                if key ~= "mon" then fields[key] = copy(value) end
            end
            save.daycare.mon = nil
            local entry = quarantineEntry(guardian, mon, { kind = "legacyDayCare" })
            entry.daycareFields = fields
            moved = moved + 1
        end

        local contest = save.bugContest
        if type(contest) == "table" then
            local stash = contest.stash
            if type(stash) == "table" then
                local stashFull = fullFrame(guardian, "stash", #stash)
                for index = #stash, 1, -1 do
                    local mon = stash[index]
                    if missingDefinition(mon, pokemon) then
                        -- REQUESTS 1354 finding 3 (0.8.9): the engine leaves save.mail.party keyed by
                        -- the ORIGINAL slot while party 2-6 sit in the stash, so stash[i]'s letter is
                        -- mail.party[i + 1]. Take it with the mon and close the gap, as the party
                        -- path does; otherwise a vanilla Pokemon later opens the hidden one's letter.
                        local mail = isGen2() and partyMail(save)[index + 1] or nil
                        table.remove(stash, index)
                        if isGen2() then removePartyMail(save, index + 1) end
                        local entry = quarantineEntry(guardian, mon,
                            { kind = "bugContestStash", index = stashFull[index] }, mail)
                        entry.stashMail = isGen2() or nil
                        moved = moved + 1
                    end
                end
            end
            if missingDefinition(contest.caught, pokemon) then
                local mon = contest.caught
                contest.caught = nil
                quarantineEntry(guardian, mon, { kind = "bugContestCaught" })
                moved = moved + 1
            end
        end
        return moved
    end

    local function insertAt(items, index, value)
        index = math.max(1, math.min(math.floor(tonumber(index) or (#items + 1)),
            #items + 1))
        table.insert(items, index, value)
        return index
    end

    local function restoreExact(save, entry)
        local source = entry.source or {}
        local mon = entry.mon
        if source.kind == "party" then
            if partyParked(save) then return false end
            save.party = type(save.party) == "table" and save.party or {}
            if #save.party >= PARTY_SIZE then return false end
            local index = insertAt(save.party, source.index, mon)
            insertPartyMail(save, index, entry.mail)
            return true
        elseif source.kind == "box" then
            local boxIndex = math.floor(tonumber(source.box) or 0)
            if boxIndex < 1 or boxIndex > boxCount() then return false end
            local boxes = saveBoxes(save, true)
            local box = boxes[boxIndex]
            if type(box) ~= "table" then
                box = {}
                boxes[boxIndex] = box
            end
            if #box >= MONS_PER_BOX then return false end
            insertAt(box, source.index, mon)
            return true
        elseif source.kind == "dayCare" then
            save.dayCare = type(save.dayCare) == "table" and save.dayCare or {}
            local dc = save.dayCare
            local function bothParents()
                return type(dc.man) == "table" and dc.man.mon ~= nil
                    and type(dc.lady) == "table" and dc.lady.mon ~= nil
            end
            if source.side == "egg" then
                if dc.egg ~= nil or dc.hasEgg == true then return false end
                dc.egg = mon
                if entry.dayCareHasEgg then dc.hasEgg = true end
                if entry.dayCareCompatible and not entry.dayCareHasEgg and bothParents() then
                    dc.compatible = true
                end
                return true
            end
            if source.side ~= "man" and source.side ~= "lady" then return false end
            dc[source.side] = type(dc[source.side]) == "table" and dc[source.side] or {}
            if dc[source.side].mon ~= nil then return false end
            dc[source.side].mon = mon
            -- The countdown resumes only with the pair whole again and its pre-built egg (if any)
            -- still waiting; a ready egg (hasEgg) means the countdown had already finished.
            if entry.dayCareCompatible and bothParents() and dc.egg ~= nil
                and dc.hasEgg ~= true then
                dc.compatible = true
            end
            return true
        elseif source.kind == "legacyDayCare" then
            save.daycare = type(save.daycare) == "table" and save.daycare or {}
            if save.daycare.mon ~= nil then return false end
            if type(entry.daycareFields) == "table" then
                for key, value in pairs(entry.daycareFields) do
                    save.daycare[key] = copy(value)
                end
            end
            save.daycare.mon = mon
            return true
        elseif source.kind == "bugContestStash" then
            if type(save.bugContest) ~= "table" or save.bugContest.active ~= true then
                return false
            end
            -- No stash means the team is already home (returnMons ran): a stash entry then
            -- falls back instead of being stranded in a list the engine will never return.
            if type(save.bugContest.stash) ~= "table" then return false end
            local live = type(save.party) == "table" and #save.party or 0
            if live + #save.bugContest.stash >= PARTY_SIZE then return false end
            local at = insertAt(save.bugContest.stash, source.index, mon)
            if entry.stashMail then insertPartyMail(save, at + 1, entry.mail) end
            return true
        elseif source.kind == "bugContestCaught" then
            if type(save.bugContest) ~= "table" or save.bugContest.active ~= true then
                return false
            end
            if save.bugContest.caught ~= nil then return false end
            save.bugContest.caught = mon
            return true
        end
        return false
    end

    local function restoreFallback(save, entry)
        -- Party MAIL has no legal box representation. Keep such a mon in the
        -- hidden store until a party slot is free rather than detach its letter.
        local source = type(entry.source) == "table" and entry.source or {}
        if entry.mail ~= nil or source.kind == "party" then
            -- A hidden PARTY member waits for a party slot while the party is parked (see
            -- partyParked); it never falls back to a box just because a contest masked the team.
            if partyParked(save) then return false end
        end
        if entry.mail ~= nil then
            save.party = type(save.party) == "table" and save.party or {}
            if #save.party >= PARTY_SIZE then return false end
            local index = #save.party + 1
            save.party[index] = entry.mon
            insertPartyMail(save, index, entry.mail)
            return true
        end
        local boxes = saveBoxes(save, true)
        for boxIndex = 1, boxCount() do
            local box = boxes[boxIndex]
            if type(box) ~= "table" then
                box = {}
                boxes[boxIndex] = box
            end
            if #box < MONS_PER_BOX then
                box[#box + 1] = entry.mon
                return true
            end
        end
        return false
    end

    local function restoreAvailable(save, pokemon, guardian)
        local restored = 0
        local remaining = {}
        -- REQUESTS 860 / 898: indexed entries go back in ascending FULL-frame index per container (see
        -- containerKey), each at its index minus the entries of that container still hidden ahead of it;
        -- that reproduces the original order however many loads hid them. Others keep sequence order.
        -- REQUESTS 1128: the key is TOTAL (a strict weak order). 0.8.5 compared index only when both
        -- entries had one and fell back to sequence otherwise, which cycles (party2/seq1 < daycare/seq2
        -- < party1/seq3 < party2), and it compared indices across different containers. Now: indexed
        -- entries first, grouped by container key, then index, then sequence, then list position.
        local decorated = {}
        for position, entry in ipairs(guardian.missing) do
            local source = type(entry) == "table" and entry.source
            local key = containerKey(source)
            local index = key and tonumber(source.index) or nil
            local sequence = type(entry) == "table" and tonumber(entry.sequence) or 0
            decorated[position] = { entry = entry, indexed = index and 0 or 1,
                key = index and key or "", index = index or 0, sequence = sequence or 0,
                position = position }
        end
        table.sort(decorated, function(left, right)
            if left.indexed ~= right.indexed then return left.indexed < right.indexed end
            if left.key ~= right.key then return left.key < right.key end
            if left.index ~= right.index then return left.index < right.index end
            if left.sequence ~= right.sequence then return left.sequence < right.sequence end
            return left.position < right.position
        end)
        for position, row in ipairs(decorated) do guardian.missing[position] = row.entry end
        -- REQUESTS 2428 (0.8.9): EXACT restores for every held mon first, fallbacks only after. 0.8.6-0.8.8
        -- fell back immediately, so A (Box 1 full) could take the last slot of Box 2 that B was about
        -- to return to exactly. An entry that misses its exact slot is absent from its container
        -- either way, so it counts in heldAhead for the indices behind it in that container.
        local heldAhead = {}   -- container key -> count of its entries not back in place so far
        local missedExact = {}
        for _, entry in ipairs(guardian.missing) do
            local mon = type(entry) == "table" and entry.mon
            local speciesId = mon and mon.species
                or (type(entry) == "table" and entry.species)
            local key = type(entry) == "table" and containerKey(entry.source)
            local attempt = entry
            if key and tonumber(entry.source.index) then
                attempt = setmetatable({ source = copy(entry.source) }, { __index = entry })
                attempt.source.index = math.floor(tonumber(entry.source.index)) - (heldAhead[key] or 0)
            end
            local available = type(mon) == "table" and pokemon and pokemon[speciesId]
            if available and restoreExact(save, attempt) then
                restored = restored + 1
            else
                if available then missedExact[entry] = true end
                remaining[#remaining + 1] = entry
                if key then heldAhead[key] = (heldAhead[key] or 0) + 1 end
            end
        end
        local still = {}
        for _, entry in ipairs(remaining) do
            if missedExact[entry] and restoreFallback(save, entry) then
                restored = restored + 1
            else
                still[#still + 1] = entry
            end
        end
        remaining = still
        guardian.missing = remaining
        return restored
    end

    -- 0.11.0 (REQUESTS 2967; Credits & Art Checker ruling on row 2962): three species were registered
    -- under private ids before the catalog had one identity for them. When the private id is no longer
    -- registered and the catalog one is, a saved Pokemon of the private id becomes the catalog species,
    -- everything else on it kept. It runs before the guardian would hold the Pokemon aside, and also on
    -- Pokemon already held aside, which then come back in restoreAvailable. While the owner mod still
    -- registers its private id, nothing is touched (its own quests may read that id).
    local LEGACY_SPECIES = {
        PR_TOGEKISS = "TOGEKISS",      -- Pokedex Research species_support.lua (row 2964)
        KC_MISMAGIUS = "MISMAGIUS",    -- Kanto Contests dusk_species.lua (row 2963)
        KC_HONCHKROW = "HONCHKROW",    -- Kanto Contests dusk_species.lua (row 2963)
    }
    local function renameLegacySpecies(save, pokemon, guardian)
        local renamed = 0
        local function target(species)
            local to = LEGACY_SPECIES[species]
            if to and pokemon[to] and not pokemon[species] then return to end
            return nil
        end
        local function fix(mon)
            local to = type(mon) == "table" and target(mon.species)
            if not to then return end
            mon.species = to
            renamed = renamed + 1
        end
        eachActiveSaveMon(save, fix)
        for _, entry in ipairs(guardian.missing or {}) do
            if type(entry) == "table" and type(entry.mon) == "table" then
                local to = target(entry.mon.species)
                if to then
                    entry.mon.species = to
                    entry.species = to
                    renamed = renamed + 1
                end
            end
        end
        local dex = type(save.pokedex) == "table" and save.pokedex or nil
        if dex then
            for from in pairs(LEGACY_SPECIES) do
                local to = target(from)
                if to then
                    for _, key in ipairs({ "seen", "caught", "owned" }) do
                        local flags = dex[key]
                        if type(flags) == "table" and flags[from] then flags[to] = true end
                    end
                end
            end
        end
        return renamed
    end
    API.renameLegacySpecies = function(save, game)
        local pokemon = game and game.data and game.data.pokemon
        if type(save) ~= "table" or type(pokemon) ~= "table" then return 0 end
        return renameLegacySpecies(save, pokemon, saveGuardian(save))
    end

    local function guardianPass(save, game)
        local pokemon = game and game.data and game.data.pokemon
        if type(save) ~= "table" or type(pokemon) ~= "table" then
            return { quarantined = 0, restored = 0, remaining = 0,
                compatibility = { ok = true, unknown = true,
                    missing = {}, added = {}, changed = {} } }
        end
        local guardian = saveGuardian(save)
        local currentProfile = contentProfile(pokemon)
        local compatibility = compareContentProfiles(guardian.profile, currentProfile)
        catalogLiveSpecies(guardian, pokemon)
        renameLegacySpecies(save, pokemon, guardian)
        -- 0.8.9 (ChatGPT 0.8.6/0.8.8 medium): hide first, then restore. Restoring first saw a party
        -- still full of a member whose pack was just switched off, boxed the returning member and
        -- dropped its entry, and only then hid the other: five in the party, the returner in the
        -- PC for good. fullFrame counts every hidden entry, so the indices are the same either way.
        local quarantined = quarantineMissing(save, pokemon, guardian)
        local restored = restoreAvailable(save, pokemon, guardian)
        eachActiveSaveMon(save, function(mon)
            stampOwnedMon(mon, pokemon, guardian.catalog)
            refreshFairyTypes(mon, pokemon)
            settleExperience(mon, game.data)
        end)
        guardian.profile = currentProfile
        return {
            quarantined = quarantined,
            restored = restored,
            remaining = #guardian.missing,
            compatibility = compatibility,
        }
    end

    local function requireGen2(path)
        local ok, result = pcall(require, path)
        assert(ok, "Expanded Species: Gen 2 runtime module unavailable: "
            .. path .. " (" .. tostring(result) .. ")")
        return result
    end

    local function liveGame()
        return state.activeGame or mod.game
    end

    local function liveWorld()
        local game = liveGame()
        return game and game.world
    end

    local function shinyDvs(wanted)
        return wanted and copy(SHINY_DVS) or nil
    end

    local function formDefinition(speciesId, formId, data)
        if type(formId) ~= "string" or formId == "" then return nil end
        local game = liveGame()
        local pokemon = data and data.pokemon
            or (game and game.data and game.data.pokemon)
        local definition = pokemon and pokemon[speciesId]
        local marker = markerFor(definition)
        return marker and type(marker.forms) == "table" and marker.forms[formId]
            or nil
    end

    local function formSelection(data, speciesId, mon)
        local definition = data and data.pokemon and data.pokemon[speciesId]
        local marker = markerFor(definition)
        if not (marker and type(marker.forms) == "table") then return nil end
        local formId = type(mon) == "table" and mon.expandedForm or nil
        formId = formId or marker.defaultForm
        local form = formId and marker.forms[formId] or nil
        if type(form) ~= "table" then return nil end
        return form, formId, definition
    end

    local function setMonForm(mon, formId)
        assert(type(mon) == "table" and type(mon.species) == "string",
            "Expanded Species: setForm needs a Pokemon record")
        if formId == nil or formId == false or formId == "" then
            mon.expandedForm = nil
            return mon
        end
        assert(type(formId) == "string",
            "Expanded Species: form id must be a string")
        assert(formDefinition(mon.species, formId),
            ("Expanded Species: unknown form %s for %s")
                :format(formId, mon.species))
        mon.expandedForm = formId
        return mon
    end

    local function formBridgeActive()
        if type(mod.find) ~= "function" then return true end
        return mod.find(mod.id) ~= nil
    end

    local function screenData(screen)
        if type(screen) ~= "table" then return nil end
        return screen.data or (screen.game and screen.game.data) or nil
    end

    local function resolvedFormSprite(data, speciesId, side, mon, kind)
        local form = formSelection(data, speciesId, mon)
        if not form then return nil, false end
        local ok, Sprites = pcall(require, "src.pokemon.Sprites")
        if not ok or type(Sprites) ~= "table" or type(Sprites.path) ~= "function" then
            return nil, false
        end
        local path = Sprites.path(data, speciesId, side, {
            mon = mon,
            kind = kind,
        })
        if type(path) ~= "string" or path == "" then return nil, false end
        return path, true
    end

    local function formUsesTrueColor(data, speciesId, mon)
        local form, _, definition = formSelection(data, speciesId, mon)
        if not form then return false end
        if form.trueColor ~= nil then return form.trueColor == true end
        return definition and definition.trueColor == true or false
    end

    local function withSpeciesPath(data, speciesId, side, path, callback)
        local definition = data and data.pokemon and data.pokemon[speciesId]
        if not definition then return callback() end
        local field = side == "back" and "spriteBack" or "spriteFront"
        local previous = definition[field]
        definition[field] = path
        local ok, first, second, third = pcall(callback)
        definition[field] = previous
        if not ok then error(first, 0) end
        return first, second, third
    end

    local function withoutScreenPalettes(screen, callback, clearDexPalette)
        local previous = screen.palettes
        local gfx = clearDexPalette and screen.gfx or nil
        local question = gfx and gfx.questionMarkPalette
        screen.palettes = nil
        if gfx then gfx.questionMarkPalette = nil end
        local ok, first, second, third = pcall(callback)
        screen.palettes = previous
        if gfx then gfx.questionMarkPalette = question end
        if not ok then error(first, 0) end
        return first, second, third
    end

    local function bridgeError(key, message)
        state.formBridge.errors[key] = message
        mod.log:warn("Expanded Species form bridge: %s", message)
    end

    local function patchBridgeMethod(moduleName, methodName, key, build)
        local ok, module = pcall(require, moduleName)
        if not ok or type(module) ~= "table" then
            bridgeError(key, "could not load " .. moduleName .. ": "
                .. tostring(module))
            return false
        end
        module._expandedSpeciesFormOriginals =
            module._expandedSpeciesFormOriginals or {}
        local originals = module._expandedSpeciesFormOriginals
        if originals[methodName] == nil then originals[methodName] = module[methodName] end
        local original = originals[methodName]
        if type(original) ~= "function" then
            bridgeError(key, moduleName .. "." .. methodName .. " is unavailable")
            return false
        end
        module[methodName] = build(original, module)
        state.formBridge.adapters[key] = true
        state.formBridge.errors[key] = nil
        return true
    end

    local function installFormBridge()
        state.formBridge.adapters = {}
        state.formBridge.errors = {}

        patchBridgeMethod("src.ui.gen2.BoxMenu", "picFor", "pc.sprite",
            function(original)
                return function(screen, mon)
                    if not formBridgeActive() then return original(screen, mon) end
                    local data = screenData(screen)
                    local speciesId = mon and mon.species
                    local path, handled = resolvedFormSprite(data, speciesId,
                        "front", mon, "pc")
                    if not handled then return original(screen, mon) end
                    return withSpeciesPath(data, speciesId, "front", path,
                        function() return original(screen, mon) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.BoxMenu", "drawPic", "pc.trueColor",
            function(original)
                return function(screen, mon)
                    local data = screenData(screen)
                    if not formBridgeActive()
                        or not formUsesTrueColor(data, mon and mon.species, mon) then
                        return original(screen, mon)
                    end
                    return withoutScreenPalettes(screen,
                        function() return original(screen, mon) end)
                end
            end)

        patchBridgeMethod("src.ui.gen2.SummaryMenu", "picFor", "summary.sprite",
            function(original)
                return function(screen, mon)
                    if not formBridgeActive() then return original(screen, mon) end
                    local data = screenData(screen)
                    local speciesId = mon and mon.species
                    local path, handled = resolvedFormSprite(data, speciesId,
                        "front", mon, "summary")
                    if not handled then return original(screen, mon) end
                    return withSpeciesPath(data, speciesId, "front", path,
                        function() return original(screen, mon) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.SummaryMenu", "drawPic",
            "summary.trueColor", function(original)
                return function(screen)
                    local mon = screen.mon
                    local data = screenData(screen)
                    if not formBridgeActive()
                        or not formUsesTrueColor(data, mon and mon.species, mon) then
                        return original(screen)
                    end
                    return withoutScreenPalettes(screen,
                        function() return original(screen) end)
                end
            end)

        patchBridgeMethod("src.ui.gen2.PokedexMenu", "picFor", "pokedex.sprite",
            function(original)
                return function(screen, speciesId)
                    if not formBridgeActive() then return original(screen, speciesId) end
                    local data = screenData(screen)
                    local path, handled = resolvedFormSprite(data, speciesId,
                        "front", nil, "dex")
                    if not handled then return original(screen, speciesId) end
                    return withSpeciesPath(data, speciesId, "front", path,
                        function() return original(screen, speciesId) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.PokedexMenu", "drawPic",
            "pokedex.trueColor", function(original)
                return function(screen, row, tx, ty, ownColors)
                    local data = screenData(screen)
                    local speciesId = row and row.seen and row.species or nil
                    if not formBridgeActive()
                        or not formUsesTrueColor(data, speciesId, nil) then
                        return original(screen, row, tx, ty, ownColors)
                    end
                    return withoutScreenPalettes(screen, function()
                        return original(screen, row, tx, ty, ownColors)
                    end, true)
                end
            end)

        patchBridgeMethod("src.ui.gen2.EvolutionAnim", "pic", "evolution.sprite",
            function(original)
                return function(screen, speciesId)
                    if not formBridgeActive() then return original(screen, speciesId) end
                    local data = screenData(screen)
                    local path, handled = resolvedFormSprite(data, speciesId,
                        "front", screen.mon, "evolution")
                    if not handled then return original(screen, speciesId) end
                    return withSpeciesPath(data, speciesId, "front", path,
                        function() return original(screen, speciesId) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.EvolutionAnim", "picColors",
            "evolution.trueColor", function(original)
                return function(screen, speciesId)
                    if formBridgeActive() and not screen.blackout
                        and formUsesTrueColor(screenData(screen), speciesId, screen.mon) then
                        return nil
                    end
                    return original(screen, speciesId)
                end
            end)

        patchBridgeMethod("src.core.gen2.TradeAnim", "records", "trade.records",
            function(original)
                return function(data, save, row, given, received)
                    local give, get = original(data, save, row, given, received)
                    if formBridgeActive() then
                        if give and given then give.expandedForm = given.expandedForm end
                        if get and received then get.expandedForm = received.expandedForm end
                    end
                    return give, get
                end
            end)
        -- REQUESTS 1290 (Checker-confirmed) / ChatGPT 0.8.6 highs (0.8.9), Expanded Species' OWN trade
        -- rows only (row.expandedSpeciesTrade): (1) a Pokemon another mod has lent (contract
        -- shadow-opening-on-loan: mon.onLoanFrom) is not ours to trade away: answer WRONG, as for
        -- the wrong species; (2) TradeMenu:chose marks the trade done BEFORE NpcTrade.perform
        -- builds the reward, so a reward species whose pack is off saved a finished trade that
        -- paid nothing: answer CANCEL before the flag is written.
        patchBridgeMethod("src.core.gen2.NpcTrade", "check", "trade.guard",
            function(original, NpcTrade)
                return function(row, mon, ...)
                    local refusal = original(row, mon, ...)
                    if refusal ~= nil or type(row) ~= "table"
                        or not row.expandedSpeciesTrade then
                        return refusal
                    end
                    if type(mon) == "table" and mon.onLoanFrom ~= nil then
                        return NpcTrade.DIALOG_WRONG
                    end
                    local game = liveGame()
                    local pokemon = game and game.data and game.data.pokemon
                    if type(pokemon) == "table" and pokemon[row.get] == nil then
                        return NpcTrade.DIALOG_CANCEL
                    end
                    return refusal
                end
            end)
        patchBridgeMethod("src.core.gen2.NpcTrade", "perform", "trade.receivedForm",
            function(original)
                return function(data, save, row, index)
                    local given, received = original(data, save, row, index)
                    local formId = row and row.expandedSpeciesForm
                    if formBridgeActive() and received and formId then
                        if formDefinition(received.species, formId, data) then
                            received.expandedForm = formId
                        else
                            mod.log:warn("Expanded Species: trade form %s is unavailable for %s",
                                tostring(formId), tostring(received.species))
                        end
                    end
                    return given, received
                end
            end)
        patchBridgeMethod("src.ui.gen2.TradeAnim", "pic", "trade.sprite",
            function(original)
                return function(screen, record)
                    if not formBridgeActive() then return original(screen, record) end
                    local speciesId = record and record.species
                    local data = screenData(screen)
                    local path, handled = resolvedFormSprite(data, speciesId,
                        "front", record, "trade")
                    if not handled then return original(screen, record) end
                    return withSpeciesPath(data, speciesId, "front", path,
                        function() return original(screen, record) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.TradeAnim", "drawPic", "trade.trueColor",
            function(original)
                return function(screen, record, offset)
                    if not formBridgeActive()
                        or not formUsesTrueColor(screenData(screen),
                            record and record.species, record) then
                        return original(screen, record, offset)
                    end
                    return withoutScreenPalettes(screen,
                        function() return original(screen, record, offset) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.TradeAnim", "drawIcon", "trade.icon",
            function(original)
                return function(screen, record, x, y)
                    if not formBridgeActive() then return original(screen, record, x, y) end
                    local data = screenData(screen)
                    local form = formSelection(data, record and record.species, record)
                    if not (form and type(form.icon) == "string" and form.icon ~= "") then
                        return original(screen, record, x, y)
                    end
                    local icons = data and data.gen2Icons
                    local iconId = icons and icons.species and icons.species[record.species]
                    local entry = iconId and icons.icons and icons.icons[iconId]
                    if not entry then return original(screen, record, x, y) end
                    local ok, Sprites = pcall(require, "src.pokemon.Sprites")
                    local path = ok and Sprites and type(Sprites.iconPath) == "function"
                        and Sprites.iconPath(data, record, entry.image, { name = record.name })
                        or nil
                    if type(path) ~= "string" or path == "" then
                        return original(screen, record, x, y)
                    end
                    local previousImage = entry.image
                    local previousPalettes = screen.palettes
                    entry.image = path
                    if formUsesTrueColor(data, record.species, record) then
                        screen.palettes = nil
                    end
                    local callOk, first, second = pcall(original, screen, record, x, y)
                    entry.image = previousImage
                    screen.palettes = previousPalettes
                    if not callOk then error(first, 0) end
                    return first, second
                end
            end)

        patchBridgeMethod("src.core.gen2.HallOfFame", "buildParty", "hof.records",
            function(original, HallOfFame)
                return function(save, party)
                    local entry = original(save, party)
                    if not (formBridgeActive() and entry and type(entry.mons) == "table") then
                        return entry
                    end
                    local recordIndex = 1
                    for _, mon in ipairs(party or {}) do
                        if recordIndex > #entry.mons then break end
                        local egg = type(HallOfFame.isEgg) == "function"
                            and HallOfFame.isEgg(mon) or false
                        if mon and not egg then
                            if type(mon.expandedForm) == "string" then
                                entry.mons[recordIndex].expandedForm = mon.expandedForm
                            end
                            recordIndex = recordIndex + 1
                        end
                    end
                    return entry
                end
            end)
        patchBridgeMethod("src.ui.gen2.HallOfFame", "monPic", "hof.sprite",
            function(original)
                return function(screen, mon, back)
                    if not formBridgeActive() then return original(screen, mon, back) end
                    local speciesId = mon and mon.species
                    local data = screenData(screen)
                    local side = back and "back" or "front"
                    local path, handled = resolvedFormSprite(data, speciesId,
                        side, mon, "hof")
                    if not handled then return original(screen, mon, back) end
                    return withSpeciesPath(data, speciesId, side, path,
                        function() return original(screen, mon, back) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.HallOfFame", "monColors", "hof.trueColor",
            function(original)
                return function(screen, mon)
                    if formBridgeActive() and formUsesTrueColor(screenData(screen),
                        mon and mon.species, mon) then
                        return nil
                    end
                    return original(screen, mon)
                end
            end)

        patchBridgeMethod("src.ui.gen2.EggHatchAnim", "pic", "eggHatch.sprite",
            function(original)
                return function(screen)
                    if not (formBridgeActive() and screen.showMon) then
                        return original(screen)
                    end
                    local speciesId = screen.species
                    local data = screenData(screen)
                    local path, handled = resolvedFormSprite(data, speciesId,
                        "front", screen.mon, "egg_hatch")
                    if not handled then return original(screen) end
                    return withSpeciesPath(data, speciesId, "front", path,
                        function() return original(screen) end)
                end
            end)
        -- Breeding.hatch rebuilds the hatchling through Gen 2's canonical Mon
        -- builder. Arbitrary engine-external fields are intentionally absent
        -- from that new record, so carry Expanded Species' one owned
        -- per-individual field across before EggHatchAnim receives the mon.
        patchBridgeMethod("src.core.gen2.Breeding", "hatch", "eggHatch.record",
            function(original)
                -- REQUESTS 1383 (both reviewers, 0.8.9): pass EVERY argument through. The world
                -- hands the landmark and time of day as a fifth (World.lua hatch call); 0.8.8
                -- forwarded four, so every hatch, vanilla eggs too, saved caught time and
                -- place as zero (the Poke Seer and the at-home happiness check read them).
                return function(data, save, index, nickname, ...)
                    local egg = save and save.party and save.party[index]
                    local formId = egg and egg.expandedForm
                    local hatched, effects = original(data, save, index, nickname, ...)
                    if formBridgeActive() and hatched and formId ~= nil then
                        if formDefinition(hatched.species, formId, data) then
                            hatched.expandedForm = formId
                        else
                            mod.log:warn(
                                "Expanded Species: hatched form %s is unavailable for %s",
                                tostring(formId), tostring(hatched.species))
                        end
                    end
                    return hatched, effects
                end
            end)
        -- REQUESTS 1383 (ChatGPT 0.8.6/0.8.8 medium, 0.8.9): Breeding.withdraw also rebuilds the mon
        -- through Mon.new and copies a fixed field list, so an individual form (expandedForm) was
        -- lost on every Day-Care withdrawal. Carry it the same way as the hatch wrapper.
        patchBridgeMethod("src.core.gen2.Breeding", "withdraw", "dayCare.withdrawForm",
            function(original, Breeding)
                return function(data, save, which, ...)
                    local slot = type(Breeding.side) == "function"
                        and Breeding.side(save, which) or nil
                    local formId = type(slot) == "table" and type(slot.mon) == "table"
                        and slot.mon.expandedForm or nil
                    -- Breeding.withdraw returns (ok, rebuilt|reason, price): three values.
                    local ok, second, third = original(data, save, which, ...)
                    local rebuilt = ok == true and second or nil
                    if formId ~= nil and type(rebuilt) == "table"
                        and rebuilt.expandedForm == nil
                        and formDefinition(rebuilt.species, formId, data) then
                        rebuilt.expandedForm = formId
                    end
                    return ok, second, third
                end
            end)
        patchBridgeMethod("src.ui.gen2.EggHatchAnim", "picColors",
            "eggHatch.trueColor", function(original)
                return function(screen)
                    if formBridgeActive() and screen.showMon
                        and formUsesTrueColor(screenData(screen), screen.species,
                            screen.mon) then
                        return nil
                    end
                    return original(screen)
                end
            end)

        patchBridgeMethod("src.ui.gen2.PhotoStudio", "picFor", "photoStudio.sprite",
            function(original)
                return function(screen, speciesId)
                    if not formBridgeActive() then return original(screen, speciesId) end
                    local data = screenData(screen)
                    local mon = screen.mon
                    local path, handled = resolvedFormSprite(data, speciesId,
                        "front", mon, "photo")
                    if not handled then return original(screen, speciesId) end
                    return withSpeciesPath(data, speciesId, "front", path,
                        function() return original(screen, speciesId) end)
                end
            end)
        patchBridgeMethod("src.ui.gen2.PhotoStudio", "drawPic",
            "photoStudio.trueColor", function(original)
                return function(screen)
                    local mon = screen.mon
                    if not formBridgeActive()
                        or not formUsesTrueColor(screenData(screen),
                            mon and mon.species, mon) then
                        return original(screen)
                    end
                    return withoutScreenPalettes(screen,
                        function() return original(screen) end)
                end
            end)

        local failures = 0
        for _ in pairs(state.formBridge.errors) do failures = failures + 1 end
        state.formBridge.installed = failures == 0
            and next(state.formBridge.adapters) ~= nil
        if failures == 0 then
            mod.log:info("Expanded Species installed Gen 2 form routing for PC, Summary, Pokedex, evolution, trade, Hall of Fame, hatching and photos")
        else
            mod.log:warn("Expanded Species form routing installed with %d unavailable adapters",
                failures)
        end
        return failures == 0
    end

    -- gen1recomp 0.1.94's Gen 2 Pokedex AREA page correctly finds nests through
    -- data.gen2Encounters, but its draw pass resolves the returned landmark
    -- indices through data.landmarks. Game2 owns the Gen 2 records under
    -- data.gen2Landmarks, so the lookup silently produces neither a marker nor
    -- a route name. Supply the correct table only for that draw call. A future
    -- engine that provides a native data.landmarks table bypasses this bridge,
    -- and an engine that reads gen2Landmarks directly is unaffected by it.
    local function installNestBridge()
        state.nestBridge.installed = false
        state.nestBridge.error = nil

        local ok, PokedexMenu = pcall(require, "src.ui.gen2.PokedexMenu")
        if not ok or type(PokedexMenu) ~= "table" then
            state.nestBridge.error = "could not load Gen 2 PokedexMenu: "
                .. tostring(PokedexMenu)
            mod.log:warn("Expanded Species nest bridge: %s",
                state.nestBridge.error)
            return false
        end

        PokedexMenu._expandedSpeciesNestOriginals =
            PokedexMenu._expandedSpeciesNestOriginals or {}
        local originals = PokedexMenu._expandedSpeciesNestOriginals
        if originals.drawArea == nil then originals.drawArea = PokedexMenu.drawArea end
        local original = originals.drawArea
        if type(original) ~= "function" then
            state.nestBridge.error = "Gen 2 PokedexMenu.drawArea is unavailable"
            mod.log:warn("Expanded Species nest bridge: %s",
                state.nestBridge.error)
            return false
        end

        PokedexMenu.drawArea = function(screen, ...)
            if not formBridgeActive() then return original(screen, ...) end
            local data = screenData(screen)
            local goldLandmarks = data and data.gen2Landmarks
            if not (type(goldLandmarks) == "table"
                    and type(goldLandmarks.landmarks) == "table") then
                return original(screen, ...)
            end

            local previous = data.landmarks
            if type(previous) == "table"
                    and type(previous.landmarks) == "table" then
                return original(screen, ...)
            end

            if screen._expandedSpeciesNestLandmarks ~= goldLandmarks then
                screen.landmarkByIndex = nil
                screen._expandedSpeciesNestLandmarks = goldLandmarks
            end
            data.landmarks = goldLandmarks
            local called, first, second, third = pcall(original, screen, ...)
            data.landmarks = previous
            if not called then error(first, 0) end
            return first, second, third
        end

        state.nestBridge.installed = true
        mod.log:info("Expanded Species installed Gen 2 Pokedex nest landmark routing")
        return true
    end

    local function buildMon(speciesId, level, opts)
        opts = opts or {}
        local game = liveGame()
        local data = game and game.data
        if not isGen2() then
            local Pokemon = require("src.pokemon.Pokemon")
            local mon = Pokemon.new(data, speciesId, level)
            local dvs = opts.dvs or shinyDvs(opts.shiny)
            if dvs then
                local Stats = require("src.pokemon.Stats")
                mon.dvs = copy(dvs)
                if mon.dvs.hp == nil then
                    mon.dvs.hp = ((mon.dvs.attack or 0) % 2) * 8
                        + ((mon.dvs.defense or 0) % 2) * 4
                        + ((mon.dvs.speed or 0) % 2) * 2
                        + ((mon.dvs.special or 0) % 2)
                end
                mon.stats = Stats.calc(data.pokemon[speciesId], level,
                    mon.dvs, mon.statExp)
                mon.hp = mon.stats.hp
            end
            if type(opts.nickname) == "string" and opts.nickname ~= "" then
                mon.nickname = opts.nickname
            end
            if type(opts.moves) == "table" then
                mon.moves = {}
                for _, move in ipairs(opts.moves) do
                    local id = type(move) == "table" and move.id or move
                    local definition = data.moves and data.moves[id]
                    if type(id) == "string" and definition then
                        mon.moves[#mon.moves + 1] = {
                            id = id,
                            pp = type(move) == "table" and move.pp
                                or definition.pp,
                            ppUps = type(move) == "table" and move.ppUps or nil,
                        }
                    end
                end
                while #mon.moves > 4 do table.remove(mon.moves, 1) end
            end
            return mon
        end
        local Mon = requireGen2("src.battle.gen2.Mon")
        -- REQUESTS 1383 (ChatGPT 0.8.8 high, 0.8.9): Mon.new keeps the moves table it is given
        -- (gen2 Mon.lua `mon.moves = opts.moves`) and battle spends PP in place, so one helper
        -- spec's move list was shared by every gift built from it. Each mon gets its own copy;
        -- dvs are copied too, for the same reason.
        local mon = Mon.new(data, speciesId, level, {
            dvs = copy(opts.dvs) or shinyDvs(opts.shiny),
            nickname = opts.nickname,
            item = opts.item,
            moves = copy(opts.moves),
            happiness = opts.happiness,
        })
        if mon and opts.form ~= nil then setMonForm(mon, opts.form) end
        return mon
    end

    local function warnTrainerPatchOnce(key, formatString, ...)
        if state.trainerPatchWarnings[key] then return end
        state.trainerPatchWarnings[key] = true
        mod.log:warn(formatString, ...)
    end

    local function trainerTargetIds(classValue, memberValue)
        local game = liveGame()
        local classes = game and game.data and game.data.gen2Trainers
            and game.data.gen2Trainers.classes
        local classId = classValue
        local class
        if type(classes) == "table" then
            if type(classValue) == "string" then
                class = classes[classValue]
            elseif type(classValue) == "number" then
                for id, row in pairs(classes) do
                    if type(row) == "table" and row.index == classValue then
                        classId = id
                        class = row
                        break
                    end
                end
            end
        end

        local memberId = memberValue
        if class and type(memberValue) == "number" then
            local row = class.trainers and class.trainers[memberValue]
            if row and row.id then memberId = row.id end
        end
        return classId, memberId, class
    end

    local function sortedTrainerPatches(classId, memberId)
        local out = {}
        for _, patch in pairs(state.trainerPatches) do
            if patch.class == classId and patch.member == memberId then
                out[#out + 1] = patch
            end
        end
        table.sort(out, function(left, right)
            if left.provider == right.provider then return left.id < right.id end
            return left.provider < right.provider
        end)
        return out
    end

    local function trainerPatchProviderActive(patch)
        return providerActive(patch.provider)
    end

    local function buildTrainerPartyMember(change)
        local game = liveGame()
        local data = game and game.data
        local Trainers = requireGen2("src.world.gen2.Trainers")
        local party = Trainers.party(data, {
            roster = {
                {
                    species = change.species,
                    level = change.level,
                    item = change.item,
                    moves = copy(change.moves),
                },
            },
        })
        local mon = party and party[1] or nil
        if mon and change.form ~= nil then setMonForm(mon, change.form) end
        return mon
    end

    local function applyTrainerPatches(next_, trainerClass, trainerMember, party)
        local result = next_(trainerClass, trainerMember, party)
        if not isGen2() then return result end
        if type(result) ~= "table" then result = party end
        if type(result) ~= "table" then return result end

        local classId, memberId = trainerTargetIds(trainerClass, trainerMember)
        local patches = sortedTrainerPatches(classId, memberId)

        -- Copy only the party array. Each existing member is already a
        -- battle-local mon and should retain identity for downstream hooks.
        local out = {}
        for index, mon in ipairs(result) do out[index] = mon end
        local decorated = false
        for providerId, helpers in pairs(state.scriptHelpers.trainer) do
            if providerActive(providerId) then
                for _, spec in pairs(helpers) do
                    if spec.classId == classId and spec.memberId == memberId then
                        for index, row in ipairs(spec.party or {}) do
                            if out[index] and row.form ~= nil then
                                setMonForm(out[index], row.form)
                                decorated = true
                            end
                        end
                    end
                end
            end
        end
        if #patches == 0 then return decorated and out or result end

        local replaced = {}

        for _, patch in ipairs(patches) do
            if trainerPatchProviderActive(patch) then
                for changeIndex, change in ipairs(patch.changes) do
                    local operationKey = table.concat({ patch.provider, patch.id,
                        tostring(changeIndex) }, "|")
                    local position = change.position
                    local validPosition = true
                    local replacementClaim
                    if change.action == "insert" then
                        validPosition = position <= #out + 1
                    elseif change.action == "replace" then
                        validPosition = position <= #out
                        replacementClaim = tostring(position)
                    end

                    if not validPosition then
                        warnTrainerPatchOnce(operationKey .. "|position",
                            "Expanded Species skipped %s/%s: %s position %s is "
                                .. "invalid for trainer %s/%s party size %d",
                            patch.provider, patch.id, change.action,
                            tostring(position), tostring(classId),
                            tostring(memberId), #out)
                    elseif replacementClaim and replaced[replacementClaim] then
                        warnTrainerPatchOnce(operationKey .. "|collision",
                            "Expanded Species skipped %s/%s: trainer %s/%s "
                                .. "position %d is already replaced by %s",
                            patch.provider, patch.id, tostring(classId),
                            tostring(memberId), position,
                            replaced[replacementClaim])
                    elseif change.action ~= "replace" and #out >= 6 then
                        warnTrainerPatchOnce(operationKey .. "|full",
                            "Expanded Species skipped %s/%s: trainer %s/%s "
                                .. "already has six Pokemon",
                            patch.provider, patch.id, tostring(classId),
                            tostring(memberId))
                    else
                        local mon = buildTrainerPartyMember(change)
                        if not mon then
                            warnTrainerPatchOnce(operationKey .. "|species",
                                "Expanded Species skipped %s/%s: species %s "
                                    .. "is unavailable",
                                patch.provider, patch.id, tostring(change.species))
                        elseif change.action == "insert" then
                            table.insert(out, position, mon)
                        elseif change.action == "append" then
                            out[#out + 1] = mon
                        else
                            out[position] = mon
                            replaced[replacementClaim] = patch.provider
                                .. "/" .. patch.id
                        end
                    end
                end
            end
        end
        return out
    end

    local function markDex(save, speciesId, caught)
        if not save then return end
        local caughtKey = isGen2() and "caught" or "owned"
        save.pokedex = save.pokedex or { seen = {}, [caughtKey] = {} }
        save.pokedex.seen = save.pokedex.seen or {}
        save.pokedex[caughtKey] = save.pokedex[caughtKey] or {}
        save.pokedex.seen[speciesId] = true
        if caught then save.pokedex[caughtKey][speciesId] = true end
    end

    local function depositGift(save, mon, allowBox)
        save.party = save.party or {}
        local Party = require("src.pokemon.Party")
        if Party.add(save.party, mon) then
            return { ok = true, destination = "party", mon = mon }
        end
        if allowBox == false then
            return { ok = false, error = "party is full", mon = mon }
        end
        if not isGen2() then
            local Boxes = require("src.pokemon.Boxes")
            local box = Boxes.deposit(save, mon)
            if not box then
                return { ok = false, error = "party and all boxes are full", mon = mon }
            end
            return { ok = true, destination = "box", box = box, mon = mon }
        end
        -- REQUESTS 1354 (Gemini, finding 2): Gen 2 must not go through Gen 1's src.pokemon.Boxes. Its
        -- ensure() leaves a Gen 2 save's sparse boxes table alone (Save.newGame makes boxes = {} and
        -- gen2 Boxes.box creates each box on first use), so #boxes[i] crashed on any unopened box, and
        -- it clamped currentBox 13/14 down to 12. The Gen 2 module creates a box on demand and never
        -- moves currentBox; enterBox is SendMonIntoBox's PP refill and HP rule (BugContest.lua:752-755
        -- boxes a gift the same way). Current box first, then the others in order, as before.
        local Boxes = requireGen2("src.core.gen2.Boxes")
        local count = tonumber(Boxes.NUM_BOXES) or GEN2_NUM_BOXES
        local perBox = tonumber(Boxes.MONS_PER_BOX) or MONS_PER_BOX
        local current = math.floor(tonumber(save.currentBox) or 1)
        if current < 1 or current > count then current = 1 end
        local data = liveGame() and liveGame().data
        for off = 0, count - 1 do
            local index = ((current - 1 + off) % count) + 1
            local box = Boxes.box(save, index)
            if #box < perBox then
                box[#box + 1] = Boxes.enterBox(mon, data)
                return { ok = true, destination = "box", box = index, mon = mon }
            end
        end
        return { ok = false, error = "party and all boxes are full", mon = mon }
    end

    local function givePokemon(speciesId, level, opts)
        opts = opts or {}
        assert(type(speciesId) == "string" and speciesId ~= "",
            "Expanded Species: gift species id is required")
        assert(isInteger(level) and level <= 100,
            "Expanded Species: gift level must be an integer from 1 to 100")
        local game = liveGame()
        local save = game and game.save
        if not save then return { ok = false, error = "no active save" } end
        local mon = buildMon(speciesId, level, opts)
        if not mon then
            return { ok = false, error = "unknown species: " .. speciesId }
        end
        if isGen2() then
            local Mon = requireGen2("src.battle.gen2.Mon")
            Mon.stampOT(save, mon)
            if type(Mon.hasCaughtData) == "function"
                and type(Mon.setGiftCaughtData) == "function"
                and Mon.hasCaughtData(save.version) then
                -- ChatGPT 0.8.6 medium (0.8.9): the save says "female"/"male" (gen2 World.lua
                -- sets save.player.gender), Mon.CAUGHT_BY knows girl/boy/unknown only.
                local gender = save.player and save.player.gender
                local caughtBy = (gender == "female" and "girl")
                    or (gender == "male" and "boy") or "unknown"
                Mon.setGiftCaughtData(mon, caughtBy)
            end
        else
            require("src.battle.BattleState").stampOT(save, mon)
        end
        local result = depositGift(save, mon, opts.allowBox)
        if not result.ok then return result end
        markDex(save, speciesId, true)
        if isGen2() then
            local Unown = requireGen2("src.core.gen2.Unown")
            if Unown and type(Unown.registerCatch) == "function" then
                Unown.registerCatch(save, mon)
            end
        end
        return result
    end

    local function startWildBattle(speciesId, level, opts, onDone)
        opts = opts or {}
        assert(type(speciesId) == "string" and speciesId ~= "",
            "Expanded Species: wild species id is required")
        assert(isInteger(level) and level <= 100,
            "Expanded Species: wild level must be an integer from 1 to 100")
        local game = liveGame()
        if not isGen2() then
            -- Gen 1's supported public seam builds the mon and owns the full
            -- transition/blackout/evolution path: mod.world (WorldAPI:startWildBattle, which
            -- reports "no overworld" itself). REQUESTS 1383 (0.8.9): 0.8.8 first required
            -- game.world, which Gen 1 never has (it is game.overworld), so this always refused.
            local api = mod.world
            if not (game and type(api) == "table"
                and type(api.startWildBattle) == "function") then
                return nil, "no active overworld"
            end
            return api:startWildBattle(speciesId, level)
        end
        local world = liveWorld()
        if not (game and world) then return nil, "no active overworld" end
        local party = game.save and game.save.party
        local Party = requireGen2("src.pokemon.Party")
        if not Party.firstHealthy(party or {}) then return nil, "no healthy party" end
        local mon = buildMon(speciesId, level, opts)
        if not mon then return nil, "unknown species: " .. speciesId end
        markDex(game.save, speciesId, false)
        return world:startBattle({ wild = mon, battleType = opts.battleType }, onDone)
    end

    local function encounterPool(kind, mapId, time)
        if not isGen2() then
            local pools = state.encounters[kind]
            return pools and pools[mapId]
        end
        if kind == "grass" or kind == "swarmGrass" then
            local maps = state.encounters[kind][mapId]
            return maps and maps[time]
        end
        local pools = state.encounters[kind]
        return pools and pools[mapId]
    end

    local function addEncounterPlacement(providerMod, placement, kind)
        assert(type(providerMod) == "table" and type(providerMod.id) == "string"
            and providerMod.id ~= "",
            "Expanded Species: encounter provider mod is required")
        assert(type(placement) == "table",
            "Expanded Species: encounter placement must be a table")

        local registry = providerMod.content and providerMod.content.encounters
        assert(type(registry) == "table" and type(registry.get) == "function"
            and type(registry.patch) == "function",
            "Expanded Species: provider mod has no encounter content registry")

        local mapId = placement.map
        local speciesId = placement.species
        local level = placement.level
        local weight = placement.weight
        assert(type(mapId) == "string" and mapId ~= "",
            "Expanded Species: encounter placement requires a map id")
        assert(type(speciesId) == "string" and speciesId ~= "",
            "Expanded Species: encounter placement requires a species id")
        assert(isInteger(level) and level <= 100,
            "Expanded Species: encounter level must be an integer from 1 to 100")
        assert(isInteger(weight),
            "Expanded Species: encounter weight must be a positive integer")

        local generation = activeGeneration()
        if generation == 1 then
            assert(kind == "grass" or kind == "water",
                "Expanded Species: this encounter type is Gen 2 only")
        end
        local current = registry:get(generation == 1 and mapId or kind)
        local mapRow = generation == 1 and current and current[kind]
            or current and current[mapId]
        assert(type(mapRow) == "table",
            ("Expanded Species: %s has no %s encounter table")
                :format(mapId, kind))

        local providerSequence = (state.providerSequences[providerMod.id] or 0) + 1
        local pending = {}
        local pendingKeys = {}

        local function prepare(time, baseSlots)
            local key = table.concat({ providerMod.id, kind, mapId,
                time or "-", speciesId, tostring(level) }, "|")
            assert(not state.encounterKeys[key],
                "Expanded Species: duplicate encounter placement " .. key)
            assert(not pendingKeys[key],
                "Expanded Species: duplicate encounter placement " .. key)
            pendingKeys[key] = true

            pending[#pending + 1] = {
                key = key,
                time = time,
                provider = providerMod.id,
                sequence = providerSequence,
                species = speciesId,
                level = level,
                weight = weight,
                baseSlots = baseSlots,
            }
        end

        local function commit(placementRow)
            state.encounterKeys[placementRow.key] = true
            local pool
            if generation == 1 then
                state.encounters[kind][mapId] = state.encounters[kind][mapId] or {}
                pool = state.encounters[kind][mapId]
            elseif kind == "grass" or kind == "swarmGrass" then
                state.encounters[kind][mapId] = state.encounters[kind][mapId] or {}
                local maps = state.encounters[kind][mapId]
                maps[placementRow.time] = maps[placementRow.time] or {}
                pool = maps[placementRow.time]
            else
                state.encounters[kind][mapId] = state.encounters[kind][mapId] or {}
                pool = state.encounters[kind][mapId]
            end
            pool[#pool + 1] = placementRow
            table.sort(pool, function(left, right)
                if left.provider ~= right.provider then
                    return left.provider < right.provider
                end
                return left.sequence < right.sequence
            end)
        end

        if generation == 1 then
            assert(type(mapRow.slots) == "table",
                ("Expanded Species: %s has no %s encounter slots")
                    :format(mapId, kind))
            prepare(nil, #mapRow.slots)
            registry:patch(mapId, {
                [kind] = {
                    slots = {
                        __append = { { level = level, species = speciesId } },
                    },
                },
            })
        elseif kind == "grass" or kind == "swarmGrass" then
            local requestedTimes = placement.times
            if placement.time ~= nil then
                assert(requestedTimes == nil,
                    "Expanded Species: use encounter time or times, not both")
                requestedTimes = { placement.time }
            end
            requestedTimes = requestedTimes or GRASS_TIMES
            assert(type(requestedTimes) == "table" and #requestedTimes > 0,
                "Expanded Species: grass encounter times must be a non-empty list")

            local slotsPatch = {}
            local seenTimes = {}
            for _, rawTime in ipairs(requestedTimes) do
                local time = rawTime == "DARK" and "NITE" or rawTime
                assert(time == "MORN" or time == "DAY" or time == "NITE",
                    "Expanded Species: grass time must be MORN, DAY or NITE")
                assert(not seenTimes[time],
                    "Expanded Species: duplicate grass encounter time " .. time)
                seenTimes[time] = true

                local base = mapRow.slots and (mapRow.slots[time]
                    or mapRow.slots.DAY)
                assert(type(base) == "table",
                    ("Expanded Species: %s has no %s grass slots")
                        :format(mapId, time))
                slotsPatch[time] = {
                    __append = { { level = level, species = speciesId } },
                }
                prepare(time, 7)
            end
            registry:patch(kind, { [mapId] = { slots = slotsPatch } })
        else
            assert(type(mapRow.slots) == "table",
                "Expanded Species: " .. mapId .. " has no water slots")
            prepare(nil, 3)
            registry:patch(kind, {
                [mapId] = {
                    slots = {
                        __append = { { level = level, species = speciesId } },
                    },
                },
            })
        end

        state.providerSequences[providerMod.id] = providerSequence
        for _, placementRow in ipairs(pending) do
            commit(placementRow)
        end

        return {
            map = mapId,
            species = speciesId,
            level = level,
            weight = weight,
        }
    end

    local function addFishingPlacement(providerMod, placement)
        assert(type(providerMod) == "table" and type(providerMod.id) == "string"
            and providerMod.id ~= "",
            "Expanded Species: fishing provider mod is required")
        assert(type(placement) == "table",
            "Expanded Species: fishing placement must be a table")
        local mapId = placement.map
        local speciesId = placement.species
        local level = placement.level
        local weight = placement.weight
        assert(type(mapId) == "string" and mapId ~= "",
            "Expanded Species: fishing placement requires a map id")
        assert(type(speciesId) == "string" and speciesId ~= "",
            "Expanded Species: fishing placement requires a species id")
        assert(isInteger(level) and level <= 100,
            "Expanded Species: fishing level must be an integer from 1 to 100")
        assert(isInteger(weight),
            "Expanded Species: fishing weight must be a positive integer")
        local rods = normalizedRods(placement)
        local requestedTimes = placement.times
        if requestedTimes == nil and placement.time ~= nil then
            requestedTimes = { placement.time }
        end
        local times
        if requestedTimes ~= nil then
            assert(type(requestedTimes) == "table" and #requestedTimes > 0,
                "Expanded Species: fishing times must be a non-empty array")
            times = {}
            local seenTimes = {}
            for _, rawTime in ipairs(requestedTimes) do
                local time = FISHING_TIMES[rawTime]
                assert(time ~= nil,
                    "Expanded Species: fishing time must be DAY or NITE")
                assert(not seenTimes[time],
                    "Expanded Species: duplicate fishing encounter time " .. time)
                seenTimes[time] = true
                times[#times + 1] = time
            end
            table.sort(times)
        end
        local sequence = (state.providerSequences[providerMod.id] or 0) + 1
        for _, rod in ipairs(rods) do
            local key = table.concat({ providerMod.id, "fishing", mapId, rod,
                speciesId, tostring(level), times and table.concat(times, "+")
                    or "ANY" }, "|")
            assert(not state.encounterKeys[key],
                "Expanded Species: duplicate fishing placement " .. key)
            state.encounterKeys[key] = true
            state.encounters.fishing[mapId] = state.encounters.fishing[mapId] or {}
            local byRod = state.encounters.fishing[mapId]
            byRod[rod] = byRod[rod] or {}
            byRod[rod][#byRod[rod] + 1] = {
                key = key, provider = providerMod.id, sequence = sequence,
                map = mapId, rod = rod, species = speciesId,
                level = level, weight = weight, baseSlots = 0,
                times = copy(times),
            }
            table.sort(byRod[rod], function(left, right)
                if left.provider ~= right.provider then
                    return left.provider < right.provider
                end
                return left.sequence < right.sequence
            end)
        end
        state.providerSequences[providerMod.id] = sequence
        return { map = mapId, species = speciesId, level = level,
            weight = weight, rods = copy(rods), times = copy(times) }
    end

    local function addBugContestPlacement(providerMod, placement)
        assert(type(providerMod) == "table" and type(providerMod.id) == "string"
            and providerMod.id ~= "",
            "Expanded Species: Bug Contest provider mod is required")
        assert(type(placement) == "table",
            "Expanded Species: Bug Contest placement must be a table")
        local speciesId = placement.species
        local minimum = placement.minLevel or placement.level
        local maximum = placement.maxLevel or minimum
        local weight = placement.weight
        assert(type(speciesId) == "string" and speciesId ~= "",
            "Expanded Species: Bug Contest placement requires a species id")
        assert(isInteger(minimum) and minimum <= 100,
            "Expanded Species: Bug Contest minLevel must be from 1 to 100")
        assert(isInteger(maximum) and maximum >= minimum and maximum <= 100,
            "Expanded Species: Bug Contest maxLevel must be at least minLevel and at most 100")
        assert(isInteger(weight),
            "Expanded Species: Bug Contest weight must be a positive integer")
        local key = table.concat({ providerMod.id, "bugContest", speciesId,
            tostring(minimum), tostring(maximum) }, "|")
        assert(not state.encounterKeys[key],
            "Expanded Species: duplicate Bug Contest placement " .. key)
        local sequence = (state.providerSequences[providerMod.id] or 0) + 1
        state.encounterKeys[key] = true
        state.encounters.bugContest[#state.encounters.bugContest + 1] = {
            key = key, provider = providerMod.id, sequence = sequence,
            species = speciesId, level = minimum, minLevel = minimum,
            maxLevel = maximum, weight = weight, baseSlots = 0,
        }
        table.sort(state.encounters.bugContest, function(left, right)
            if left.provider ~= right.provider then
                return left.provider < right.provider
            end
            return left.sequence < right.sequence
        end)
        state.providerSequences[providerMod.id] = sequence
        return { species = speciesId, minLevel = minimum,
            maxLevel = maximum, weight = weight }
    end

    local function helperBucket(kind, providerMod)
        local bucket = assert(state.scriptHelpers[kind],
            "Expanded Species: unknown scripted helper kind " .. tostring(kind))
        bucket[providerMod.id] = bucket[providerMod.id] or {}
        return bucket[providerMod.id]
    end

    local function showHelperText(ctx, body)
        if type(body) == "string" and body ~= ""
            and ctx and ctx.vm and type(ctx.vm.showRaw) == "function" then
            ctx.vm:showRaw(body)
        end
    end

    local function helperDone(providerMod, kind, spec)
        return spec.once ~= false
            and saveGet(providerMod, saveKey(kind, spec.id), false) == true
    end

    local function markHelperDone(providerMod, kind, spec)
        if spec.once ~= false then
            saveSet(providerMod, saveKey(kind, spec.id), true)
        end
    end

    local function trainerRecord(spec)
        local game = liveGame()
        local classes = game and game.data and game.data.gen2Trainers
            and game.data.gen2Trainers.classes
        local class = classes and classes[spec.classId]
        if not class then return nil end
        local member
        for _, row in ipairs(class.trainers or {}) do
            if row.id == spec.memberId then member = row break end
        end
        member = member or class.trainers and class.trainers[1]
        if not member then return nil end
        local items = {}
        for _, item in ipairs(class.items or {}) do items[#items + 1] = item end
        return {
            class = class.index,
            classId = spec.classId,
            className = class.name,
            member = member.index,
            id = member.id,
            name = member.name,
            trainerType = member.trainerType,
            roster = member.party or {},
            attributes = class.attributes,
            items = items,
            baseMoney = class.baseMoney,
        }
    end

    local function runGift(providerMod, spec, ctx)
        if helperDone(providerMod, "gift", spec) then
            -- Both reviewers, low (0.8.9): the default lines keep their words but break at
            -- 18 columns, two rows a page (\n second row, \f next page), as the box needs.
            showHelperText(ctx, spec.alreadyText or "You already\nreceived this\fPOKéMON.")
            return
        end
        showHelperText(ctx, spec.introText)
        local result = givePokemon(spec.species, spec.level, spec)
        if not result.ok then
            local reason = tostring(result.error)
            local paged = ({
                ["party and all boxes are full"] = "party and all\nboxes are full",
            })[reason] or reason
            showHelperText(ctx, spec.fullText or ("Could not\nreceive it:\f"
                .. paged .. "."))
            return
        end
        markHelperDone(providerMod, "gift", spec)
        local destination = result.destination == "box"
            and ("It was sent to\nBOX " .. tostring(result.box) .. ".")
            or "It joined your\nparty."
        showHelperText(ctx, spec.receivedText or destination)
    end

    local function runStationary(providerMod, spec, ctx)
        if helperDone(providerMod, "stationary", spec) then
            showHelperText(ctx, spec.alreadyText)
            return
        end
        showHelperText(ctx, spec.introText)
        local vm = ctx and ctx.vm
        assert(vm and type(vm.resume) == "function",
            "Expanded Species: stationary helper needs Gen 2's script VM")
        local ok, err = startWildBattle(spec.species, spec.level, spec,
            function(outcome) vm:resume(outcome) end)
        assert(ok, err or "stationary battle failed")
        local outcome = coroutine.yield({ kind = "expanded_species_battle" })
        if outcome ~= "lose" then
            markHelperDone(providerMod, "stationary", spec)
            local world = liveWorld()
            if spec.hideObject and world and ctx.object then
                world:disappearObject(ctx.object)
            end
            showHelperText(ctx, spec.afterText)
        end
    end

    local function runTrainer(providerMod, spec, ctx)
        if helperDone(providerMod, "trainer", spec) then
            showHelperText(ctx, spec.alreadyText or spec.afterText)
            return
        end
        showHelperText(ctx, spec.introText)
        local record = trainerRecord(spec)
        assert(record, "Expanded Species: trainer content is unavailable: "
            .. tostring(spec.classId))
        local outcome = coroutine.yield({ kind = "battle", trainer = record })
        -- REQUESTS 1290 / 1383 (both reviewers, 0.8.9): a battle a hook CANCELLED, or one with no
        -- usable roster, resumes the script with nil (gen2 World:startScriptedBattle). Only a
        -- won fight ("win", World:startBattle) marks a one-time trainer done.
        if outcome == "win" then
            markHelperDone(providerMod, "trainer", spec)
            showHelperText(ctx, spec.afterText)
        end
    end

    local installTrades

    local function runTrade(providerMod, spec)
        local game = liveGame()
        local save = game and game.save
        assert(save, "Expanded Species: trade helper needs an active Gen 2 save")
        local key = providerKey(providerMod, "trade", spec.id)
        if state.tradeRuntimeIds[key] == nil and installTrades then
            installTrades(game)
        end
        local runtimeId = state.tradeRuntimeIds[key]
        assert(runtimeId ~= nil,
            "Expanded Species: trade rows are not ready; wait for game.ready")
        local stableKey = saveKey("trade", spec.id)
        save.tradeFlags = save.tradeFlags or {}
        local previousFlag = save.tradeFlags[runtimeId]
        -- REQUESTS 1383 (both reviewers, 0.8.9): `once = false` means repeatable. 0.8.8 persisted
        -- and reinstated the done flag on every visit regardless, so the NPC went to his
        -- after-trade line for good after the first exchange.
        local repeatable = spec.once == false
        save.tradeFlags[runtimeId] = not repeatable
            and saveGet(providerMod, stableKey, false) == true
        coroutine.yield({ kind = "trade", trade = runtimeId })
        if save.tradeFlags[runtimeId] and not repeatable then
            saveSet(providerMod, stableKey, true)
        end
        save.tradeFlags[runtimeId] = previousFlag
    end

    local function ensureScriptCommand(providerMod)
        if state.scriptCommands[providerMod.id] then
            return state.scriptCommands[providerMod.id]
        end
        local registry = providerMod.content and providerMod.content.commands
        assert(type(registry) == "table" and type(registry.register) == "function",
            "Expanded Species: provider mod has no commands content registry")
        local verb = providerMod.id .. ":expanded_species"
        registry:register(verb, function(ctx, kind, id)
            local bucket = state.scriptHelpers[kind]
            local spec = bucket and bucket[providerMod.id]
                and bucket[providerMod.id][id]
            assert(spec, ("Expanded Species: unknown %s helper %s")
                :format(tostring(kind), tostring(id)))
            if kind == "gift" then return runGift(providerMod, spec, ctx) end
            if kind == "stationary" then
                return runStationary(providerMod, spec, ctx)
            end
            if kind == "trainer" then return runTrainer(providerMod, spec, ctx) end
            if kind == "trade" then return runTrade(providerMod, spec, ctx) end
            error("Expanded Species: unsupported helper kind " .. tostring(kind))
        end)
        state.scriptCommands[providerMod.id] = verb
        return verb
    end

    local function registerScriptHelper(providerMod, kind, spec)
        assert(type(providerMod) == "table" and type(providerMod.id) == "string"
            and providerMod.id ~= "",
            "Expanded Species: scripted helper provider mod is required")
        assert(type(spec) == "table", "Expanded Species: helper definition is required")
        assert(type(spec.id) == "string" and spec.id ~= "",
            "Expanded Species: helper id must be a non-empty string")
        local bucket = helperBucket(kind, providerMod)
        assert(bucket[spec.id] == nil,
            ("Expanded Species: duplicate %s helper %s")
                :format(kind, spec.id))
        local record = copy(spec)
        record.once = record.once ~= false
        bucket[record.id] = record
        local verb = ensureScriptCommand(providerMod)
        return { verb, kind, record.id }, record
    end

    local function installTrainerVisuals(data)
        local classes = data and data.gen2Trainers and data.gen2Trainers.classes
        if not classes then return end
        local hud = data.gen2MenuGfx and data.gen2MenuGfx.battleHud
        local trainerPics = hud and hud.trainerPics
        local palettes = data.gen2Palettes and data.gen2Palettes.trainers
        for _, providers in pairs(state.scriptHelpers.trainer) do
            for _, spec in pairs(providers) do
                local class = classes[spec.classId]
                local fallback = spec.picFallback or "YOUNGSTER"
                if class and not class.pic and trainerPics then
                    class.pic = trainerPics[fallback] or trainerPics.YOUNGSTER
                end
                if class and palettes and not palettes[spec.classId]
                    and palettes[fallback] then
                    palettes[spec.classId] = copy(palettes[fallback])
                end
            end
        end
    end

    installTrades = function(game)
        local world = game and game.world
        local eventTables = world and world.eventTables
        local rows = eventTables and eventTables.trades
        if type(rows) ~= "table" then return 0 end

        for index = #rows, 1, -1 do
            if type(rows[index]) == "table" and rows[index].expandedSpeciesTrade then
                table.remove(rows, index)
            end
        end
        state.tradeRuntimeIds = {}
        local ordered = {}
        for key, entry in pairs(state.trades) do
            ordered[#ordered + 1] = { key = key, entry = entry }
        end
        table.sort(ordered, function(left, right) return left.key < right.key end)
        for _, wrapped in ipairs(ordered) do
            local runtimeId = #rows
            local row = copy(wrapped.entry.row)
            row.expandedSpeciesTrade = wrapped.key
            rows[#rows + 1] = row
            state.tradeRuntimeIds[wrapped.key] = runtimeId
        end
        return #ordered
    end

    local function localizeSpecies(pokemon, customIds)
        local ok, Strings = pcall(require, "src.core.Strings")
        if not ok or type(Strings) ~= "table" or type(Strings.lookup) ~= "function" then
            return 0
        end
        local changed = 0
        for _, speciesId in ipairs(customIds) do
            local definition = pokemon[speciesId]
            local marker = markerFor(definition)
            if marker then
                marker.sourceName = marker.sourceName or definition.name
                local name = marker.sourceName
                if type(name) == "string" then
                    local translated = Strings.lookup(name,
                        "expanded_species." .. speciesId .. ".name")
                    if translated ~= definition.name then changed = changed + 1 end
                    definition.name = translated
                end

                marker.sourceDexEntry = copy(marker.sourceDexEntry
                    or marker.dexEntry or definition.dexEntry or {})
                marker.dexEntry = copy(marker.sourceDexEntry)
                for _, field in ipairs({ "kind", "text", "text2" }) do
                    local source = marker.sourceDexEntry[field]
                    if type(source) == "string" then
                        marker.dexEntry[field] = Strings.lookup(source,
                            "expanded_species." .. speciesId .. ".dex." .. field)
                    end
                end
            end
        end
        return changed
    end

    local function installGen1DexText(data, pokemon, customIds)
        data.text = type(data.text) == "table" and data.text or {}
        for _, speciesId in ipairs(customIds) do
            local definition = pokemon[speciesId]
            local marker = markerFor(definition) or {}
            if type(definition.dexEntry) == "table" then
                local source = marker.dexEntry and marker.dexEntry.text
                    or definition.dexEntry.text
                if type(source) == "string" and source ~= "" then
                    local key = "EXPANDED_SPECIES_DEX_" .. speciesId
                    data.text[key] = source:gsub("<NEXT>", "\f")
                    definition.dexEntry.text = key
                end
            end
        end
    end

    local function reconcile(game)
        local data = game and game.data
        local pokemon = data and data.pokemon
        if type(pokemon) ~= "table" then
            mod.log:warn("Expanded Species could not find the Pokemon registry")
            return 0
        end

        local customIds = sortedCustomSpecies(pokemon)
        local assigned = {}
        local nextIndex = FIRST_CUSTOM_DEX
        for _, speciesId in ipairs(customIds) do
            local definition = pokemon[speciesId]
            definition.dex = nextIndex
            -- Gen 1's cartridge index is explicitly one byte.  Its runtime
            -- paths use the string species id, so only Gen 2 receives the
            -- historical virtual index field above #255.
            definition.index = isGen2() and nextIndex or nil
            local marker = markerFor(definition)
            if marker then
                marker.virtualIndex = nextIndex
            end
            assigned[speciesId] = nextIndex
            nextIndex = nextIndex + 1
        end

        localizeSpecies(pokemon, customIds)
        if isGen2() then
            rebuildPokedex(data, pokemon, customIds)
            installVisuals(data, pokemon, customIds)
            installTrainerVisuals(data)
            installTrades(game)
        else
            installGen1DexText(data, pokemon, customIds)
        end

        state.species = assigned
        state.order = copy(customIds)
        state.nextIndex = nextIndex

        if #customIds == 0 then
            mod.log:info("Expanded Species %s ready; next virtual species ID is %d",
                VERSION, nextIndex)
        else
            mod.log:info("Expanded Species %s allocated %d custom species (%d-%d)",
                VERSION, #customIds, FIRST_CUSTOM_DEX, nextIndex - 1)
        end
        return #customIds
    end

    API.api_version = API_VERSION
    -- Legacy packs commonly compare api_version to 1 exactly. Keep that
    -- scalar stable for the entire 1.x contract and negotiate new features by
    -- capability. A future breaking facade can be added under getApi(2)
    -- without taking getApi(1) away from existing authors.
    API.latest_api_version = API_VERSION
    API.version = VERSION
    API.owns = {
        virtualSpeciesIndices = true,
        expandedSpeciesMetadata = true,
        customGen2PokedexRows = true,
        customPokemonForms = true,
        goldFormScreenAdapters = true,
        goldNestScreenAdapter = true,
        extendedEncounterWeights = true,
        hiddenMissingSpeciesStorage = true,
        checkpointContentProfiles = true,
        scriptedSpeciesHelpers = true,
    }
    API.decorates = {
        vanillaTrainerParties = true,
    }

    function API.capabilities()
        return availableCapabilities()
    end

    function API.supports(name)
        return availableCapabilities()[name] == true
    end

    local function requireCapability(name)
        assert(API.supports(name),
            "Expanded Species: " .. tostring(name)
                .. " is unavailable on this game generation")
    end

    function API.supportsApi(version)
        return tonumber(version) == API_VERSION
    end

    function API.getApi(version)
        if API.supportsApi(version) then return API end
        return nil, "Expanded Species does not provide API " .. tostring(version)
    end

    function API.requireCapabilities(names)
        assert(type(names) == "table",
            "Expanded Species: capability requirements must be a list")
        local missing = {}
        for _, name in ipairs(names) do
            if not API.supports(name) then missing[#missing + 1] = name end
        end
        if #missing > 0 then
            return nil, "Expanded Species is missing capabilities: "
                .. table.concat(missing, ", ")
        end
        return API
    end

    function API.preflight(providerMod, definition)
        return speciesPreflight(providerMod, definition, activeGeneration())
    end

    -- 0.9.0 (REQUESTS 2485; exchange/CONTRACTS.md "FAIRY type registration").
    -- Developer 2026-12-12: "keep fairy types we shouldn't ever change that".
    -- Catalog definitions carry their real Gen 6+ types, so a species may name
    -- FAIRY. The engine has none: a pokemon's `types` are ids into type_chart
    -- (src/mods/Schemas.lua R.pokemon), checked after the merge, and an id
    -- nobody registered is a load error for an api-2 mod. So before such a
    -- species registers, make sure FAIRY exists -- the same guarded step
    -- Modern Battles takes (Modern-Battles/lib/rules/fairy.lua Fairy.install):
    --   absent  -> register it; on Gen 2 also take the first free type byte
    --              in 28-255 and record it in constants "types" (a Gen 2-only
    --              key; Gen 1 has no type-byte map, so no index there)
    --   present -> carry an identical copy, so this carrier can be rolled back
    --              alone and the type survives (the registerShared rule)
    -- Matchups are NOT ours: without Modern Battles every FAIRY matchup is
    -- neutral (TypeChart.effectiveness defaults to 10 for an unknown row).
    -- 0.10.2 (REQUESTS 2551): a species on Erratic or Fluctuating registers its curve first, the
    -- way FAIRY is registered above: absent -> register; present -> carry an identical copy, so
    -- this carrier can be rolled back alone and the curve survives. The engine reads the merged
    -- growth_rates registry before its own rows (engine src/battle/gen2/Mon.lua growthFor,
    -- src/pokemon/Growth.lua expForLevel), so the curve is live in both games.
    local function ensureGrowthRegistered(providerMod, record)
        local id = record.growthRate
        local curve = type(id) == "string" and ES_GROWTH_CURVES[(id:gsub("^GROWTH_", ""))] or nil
        if not curve then return true end
        local content = providerMod.content
        local rates = content and content.growth_rates
        if not (type(rates) == "table" and type(rates.get) == "function"
                and type(rates.register) == "function") then
            return false, id .. " needs the growth_rates registry"
        end
        local existing = rates:get(id)
        if existing ~= nil then
            if type(rates.override) == "function" and type(existing.expForLevel) == "function" then
                rates:override(id, { expForLevel = existing.expForLevel })
            end
            return true
        end
        rates:register(id, { expForLevel = curve })
        return true
    end

    local function ensureTypesRegistered(providerMod, record, generation)
        local needsFairy = false
        for _, typeId in ipairs(type(record.types) == "table" and record.types or {}) do
            if typeId == "FAIRY" then needsFairy = true end
        end
        if not needsFairy then return true end
        local content = providerMod.content
        local chart = content and content.type_chart
        if not (type(chart) == "table" and type(chart.get) == "function"
                and type(chart.register) == "function") then
            return false, "FAIRY needs the type_chart registry"
        end
        local existing = chart:get("FAIRY")
        if existing ~= nil then
            if type(chart.override) == "function" then
                chart:override("FAIRY", copy(existing))
            end
            return true
        end
        local index
        local constants = content.constants
        if generation ~= 1 and type(constants) == "table"
                and type(constants.get) == "function" then
            local used = {}
            for _, byte in pairs(constants:get("types") or {}) do used[byte] = true end
            if type(chart.each) == "function" then
                for _, typeRecord in chart:each() do
                    if type(typeRecord) == "table" and typeRecord.index then
                        used[typeRecord.index] = true
                    end
                end
            end
            for candidate = 28, 255 do
                if not used[candidate] then index = candidate; break end
            end
            if not index then return false, "no free type byte from 28 to 255 for FAIRY" end
        end
        chart:register("FAIRY", { name = "FAIRY", category = "special", index = index })
        if index then constants:patch("types", { FAIRY = index }) end
        return true
    end

    -- 0.10.0 (developer 2026-12-12, relayed by TMC Checker 5.0): "never again do evolution
    -- replacements it should be actually how it works in games, if we need to add something we
    -- add it". The engine's evolution rows carry only method/into/level/item/time/comparison
    -- (engine v0.4.10 src/mods/Schemas.lua R.pokemon gen2Fields, a strict nested record), so the
    -- real conditions ride beside them:
    --   evolutions = { { method = "EVOLVE_ES", into = "X", level = 20 } }
    --   evolutionConditions = { X = { gender = "female", time = "night", ... } }   -- top level
    -- EVOLVE_ES is a level-up evolution (the after-battle sweep and Rare Candy; never a stone or a
    -- trade). Its registry check refuses on its own; the real decision is made in the
    -- evolution.check hook (src/core/gen2/Evolution.lua Evolution.check), which is handed `data`.
    -- Item evolutions (stones, held items, trade items) are Modern Battles' (lib/rules/gap_items.lua).
    -- A species added to a VANILLA prevo's line says so on itself:
    --   evolvesFrom = { { species = "AIPOM", method = "EVOLVE_ES", conditions = { knowsMove = "DOUBLE_HIT" } } }
    -- and is wired into the prevo's evolutions when it registers (Gen 2 only).
    local ES_EVOLVE = "EVOLVE_ES"
    local function ensureEvolutionSupport(providerMod, record, generation)
        if generation == 1 then return true end
        local content = providerMod.content
        local needs = type(record.evolvesFrom) == "table" and #record.evolvesFrom > 0
        for _, row in ipairs(type(record.evolutions) == "table" and record.evolutions or {}) do
            if type(row) == "table" and row.method == ES_EVOLVE then needs = true end
        end
        if not needs then return true end
        local methods = content and content.evolution_methods
        if not (type(methods) == "table" and type(methods.get) == "function") then
            return false, "evolution conditions need the evolution_methods registry"
        end
        local method = { check = function() return false, "needs Expanded Species" end }
        if methods:get(ES_EVOLVE) == nil then
            methods:register(ES_EVOLVE, method)
        elseif type(methods.override) == "function" then
            methods:override(ES_EVOLVE, method)
        end
        local pokemon = content.pokemon
        for _, from in ipairs(type(record.evolvesFrom) == "table" and record.evolvesFrom or {}) do
            local prevo = type(from) == "table" and type(from.species) == "string"
                and pokemon:get(from.species) or nil
            if prevo and type(pokemon.patch) == "function" then
                local rows, row = {}, {
                    method = from.method or ES_EVOLVE, into = record.id,
                    level = from.level, item = from.item, time = from.time,
                }
                for _, old in ipairs(type(prevo.evolutions) == "table" and prevo.evolutions or {}) do
                    if old.into ~= record.id then rows[#rows + 1] = copy(old) end
                end
                rows[#rows + 1] = row
                local patch = { evolutions = rows }
                if type(from.conditions) == "table" then
                    patch.evolutionConditions = { [record.id] = copy(from.conditions) }
                end
                pokemon:patch(from.species, patch)
            end
        end
        return true
    end

    function API.register(providerMod, definition)
        local registry = providerMod
            and providerMod.content
            and providerMod.content.pokemon
        assert(type(registry) == "table" and type(registry.register) == "function",
            "Expanded Species: provider mod has no Pokemon content registry")

        local generation = activeGeneration()
        local report = speciesPreflight(providerMod, definition, generation)
        assert(report.ok, "Expanded Species: invalid species: "
            .. issueText(report.errors))
        local record = normalizeForRegistration(providerMod, report.definition,
            generation)
        assert(ensureTypesRegistered(providerMod, record, generation))
        assert(ensureGrowthRegistered(providerMod, record))
        registry:register(record.id, record)
        assert(ensureEvolutionSupport(providerMod, record, generation))
        return record
    end

    -- Shared identity (capability "sharedIdentity"; exchange/CONTRACTS.md).
    -- For a species listed in the shared catalog, which several standalone
    -- mods may each carry.  `register` above still errors on a duplicate, as
    -- the engine does (src/mods/Registry.lua:102-104); this one:
    --   absent            -> register
    --   present, same data (paths and provenance aside) -> override with
    --                        this provider's own record, so ANY carrier can
    --                        be rolled back later and the species survives
    --                        (late rollback: src/mods/Loader.lua:1880-1897)
    --   present, different -> refuse: nil + reason, and a visible [ERRS] row
    -- Returns record, "registered" | "shared"; or nil, reason.  The catalog
    -- pins the data, so a refusal means a provider shipped a payload that
    -- is not the catalog's (exchange/species_gate.py catches it offline).
    function API.registerShared(providerMod, definition)
        local registry = providerMod
            and providerMod.content
            and providerMod.content.pokemon
        assert(type(registry) == "table" and type(registry.override) == "function"
            and type(registry.get) == "function",
            "Expanded Species: provider mod has no Pokemon content registry")
        local generation = activeGeneration()
        local report = speciesPreflight(providerMod, definition, generation)
        if not report.ok then
            return nil, "invalid species: " .. issueText(report.errors)
        end
        local record = normalizeForRegistration(providerMod, report.definition,
            generation)
        local typesOk, typesWhy = ensureTypesRegistered(providerMod, record, generation)
        if not typesOk then
            return nil, ("%s not registered: %s"):format(record.id, typesWhy)
        end
        local growthOk, growthWhy = ensureGrowthRegistered(providerMod, record)
        if not growthOk then
            return nil, ("%s not registered: %s"):format(record.id, growthWhy)
        end
        -- 0.8.2 (REQUESTS 131): the catalog's `cryBase` becomes an engine
        -- derived cry, { base = <vanilla cry> } (src/core/Sound.lua
        -- resolveCry; R.cries is the same on v0.3.51 and v0.3.85). Without
        -- it Sound.playCry finds no cries[species] and the species is silent.
        -- Same rule as the species: absent -> register; the identical cry ->
        -- override (any carrier can be rolled back); different -> keep the
        -- other mod's and say so. Lifted from IPC 1.1.76 unchanged.
        local function shareCry()
            local cries = providerMod.content.cries
            if type(record.cryBase) ~= "string" or type(cries) ~= "table" then return end
            local cry = { base = record.cryBase }
            local cur = cries:get(record.id)
            if cur == nil then
                cries:register(record.id, cry)
            elseif type(cur) == "table" and cur.base == record.cryBase
                and cur.pitch == nil and cur.length == nil then
                cries:override(record.id, cry)
            else
                local ok, Runtime = pcall(require, "src.mods.Runtime")
                if ok and type(Runtime) == "table" and type(Runtime.reportError) == "function" then
                    pcall(Runtime.reportError, providerMod.id,
                        ("CRY %s\nkept other mod's"):format(record.id))
                end
            end
        end
        local current = registry:get(record.id)
        if current == nil then
            registry:register(record.id, record)
            shareCry()
            local evoOk, evoWhy = ensureEvolutionSupport(providerMod, record, generation)
            if not evoOk then return nil, ("%s: %s"):format(record.id, evoWhy) end
            return record, "registered"
        end
        if sameSpeciesData(current, record) then
            registry:override(record.id, record)
            shareCry()
            local evoOk, evoWhy = ensureEvolutionSupport(providerMod, record, generation)
            if not evoOk then return nil, ("%s: %s"):format(record.id, evoWhy) end
            return record, "shared"
        end
        local holder = type(current.expandedSpecies) == "table"
            and current.expandedSpecies.provider or "another mod"
        local reason = ("shared species %s differs from %s's copy; not registered")
            :format(record.id, tostring(holder))
        local ok, Runtime = pcall(require, "src.mods.Runtime")
        if ok and type(Runtime) == "table" and type(Runtime.reportError) == "function" then
            pcall(Runtime.reportError, providerMod.id, reason)
        end
        return nil, reason
    end

    function API.registerAll(providerMod, definitions)
        assert(type(definitions) == "table",
            "Expanded Species: registerAll expects a list of definitions")
        local reports, seen = {}, {}
        for index, definition in ipairs(definitions) do
            local report = speciesPreflight(providerMod, definition,
                activeGeneration())
            if type(definition) == "table" and type(definition.id) == "string" then
                if seen[definition.id] then
                    addIssue(report.errors, "id", "duplicates item "
                        .. tostring(seen[definition.id]) .. " in this batch")
                    report.ok = false
                else
                    seen[definition.id] = index
                end
            end
            reports[index] = report
        end
        local failures = {}
        for index, report in ipairs(reports) do
            if not report.ok then
                failures[#failures + 1] = ("item %d: %s")
                    :format(index, issueText(report.errors))
            end
        end
        assert(#failures == 0, "Expanded Species: batch preflight failed: "
            .. table.concat(failures, " | "))
        local registered = {}
        for index, report in ipairs(reports) do
            registered[index] = API.register(providerMod, report.definition)
        end
        return registered
    end

    function API.addGrassEncounter(providerMod, placement)
        return addEncounterPlacement(providerMod, placement, "grass")
    end

    function API.addWaterEncounter(providerMod, placement)
        return addEncounterPlacement(providerMod, placement, "water")
    end

    function API.addSwarmGrassEncounter(providerMod, placement)
        requireCapability("extendedSwarms")
        return addEncounterPlacement(providerMod, placement, "swarmGrass")
    end

    function API.addSwarmWaterEncounter(providerMod, placement)
        requireCapability("extendedSwarms")
        return addEncounterPlacement(providerMod, placement, "swarmWater")
    end

    function API.addFishingEncounter(providerMod, placement)
        requireCapability("extendedFishing")
        return addFishingPlacement(providerMod, placement)
    end

    function API.addBugContestEncounter(providerMod, placement)
        requireCapability("extendedBugContest")
        return addBugContestPlacement(providerMod, placement)
    end

    function API.givePokemon(speciesId, level, opts)
        return givePokemon(speciesId, level, opts)
    end

    function API.startWildBattle(speciesId, level, opts, onDone)
        return startWildBattle(speciesId, level, opts, onDone)
    end

    function API.registerGift(providerMod, spec)
        requireCapability("gifts")
        assert(type(spec) == "table", "Expanded Species: gift definition is required")
        assert(type(spec.species) == "string" and spec.species ~= "",
            "Expanded Species: gift species id is required")
        assert(isInteger(spec.level) and spec.level <= 100,
            "Expanded Species: gift level must be an integer from 1 to 100")
        assert(spec.form == nil or (type(spec.form) == "string" and spec.form ~= ""),
            "Expanded Species: gift form must be a string id")
        return registerScriptHelper(providerMod, "gift", spec)
    end

    function API.registerStationaryEncounter(providerMod, spec)
        requireCapability("scriptedStationary")
        assert(type(spec) == "table",
            "Expanded Species: stationary definition is required")
        assert(type(spec.species) == "string" and spec.species ~= "",
            "Expanded Species: stationary species id is required")
        assert(isInteger(spec.level) and spec.level <= 100,
            "Expanded Species: stationary level must be an integer from 1 to 100")
        assert(spec.form == nil or (type(spec.form) == "string" and spec.form ~= ""),
            "Expanded Species: stationary form must be a string id")
        return registerScriptHelper(providerMod, "stationary", spec)
    end

    function API.registerTrainerEncounter(providerMod, spec)
        requireCapability("scriptedTrainers")
        assert(type(spec) == "table",
            "Expanded Species: trainer definition is required")
        assert(type(spec.id) == "string" and spec.id ~= "",
            "Expanded Species: trainer helper id is required")
        assert(type(spec.party) == "table" and #spec.party > 0,
            "Expanded Species: trainer party must be a non-empty list")
        for index, member in ipairs(spec.party) do
            assert(type(member) == "table",
                "Expanded Species: trainer party row " .. index .. " must be a table")
            assert(type(member.species) == "string" and member.species ~= "",
                "Expanded Species: trainer party row " .. index .. " needs species")
            assert(isInteger(member.level) and member.level <= 100,
                "Expanded Species: trainer party row " .. index
                    .. " level must be 1 to 100")
            assert(member.form == nil
                    or (type(member.form) == "string" and member.form ~= ""),
                "Expanded Species: trainer party row " .. index
                    .. " form must be a string id")
        end
        local trainerType = spec.trainerType or "TRAINERTYPE_NORMAL"
        assert(TRAINER_TYPES[trainerType],
            "Expanded Species: unknown Gen 2 trainerType " .. tostring(trainerType))
        local trainers = providerMod and providerMod.content
            and providerMod.content.trainers
        local commands = providerMod and providerMod.content
            and providerMod.content.commands
        assert(type(trainers) == "table" and type(trainers.register) == "function",
            "Expanded Species: provider mod has no trainers content registry")
        assert(type(commands) == "table" and type(commands.register) == "function",
            "Expanded Species: provider mod has no commands content registry")

        local classId = spec.classId
            or (providerMod.id .. "_" .. spec.id .. "_CLASS"):upper()
        local memberId = spec.memberId
            or (providerMod.id .. "_" .. spec.id):upper()
        local registryParty = {}
        for index, member in ipairs(spec.party) do
            registryParty[index] = copy(member)
            registryParty[index].form = nil
        end
        local classRecord = {
            id = classId,
            name = spec.className or "TRAINER",
            pic = spec.pic,
            trueColor = spec.trueColor,
            baseMoney = spec.baseMoney or 30,
            encounterMusic = spec.encounterMusic,
            items = copy(spec.items or {}),
            attributes = copy(spec.attributes or {}),
            trainers = {
                {
                    id = memberId,
                    name = spec.trainerName or "CUSTOM",
                    trainerType = trainerType,
                    party = registryParty,
                },
            },
        }
        trainers:register(classId, classRecord)
        local helper = copy(spec)
        helper.classId = classId
        helper.memberId = memberId
        local row = registerScriptHelper(providerMod, "trainer", helper)
        return row, classRecord
    end

    function API.patchVanillaTrainer(providerMod, spec)
        requireCapability("vanillaTrainerPatches")
        assert(type(providerMod) == "table" and type(providerMod.id) == "string"
            and providerMod.id ~= "",
            "Expanded Species: trainer patch provider mod is required")
        assert(type(spec) == "table",
            "Expanded Species: vanilla trainer patch is required")
        assert(type(spec.id) == "string" and spec.id ~= "",
            "Expanded Species: vanilla trainer patch id is required")
        local classId = spec.class or spec.classId
        local memberId = spec.member or spec.memberId
        assert(type(classId) == "string" and classId ~= "",
            "Expanded Species: vanilla trainer class id is required")
        assert(type(memberId) == "string" and memberId ~= "",
            "Expanded Species: vanilla trainer member id is required")
        assert(type(spec.changes) == "table" and #spec.changes > 0,
            "Expanded Species: vanilla trainer changes must be a non-empty list")

        local changes = {}
        for index, source in ipairs(spec.changes) do
            assert(type(source) == "table",
                "Expanded Species: trainer change " .. index .. " must be a table")
            local action = source.action or "insert"
            assert(action == "insert" or action == "append" or action == "replace",
                "Expanded Species: trainer change " .. index
                    .. " action must be insert, append or replace")
            if action ~= "append" then
                assert(isInteger(source.position),
                    "Expanded Species: trainer change " .. index
                        .. " position must be a positive integer")
            end
            assert(type(source.species) == "string" and source.species ~= "",
                "Expanded Species: trainer change " .. index .. " needs species")
            assert(isInteger(source.level) and source.level <= 100,
                "Expanded Species: trainer change " .. index
                    .. " level must be 1 to 100")
            if source.item ~= nil then
                assert(type(source.item) == "string" and source.item ~= "",
                    "Expanded Species: trainer change " .. index
                        .. " item must be a string id")
            end
            if source.moves ~= nil then
                assert(type(source.moves) == "table",
                    "Expanded Species: trainer change " .. index
                        .. " moves must be a list")
                for moveIndex, moveId in ipairs(source.moves) do
                    assert(type(moveId) == "string" and moveId ~= "",
                        "Expanded Species: trainer change " .. index .. " move "
                            .. moveIndex .. " must be a string id")
                end
            end
            assert(source.form == nil
                    or (type(source.form) == "string" and source.form ~= ""),
                "Expanded Species: trainer change " .. index
                    .. " form must be a string id")
            changes[#changes + 1] = {
                action = action,
                position = action == "append" and nil or source.position,
                species = source.species,
                level = source.level,
                item = source.item,
                moves = copy(source.moves),
                form = source.form,
            }
        end

        local key = providerKey(providerMod, "vanilla_trainer", spec.id)
        assert(state.trainerPatches[key] == nil,
            "Expanded Species: duplicate vanilla trainer patch " .. spec.id)
        local record = {
            id = spec.id,
            provider = providerMod.id,
            class = classId,
            member = memberId,
            changes = changes,
        }
        state.trainerPatches[key] = record
        return copy(record)
    end

    function API.trainerPatches(classValue, memberValue)
        local classId, memberId = trainerTargetIds(classValue, memberValue)
        return copy(sortedTrainerPatches(classId, memberId))
    end

    function API.diagnoseTrainerPatches(classValue, memberValue)
        local errors, warnings = {}, {}
        local classId, memberId, class = trainerTargetIds(classValue, memberValue)
        local member
        if class then
            for _, row in ipairs(class.trainers or {}) do
                if row.id == memberId then member = row break end
            end
        end
        local game = liveGame()
        local data = game and game.data
        if data and not class then
            addIssue(errors, "class", "unknown trainer class " .. tostring(classId))
        elseif class and not member then
            addIssue(errors, "member", "unknown trainer member " .. tostring(memberId))
        elseif not data then
            addIssue(warnings, "runtime", "trainer data is not ready yet")
        end

        local patches = sortedTrainerPatches(classId, memberId)
        local size = member and #(member.party or {}) or nil
        local replacements = {}
        for _, patch in ipairs(patches) do
            for changeIndex, change in ipairs(patch.changes) do
                local path = patch.provider .. "/" .. patch.id
                    .. ".changes[" .. changeIndex .. "]"
                if data and data.pokemon and not data.pokemon[change.species] then
                    addIssue(errors, path .. ".species",
                        "unknown species " .. tostring(change.species))
                end
                if data and data.moves then
                    for moveIndex, moveId in ipairs(change.moves or {}) do
                        if not data.moves[moveId] then
                            addIssue(errors, path .. ".moves[" .. moveIndex .. "]",
                                "unknown move " .. tostring(moveId))
                        end
                    end
                end
                if change.item and data and data.items
                    and not data.items[change.item] then
                    addIssue(errors, path .. ".item",
                        "unknown item " .. tostring(change.item))
                end
                if size then
                    if change.action == "insert" then
                        if change.position > size + 1 then
                            addIssue(errors, path .. ".position",
                                "cannot insert at " .. change.position
                                    .. " when the composed party size is " .. size)
                        elseif size >= 6 then
                            addIssue(errors, path, "cannot exceed six Pokemon")
                        else
                            size = size + 1
                        end
                    elseif change.action == "append" then
                        if size >= 6 then
                            addIssue(errors, path, "cannot exceed six Pokemon")
                        else
                            size = size + 1
                        end
                    elseif change.position > size then
                        addIssue(errors, path .. ".position",
                            "cannot replace position " .. change.position
                                .. " when the composed party size is " .. size)
                    else
                        local claim = tostring(change.position)
                        if replacements[claim] then
                            addIssue(errors, path .. ".position",
                                "also replaced by " .. replacements[claim])
                        else
                            replacements[claim] = patch.provider .. "/" .. patch.id
                        end
                    end
                end
            end
        end
        return {
            ok = #errors == 0,
            class = classId,
            member = memberId,
            baseSize = member and #(member.party or {}) or nil,
            composedSize = size,
            patches = copy(patches),
            errors = errors,
            warnings = warnings,
        }
    end

    function API.registerTrade(providerMod, spec)
        requireCapability("scriptedTrades")
        assert(type(spec) == "table", "Expanded Species: trade definition is required")
        assert(type(spec.id) == "string" and spec.id ~= "",
            "Expanded Species: trade helper id is required")
        assert(type(spec.give) == "string" and spec.give ~= "",
            "Expanded Species: trade give species id is required")
        assert(type(spec.get) == "string" and spec.get ~= "",
            "Expanded Species: trade get species id is required")
        assert(spec.form == nil or (type(spec.form) == "string" and spec.form ~= ""),
            "Expanded Species: trade form must be a string id")
        local gender = TRADE_GENDERS[spec.gender or "either"]
        assert(gender, "Expanded Species: trade gender must be either, male or female")
        local dvs
        if spec.shiny then
            dvs = { 0xea, 0xaa }
        elseif type(spec.dvs) == "table" and #spec.dvs >= 2 then
            dvs = { spec.dvs[1], spec.dvs[2] }
        elseif type(spec.dvs) == "table" then
            local attack = tonumber(spec.dvs.attack) or 9
            local defense = tonumber(spec.dvs.defense) or 8
            local speed = tonumber(spec.dvs.speed) or 8
            local special = tonumber(spec.dvs.special) or 8
            for name, value in pairs({ attack = attack, defense = defense,
                speed = speed, special = special }) do
                assert(value % 1 == 0 and value >= 0 and value <= 15,
                    "Expanded Species: trade DV " .. name .. " must be 0 to 15")
            end
            dvs = { attack * 16 + defense, speed * 16 + special }
        else
            dvs = { 0x98, 0x88 }
        end
        assert(type(dvs[1]) == "number" and dvs[1] % 1 == 0
            and dvs[1] >= 0 and dvs[1] <= 255
            and type(dvs[2]) == "number" and dvs[2] % 1 == 0
            and dvs[2] >= 0 and dvs[2] <= 255,
            "Expanded Species: trade dvs must be two bytes")

        local row, helper = registerScriptHelper(providerMod, "trade", spec)
        local key = providerKey(providerMod, "trade", helper.id)
        state.trades[key] = {
            provider = providerMod,
            spec = helper,
            row = {
                give = helper.give,
                get = helper.get,
                nickname = helper.nickname,
                dvs = dvs,
                item = helper.item,
                otName = helper.otName or "CUSTOM",
                otId = helper.otId or 0,
                gender = gender,
                -- REQUESTS 1385 (Gemini 0.8.8 high, 0.8.9): the default must be a set the ROM
                -- has. "EXPANDED_SPECIES" is in no tradeTexts row, so TradeMenu errored on open
                -- ("tradeTexts has no TRADE_DIALOG_INTRO EXPANDED_SPECIES"). COLLECTOR is the
                -- first vanilla set (generated constants.lua tradeDialogOrder).
                dialog = helper.dialog or "TRADE_DIALOGSET_COLLECTOR",
                expandedSpeciesForm = helper.form,
            },
        }
        return row, copy(state.trades[key].row)
    end

    function API.virtualIndex(speciesId)
        return state.species[speciesId]
    end

    function API.all()
        return copy(state.order)
    end

    function API.nextIndex()
        return state.nextIndex
    end

    function API.owner(speciesId)
        local game = liveGame()
        local definition = game and game.data and game.data.pokemon
            and game.data.pokemon[speciesId]
        local marker = markerFor(definition)
        return marker and marker.provider or nil
    end

    function API.info(speciesId)
        local game = liveGame()
        local definition = game and game.data and game.data.pokemon
            and game.data.pokemon[speciesId]
        if not definition then return nil end
        local marker = markerFor(definition)
        return {
            id = speciesId,
            name = definition.name,
            dex = definition.dex,
            virtualIndex = state.species[speciesId],
            provider = marker and marker.provider or nil,
            custom = isCustomSpecies(definition),
            definition = copy(definition),
        }
    end

    function API.byProvider(provider)
        local wanted = type(provider) == "table" and provider.id or provider
        local out = {}
        for _, speciesId in ipairs(state.order) do
            if API.owner(speciesId) == wanted then out[#out + 1] = speciesId end
        end
        return out
    end

    function API.forms(speciesId)
        if not API.supports("cosmeticForms") then return {} end
        local game = liveGame()
        local definition = game and game.data and game.data.pokemon
            and game.data.pokemon[speciesId]
        local marker = markerFor(definition)
        return copy(marker and marker.forms or {})
    end

    function API.getForm(mon)
        if not API.supports("cosmeticForms") then return nil end
        if type(mon) ~= "table" then return nil end
        if mon.expandedForm ~= nil then return mon.expandedForm end
        local game = liveGame()
        local definition = game and game.data and game.data.pokemon
            and game.data.pokemon[mon.species]
        local marker = markerFor(definition)
        return marker and marker.defaultForm or nil
    end

    function API.setForm(mon, formId)
        requireCapability("cosmeticForms")
        return setMonForm(mon, formId)
    end

    function API.formInfo(mon)
        if not API.supports("cosmeticForms") then return nil end
        if type(mon) ~= "table" then return nil end
        local formId = API.getForm(mon)
        local form = formDefinition(mon.species, formId)
        if not form then return nil end
        return { id = formId, species = mon.species, definition = copy(form) }
    end

    function API.formScreenStatus()
        return copy(state.formBridge)
    end

    function API.nestScreenStatus()
        return copy(state.nestBridge)
    end

    function API.missingCount()
        local game = liveGame()
        local guardian = game and game.save and saveGuardian(game.save)
        return guardian and #guardian.missing or 0
    end

    function API.missingInfo()
        local game = liveGame()
        local guardian = game and game.save and saveGuardian(game.save)
        local out = {}
        for _, entry in ipairs(guardian and guardian.missing or {}) do
            if type(entry) == "table" then
                out[#out + 1] = {
                    sequence = entry.sequence,
                    species = entry.species
                        or (entry.mon and entry.mon.species),
                    provider = entry.provider,
                    name = entry.name,
                    source = copy(entry.source),
                }
            end
        end
        return out
    end

    function API.guardSave(save)
        local game = liveGame()
        return guardianPass(save or (game and game.save), game)
    end

    function API.checkpointProfile()
        local game = liveGame()
        local pokemon = game and game.data and game.data.pokemon
        return contentProfile(pokemon or {})
    end

    function API.compareCheckpointProfile(profile)
        return compareContentProfiles(profile, API.checkpointProfile())
    end

    function API.diagnose(speciesId)
        local errors, warnings = {}, {}
        local game = liveGame()
        local data = game and game.data
        local definition = data and data.pokemon and data.pokemon[speciesId]
        if not definition then
            addIssue(errors, "species", "is not present in the merged Pokemon registry")
            return { ok = false, id = speciesId, errors = errors, warnings = warnings }
        end
        if isCustomSpecies(definition) and not state.species[speciesId] then
            addIssue(errors, "virtualIndex", "was not allocated at game.ready")
        end
        if type(definition.spriteFront) ~= "string" then
            addIssue(errors, "spriteFront", "is missing")
        end
        if type(definition.spriteBack) ~= "string" then
            addIssue(errors, "spriteBack", "is missing")
        end
        if API.supports("customDex") then
            local dex = data.gen2Pokedex and data.gen2Pokedex.entries
            if isCustomSpecies(definition) and not (dex and dex[speciesId]) then
                addIssue(errors, "pokedex", "custom entry is missing")
            end
        end
        if isGen2() then
            local icons = data.gen2Icons and data.gen2Icons.species
            if not (icons and icons[speciesId]) then
                addIssue(warnings, "icon", "no party/box icon is installed")
            end
            local palettes = data.gen2Palettes and data.gen2Palettes.pokemon
            if not definition.trueColor and not (palettes and palettes[speciesId]) then
                addIssue(warnings, "palette", "no normal/shiny palette is installed")
            end
        end
        local cries = data.audio and data.audio.cries
        if not (cries and cries[speciesId]) then
            addIssue(warnings, "cry", "no cry is registered under the species id")
        end
        local marker = markerFor(definition)
        if API.supports("cosmeticForms")
            and marker and type(marker.forms) == "table" then
            if marker.defaultForm and not marker.forms[marker.defaultForm] then
                addIssue(errors, "defaultForm", "does not name a declared form")
            end
            for formId, form in pairs(marker.forms) do
                if type(form) == "table" and form.palette ~= nil then
                    addIssue(warnings, "forms." .. tostring(formId) .. ".palette",
                        "is not applied per mon by gen1recomp 0.1.94; use true-color form art")
                end
            end
        end
        for index, evolution in ipairs(definition.evolutions or {}) do
            local field = isGen2() and "into" or "species"
            local target = evolution[field]
            if not (data.pokemon and data.pokemon[target]) then
                addIssue(errors, "evolutions[" .. index .. "]." .. field,
                    "unknown species " .. tostring(target))
            end
        end
        return {
            ok = #errors == 0,
            id = speciesId,
            errors = errors,
            warnings = warnings,
            info = API.info(speciesId),
        }
    end

    function API.compatibilityReport(provider)
        local wanted = type(provider) == "table" and provider.id or provider
        local missing = {}
        for _, row in ipairs(API.missingInfo()) do
            if not wanted or row.provider == wanted then
                missing[#missing + 1] = row
            end
        end
        local report = {
            ok = true,
            framework = { id = mod.id, version = VERSION, api = API_VERSION },
            game = (liveGame() and liveGame().save
                and liveGame().save.version) or "gen2",
            provider = wanted,
            species = {},
            encounters = {},
            trainerPatches = {},
            missing = missing,
            checkpoint = API.checkpointProfile(),
            formScreens = API.formScreenStatus(),
            nestScreen = API.nestScreenStatus(),
            errors = {},
            warnings = {},
        }
        local okVersion, Version = pcall(require, "src.core.Version")
        if okVersion and type(Version) == "table" then
            report.engine = Version.engine
            report.modApi = Version.modApi
            report.saveFormat = Version.saveFormat
        end

        local ids = wanted and API.byProvider(wanted) or API.all()
        for _, speciesId in ipairs(ids) do
            local diagnosis = API.diagnose(speciesId)
            report.species[#report.species + 1] = diagnosis
            for _, issue in ipairs(diagnosis.errors or {}) do
                report.errors[#report.errors + 1] = speciesId .. ": "
                    .. issue.path .. " " .. issue.message
            end
            for _, issue in ipairs(diagnosis.warnings or {}) do
                report.warnings[#report.warnings + 1] = speciesId .. ": "
                    .. issue.path .. " " .. issue.message
            end
        end

        local function collect(value, kind, seen)
            if type(value) ~= "table" then return end
            if type(value.provider) == "string" and type(value.species) == "string"
                and (not wanted or value.provider == wanted) then
                local identity = value.key or table.concat({ kind,
                    value.provider, value.species, tostring(value.map or "-"),
                    tostring(value.rod or "-"), tostring(value.time or "-") }, "|")
                if not seen[identity] then
                    seen[identity] = true
                    local row = copy(value)
                    row.kind = kind
                    report.encounters[#report.encounters + 1] = row
                end
                return
            end
            for _, child in pairs(value) do collect(child, kind, seen) end
        end
        local seenEncounters = {}
        for _, kind in ipairs({ "grass", "water", "swarmGrass", "swarmWater",
                "fishing", "bugContest" }) do
            collect(state.encounters[kind], kind, seenEncounters)
        end
        table.sort(report.encounters, function(left, right)
            return tostring(left.key or "") < tostring(right.key or "")
        end)

        for _, patch in pairs(state.trainerPatches) do
            if not wanted or patch.provider == wanted then
                report.trainerPatches[#report.trainerPatches + 1] = copy(patch)
            end
        end
        table.sort(report.trainerPatches, function(left, right)
            if left.provider ~= right.provider then return left.provider < right.provider end
            return left.id < right.id
        end)

        if #report.missing > 0 then
            report.warnings[#report.warnings + 1] = tostring(#report.missing)
                .. " custom Pokemon are in hidden safe storage"
        end
        report.ok = #report.errors == 0 and #report.missing == 0
        return report
    end

    function API.formatCompatibilityReport(provider)
        local report = API.compatibilityReport(provider)
        local lines = {
            ("Expanded Species %s / engine %s / API %d")
                :format(VERSION, tostring(report.engine or "unknown"), API_VERSION),
            ("Provider: %s"):format(tostring(report.provider or "all enabled packs")),
            ("Species: %d; encounters: %d; trainer patches: %d")
                :format(#report.species, #report.encounters, #report.trainerPatches),
            ("Hidden missing Pokemon: %d"):format(#report.missing),
            ("Gen 2 form screen bridge: %s")
                :format(report.formScreens.installed and "installed" or "unavailable"),
            ("Gen 2 Pokedex nest bridge: %s")
                :format(report.nestScreen.installed and "installed" or "unavailable"),
            report.ok and "STATUS: COMPATIBLE" or "STATUS: NEEDS ATTENTION",
        }
        for _, message in ipairs(report.errors) do
            lines[#lines + 1] = "ERROR: " .. message
        end
        for _, message in ipairs(report.warnings) do
            lines[#lines + 1] = "WARNING: " .. message
        end
        return table.concat(lines, "\n"), report
    end

    function API.helperComplete(providerMod, kind, id)
        return saveGet(providerMod, saveKey(kind, id), false) == true
    end

    function API.resetHelper(providerMod, kind, id)
        saveSet(providerMod, saveKey(kind, id), false)
        return true
    end


    local function selectedForm(context)
        if not isGen2() then return nil end
        local speciesId = context and context.species
        return formSelection(context and context.data, speciesId,
            context and context.mon)
    end

    wrapHook("pokemon.sprite", function(next_, path, context)
        local form = selectedForm(context)
        if form then
            local field = context.side == "back" and "spriteBack" or "spriteFront"
            if type(form[field]) == "string" and form[field] ~= "" then
                path = form[field]
            end
            if form.trueColor ~= nil then context.trueColor = form.trueColor == true end
        end
        return next_(path, context)
    end)

    wrapHook("pokemon.icon", function(next_, path, context)
        -- REQUESTS 1383 (ChatGPT 0.8.8 medium, 0.8.9): an unhatched egg keeps ICON_EGG; the party
        -- menu passes the real egg record, and its form icon gave the species away.
        local mon = type(context) == "table" and context.mon
        if type(mon) == "table" and (mon.isEgg or mon.species == "EGG") then
            return next_(path, context)
        end
        local form = selectedForm(context)
        if form and type(form.icon) == "string" and form.icon ~= "" then
            path = form.icon
            -- ...and a full-colour form icon says so, as the sprite hook does, so the party
            -- menu does not tint it with the ordinary party palette.
            if form.trueColor ~= nil then context.trueColor = form.trueColor == true end
        end
        return next_(path, context)
    end)

    wrapHook("trainer.party", applyTrainerPatches)

    -- ChatGPT 0.8.6 medium (0.8.9): a provider the loader rolled back (it failed later in its
    -- entry chunk) leaves its placement in the framework's own table; the species filter in
    -- customEncounter only tests the species, which a vanilla target still passes. Drop any
    -- placement whose provider is not loaded.
    local function livePlacements(pool)
        local out = {}
        for _, placement in ipairs(pool or {}) do
            if type(placement) == "table" and (placement.provider == nil
                or providerActive(placement.provider)) then
                out[#out + 1] = placement
            end
        end
        return out
    end

    wrapHook("encounter.roll", function(next_, tables, context)
        local rolled = next_(tables, context)
        if type(context) ~= "table" then return rolled end

        local live = liveGame()
        local pokemon = context.data and context.data.pokemon
            or (live and live.data and live.data.pokemon)
        if context.kind == "contest" then
            if not API.supports("extendedBugContest") then return rolled end
            local pool = livePlacements(state.encounters.bugContest)
            if #pool == 0 then return rolled end
            return customContestEncounter(pool, context.rng, pokemon) or rolled
        end
        if not rolled or type(tables) ~= "table" then return rolled end

        local kind = context.terrain
        if kind ~= "grass" and kind ~= "water" then
            return rolled
        end
        local mapId = context.mapId
        if type(mapId) ~= "string" then
            return rolled
        end

        local time
        if kind == "grass" then
            time = context.daytime == "DARK" and "NITE"
                or (context.daytime or "DAY")
        end
        local pool = {}
        for _, placement in ipairs(encounterPool(kind, mapId, time) or {}) do
            pool[#pool + 1] = placement
        end
        local baseTables = context.data and context.data.gen2Encounters
        local activeSwarm = isGen2()
            and type(baseTables) == "table" and tables ~= baseTables
            and type(tables[kind]) == "table"
            and type(baseTables[kind]) == "table"
            and tables[kind][mapId] ~= baseTables[kind][mapId]
        if activeSwarm then
            local swarmKind = kind == "grass" and "swarmGrass" or "swarmWater"
            for _, placement in ipairs(encounterPool(swarmKind, mapId, time) or {}) do
                pool[#pool + 1] = placement
            end
        end
        pool = livePlacements(pool)
        if #pool == 0 then return rolled end

        return customEncounter(pool, context.rng, pokemon) or rolled
    end)

    wrapHook("encounter.fishing", function(next_, rod, mapId, candidates,
            context)
        local rolled = next_(rod, mapId, candidates, context)
        if not API.supports("extendedFishing") then return rolled end
        local byRod = state.encounters.fishing[mapId]
        local pool = byRod and byRod[FISHING_RODS[rod] or rod]
        if not pool or #pool == 0 then return rolled end
        local daytime = context and (context.tod or context.daytime)
        daytime = FISHING_TIMES[daytime]
        if daytime then
            local active = {}
            for _, placement in ipairs(pool) do
                if placement.times == nil
                    or arrayContains(placement.times, daytime) then
                    active[#active + 1] = placement
                end
            end
            pool = active
        end
        pool = livePlacements(pool)
        if #pool == 0 then return rolled end
        local pokemon = context and context.data and context.data.pokemon
        return customEncounter(pool, context and context.rng, pokemon) or rolled
    end)

    local function translated(source)
        local ok, Strings = pcall(require, "src.core.Strings")
        if ok and type(Strings) == "table" and type(Strings.lookup) == "function" then
            return Strings.lookup(source)
        end
        return source
    end

    local function showGuardianNotice(notice, game)
        if not notice or (notice.quarantined <= 0 and notice.restored <= 0) then
            return false
        end
        game = game or liveGame()
        local world = game and game.world
        if not (world and type(world.showText) == "function") then return false end
        local pages = {}
        if notice.quarantined > 0 then
            pages[#pages + 1] = tostring(notice.quarantined) .. " "
                .. translated("CUSTOM POKEMON")
            pages[#pages + 1] = translated("MOVED TO SAFE") .. "\n"
                .. translated("STORAGE.")
        end
        if notice.restored > 0 then
            pages[#pages + 1] = tostring(notice.restored) .. " "
                .. translated("CUSTOM POKEMON")
            pages[#pages + 1] = translated("RESTORED.")
        end
        if notice.remaining > 0 then
            pages[#pages + 1] = translated("RE-ENABLE THEIR") .. "\n"
                .. translated("SPECIES PACKS TO")
            pages[#pages + 1] = translated("RESTORE THEM.")
        end
        -- TextBox.paginate only treats \f as an A-button page break;
        -- <NEXT> is a ROM charmap token and renders literally here.
        -- Engine source: src/render/TextBox.lua:184-220.
        world:showText(table.concat(pages, "\f"))
        return true
    end

    -- 0.10.0: the conditions an EVOLVE_ES row needs, read in the evolution.check hook.
    -- Every condition must hold; an unknown one refuses (a newer definition on an older
    -- runtime must not evolve on a half-read rule). See ensureEvolutionSupport.
    local function isNightTime(timeOfDay)
        return timeOfDay == "NITE" or timeOfDay == "NITE_F" or timeOfDay == "night"
    end
    local function partyOf(game)
        return game and game.save and game.save.party or {}
    end
    local function overworldWeather()
        -- exchange/CONTRACTS.md "Battle weather from the map": Johto Seasons' storm on this map
        -- right now, nil without Seasons or on a clear day. Ungated, through pcall.
        for _, id in ipairs({ "seasons", "seasonprobe" }) do
            local other = type(mod.find) == "function" and mod.find(id) or nil
            local fn = other and other.exports and other.exports.battle_weather
            if type(fn) == "function" then
                local ok, weather = pcall(fn)
                if ok then return weather end
            end
        end
        return nil
    end
    -- Wurmple's real split reads a hidden number fixed when the Pokemon is made (its
    -- personality value). Gen 2 keeps none, so the hidden number is its DVs, which are also
    -- fixed at birth and never shown: the same Wurmple always takes the same branch.
    local function hiddenHalf(mon)
        local dv = type(mon.dvs) == "table" and mon.dvs or {}
        local value = (((dv.attack or 0) * 16 + (dv.defense or 0)) * 16 + (dv.speed or 0)) * 16
            + (dv.special or 0)
        return (value % 10) < 5 and "low" or "high"
    end
    local CONDITIONS = {
        minHappiness = function(want, mon) return (mon.happiness or 0) >= want end,
        time = function(want, _, ctx)
            local night = isNightTime(ctx.timeOfDay)
            if want == "night" then return night end
            if want == "day" then return not night end
            return false
        end,
        gender = function(want, mon, _, data)
            local ok, Breeding = pcall(require, "src.core.gen2.Breeding")
            return ok and Breeding.genderOf(data, mon) == want
        end,
        knowsMove = function(want, mon)
            for _, move in ipairs(type(mon.moves) == "table" and mon.moves or {}) do
                local id = type(move) == "table" and move.id or move
                if id == want then return true end
            end
            return false
        end,
        knowsMoveType = function(want, mon, _, data)
            local moves = data and data.moves or {}
            for _, move in ipairs(type(mon.moves) == "table" and mon.moves or {}) do
                local id = type(move) == "table" and move.id or move
                if moves[id] and moves[id].type == want then return true end
            end
            return false
        end,
        partySpecies = function(want, mon, _, _, game)
            for _, other in ipairs(partyOf(game)) do
                if other ~= mon and not other.isEgg and other.species == want then return true end
            end
            return false
        end,
        partyType = function(want, mon, _, data, game)
            for _, other in ipairs(partyOf(game)) do
                local def = other ~= mon and not other.isEgg and data.pokemon[other.species]
                for _, typeId in ipairs(def and def.types or {}) do
                    if typeId == want then return true end
                end
            end
            return false
        end,
        weather = function(want)
            local now = overworldWeather()
            for _, w in ipairs(type(want) == "table" and want or { want }) do
                if now == w then return true end
            end
            return false
        end,
        hiddenHalf = function(want, mon) return hiddenHalf(mon) == want end,
        moveUses = function(want, mon)
            local used = type(mon.expandedSpeciesMoveUses) == "table" and mon.expandedSpeciesMoveUses or {}
            return type(want) == "table" and (used[want.move] or 0) >= (want.count or 1)
        end,
    }
    local function evolutionConditionsMet(data, mon, entry, ctx, game)
        ctx = ctx or {}
        -- EvolveAfterBattle's gates for a level-up evolution: nothing during a link, nothing
        -- while a stone is being used, the level, and the Everstone.
        if ctx.link then return false, "linked" end
        if ctx.force then return false, "forced" end
        if (mon.level or 1) < (entry.level or 0) then return false, "level" end
        if mon.item == "EVERSTONE" then return false, "everstone" end
        local def = data and data.pokemon and data.pokemon[mon.species]
        local all = def and type(def.evolutionConditions) == "table" and def.evolutionConditions or {}
        for key, want in pairs(type(all[entry.into]) == "table" and all[entry.into] or {}) do
            local test = CONDITIONS[key]
            if not test then return false, "unknown condition " .. tostring(key) end
            local ran, met = pcall(test, want, mon, ctx, data, game)
            if not (ran and met) then return false, key end
        end
        return true
    end
    API.evolutionConditionsMet = evolutionConditionsMet

    -- 0.10.1: form changes that alter stats (developer 2026-12-12, Desk key species-118-deoxys-forms:
    -- "Real forms, can change"). Each form is its own species record with its own stats; a change swaps
    -- the species inside one group and rebuilds the record the way Evolution.apply does
    -- (src/core/gen2/Evolution.lua): same level, experience, DVs, stat experience, moves, item,
    -- friendship, nickname and catch data, stats recomputed, HP kept as damage taken. It is NOT an
    -- evolution: no pokemon.evolved event and no Pokedex entry beyond seen/caught of the new form.
    -- WHAT triggers it in the world is the developer's (a Desk card); this is the mechanism only.
    API.FORM_GROUPS = {
        DEOXYS = { "DEOXYS", "DEOXYS_ATTACK", "DEOXYS_DEFENSE", "DEOXYS_SPEED" },
    }
    local function formGroupOf(speciesId)
        for group, members in pairs(API.FORM_GROUPS) do
            for _, id in ipairs(members) do
                if id == speciesId then return group, members end
            end
        end
        return nil
    end
    API.formGroupOf = formGroupOf

    -- -> the rebuilt record (the caller puts it where the old one was), or nil, why
    function API.changeSpeciesForm(data, mon, toSpecies)
        if type(mon) ~= "table" or mon.isEgg then return nil, "not a Pokemon" end
        local group = formGroupOf(mon.species)
        if not group or formGroupOf(toSpecies) ~= group then return nil, "not the same form group" end
        if toSpecies == mon.species then return nil, "already that form" end
        local def = data and data.pokemon and data.pokemon[toSpecies]
        if not def then return nil, toSpecies .. " is not loaded" end
        local okM, Mon = pcall(require, "src.battle.gen2.Mon")
        local okE, Evolution = pcall(require, "src.core.gen2.Evolution")
        if not (okM and okE) then return nil, "no Gen 2 Mon" end
        local level = mon.level or 1
        local stats = Mon.stats(def.baseStats, mon.dvs, level, mon.statExp)
        local previousMax = mon.maxHp or (mon.stats and mon.stats.hp) or stats.hp
        local hp = math.max(0, math.min(stats.hp, (mon.hp or previousMax) + (stats.hp - previousMax)))
        local changed = Mon.new(data, toSpecies, level, {
            dvs = mon.dvs, statExp = mon.statExp, moves = mon.moves, hp = hp, item = mon.item,
            happiness = mon.happiness, nickname = Evolution.keptNickname(data, mon),
        })
        if not changed then return nil, "Mon.new refused " .. toSpecies end
        for key, value in pairs(mon) do
            if Evolution.MON_FIELDS[key] == nil then changed[key] = value end
        end
        changed.experience = mon.experience
        changed.status = mon.status
        changed.caughtLevel, changed.caughtTime = mon.caughtLevel, mon.caughtTime
        changed.caughtLocation, changed.caughtByGender = mon.caughtLocation, mon.caughtByGender
        local game = liveGame()
        if game and game.save and type(Evolution.markPokedex) == "function" then
            pcall(Evolution.markPokedex, game.save, toSpecies)
        end
        return changed
    end

    wrapHook("evolution.check", function(next_, data, mon, entry, ctx, ...)
        if type(entry) == "table" and entry.method == ES_EVOLVE and type(mon) == "table" then
            return (evolutionConditionsMet(data, mon, entry, ctx, liveGame())) and true or false
        end
        return next_(data, mon, entry, ctx, ...)
    end)

    -- Stantler's Wyrdeer line counts a move's uses (moveUses). Only moves some evolution
    -- counts are tracked, only on the player's side, on the party record itself (the battle's
    -- player mon is the party table: src/battle/gen2/Battle.lua self.player = self.party[i]).
    onEvent("battle.move_used", function(payload)
        local user, game = payload and payload.user, liveGame()
        if type(user) ~= "table" or payload.side ~= "player" or not (game and game.data) then return end
        local def = game.data.pokemon and game.data.pokemon[user.species]
        for _, conds in pairs(def and type(def.evolutionConditions) == "table" and def.evolutionConditions or {}) do
            local want = type(conds) == "table" and conds.moveUses
            if type(want) == "table" and want.move == payload.moveId then
                user.expandedSpeciesMoveUses = type(user.expandedSpeciesMoveUses) == "table"
                    and user.expandedSpeciesMoveUses or {}
                user.expandedSpeciesMoveUses[want.move] = (user.expandedSpeciesMoveUses[want.move] or 0) + 1
                return
            end
        end
    end)

    -- Nincada's shed: when it evolves into the row named by evolutionShed.when, a second
    -- Pokemon (Shedinja) appears in the party if there is room and a Poke Ball in the bag,
    -- which is used up. It keeps Nincada's level, DVs, stat experience and moves, and holds
    -- nothing (Gen 3+ shedding).
    onEvent("pokemon.evolved", function(payload)
        local game = liveGame()
        local data, save = game and game.data, game and game.save
        local evolved = payload and payload.mon
        local fromDef = data and data.pokemon and data.pokemon[payload and payload.fromSpecies]
        local shed = fromDef and type(fromDef.evolutionShed) == "table" and fromDef.evolutionShed
        if not (shed and evolved and save and payload.toSpecies == shed.when) then return end
        local party = save.party or {}
        local ball = shed.ball or "POKE_BALL"
        save.inventory = save.inventory or {}
        if #party >= 6 or (save.inventory[ball] or 0) < 1 or not data.pokemon[shed.into] then return end
        local okM, Mon = pcall(require, "src.battle.gen2.Mon")
        if not okM then return end
        local moves = {}
        for i, move in ipairs(evolved.moves or {}) do moves[i] = copy(move) end
        local shell = Mon.new(data, shed.into, evolved.level or 1, {
            dvs = copy(evolved.dvs), statExp = copy(evolved.statExp), moves = moves,
        })
        if not shell then return end
        local left = save.inventory[ball] - 1
        save.inventory[ball] = left > 0 and left or nil
        party[#party + 1] = shell
        save.party = party
        local okE, Evolution = pcall(require, "src.core.gen2.Evolution")
        if okE and type(Evolution.markPokedex) == "function" then pcall(Evolution.markPokedex, save, shed.into) end
    end)

    onEvent("save.created", function(context)
        guardianPass(context and context.save, liveGame())
    end)

    onEvent("save.loading", function(context)
        local result = guardianPass(context and context.raw, liveGame())
        state.guardianNotice = result
        if result.quarantined > 0 then
            mod.log:warn("Expanded Species protected %d missing Pokemon; %d remain hidden",
                result.quarantined, result.remaining)
        elseif result.restored > 0 then
            mod.log:info("Expanded Species restored %d Pokemon from hidden storage",
                result.restored)
        end
    end)

    onEvent("save.writing", function(context)
        guardianPass(context and context.save, liveGame())
    end)

    onEvent("save.loaded", function(context)
        local notice = state.guardianNotice
        state.guardianNotice = nil
        showGuardianNotice(notice, liveGame())
    end)

    onEvent("checkpoint.restored", function(context)
        local game = context and context.game or liveGame()
        local result = guardianPass(game and game.save, game)
        local compatibility = result.compatibility or {}
        if #compatibility.missing > 0 or #compatibility.changed > 0 then
            mod.log:warn("Expanded Species checkpoint content changed: %d missing, %d reassigned",
                #compatibility.missing, #compatibility.changed)
        end
        if result.quarantined > 0 then
            mod.log:warn("Expanded Species protected %d Pokemon after checkpoint restore",
                result.quarantined)
        end
        if context and context.kind == "overworld" then
            showGuardianNotice(result, game)
        end
    end)

    onEvent("game.ready", function(context)
        local game = context and context.game or mod.game
        state.activeGame = game
        applyFullBaseExp(game and game.data)
        reconcile(game)
        if isGen2() then
            installFormBridge()
            installNestBridge()
        end
    end)

    -- The copy's own implementation, so an elected embedded runner can be
    -- queried by the others (the framework, always runner when installed,
    -- is reached through its own exports).
    local impl = {}
    for name, value in pairs(API) do impl[name] = value end
    SELF.api = impl

    if EMBEDDED then
        -- Calls made while the host's own entry chunk runs register into
        -- shared data and stay local; everything else answers from the
        -- elected runner, which is the copy that allocated and guards.
        local LOCAL = {
            api_version = true, latest_api_version = true, version = true,
            owns = true, decorates = true, capabilities = true, supports = true,
            supportsApi = true, getApi = true, requireCapabilities = true,
            preflight = true, register = true, registerAll = true,
            registerShared = true,
        }
        for name, value in pairs(impl) do
            if type(value) == "function" and not LOCAL[name] then
                API[name] = function(...)
                    local elected = runner()
                    local target = elected.api or impl
                    return target[name](...)
                end
            end
        end
        for _, name in ipairs(EMBEDDED_FEATURE_APIS) do
            API[name] = function()
                error("Expanded Species: " .. name .. " needs the Expanded Species"
                    .. " mod installed; an embedded runtime carries species only", 2)
            end
        end
        API.embedded = true
        mod.log:info("Expanded Species runtime %s embedded in %s", VERSION, tostring(mod.id))
        return API
    end

    -- From here on: the installed Expanded Species only. An embedded copy has returned above.

    -- 0.11.0 (REQUESTS 2967; developer 2026-12-17: "one species mod", "1) expanded species", "yes by
    -- family"): Expanded Species registers every ACTIVE FAMILY from its own files. Active = the family of
    -- every catalog species a Live mod places, plus the row 2956 evolutions and babies; the list is
    -- species/active.lua, generated with the files by tools/sync_species.py. Gen 2 only.
    -- A pack that still bundles one of these registers it too: identical catalog data is SHARED, not
    -- refused (registerShared above). Expanded Species loads after every pack (priority 1000; engine
    -- src/mods/Loader.lua:72, priority ascending), so where a pack's record already exists its icon shape
    -- (icon / iconFallback / none) is taken as it is: those are the only fields the packs set differently
    -- (Indigo main.lua ~2809, Quest Pack suite_species.lua 57-59, Airships main.lua 0.1.17), and
    -- sameSpeciesData compares them.
    local registeredHere = {}
    -- No icon art in the catalog: the closest generic Crystal icon, the developer's own picks (2026-11-06,
    -- "for party icons we use the generic ones anyway so just pick closest"), exactly as Johto Quest Pack
    -- registers them (suite_species.lua NO_ICON). Expanded Species loads before the packs, so its record must
    -- equal theirs or theirs is refused (game run 2026-12-17: JQP refused these five).
    local ICON_FALLBACK = { SLAKOTH = "SNORLAX", ZIGZAGOON = "SENTRET", VIGOROTH = "TEDDIURSA",
        SLAKING = "SNORLAX", LINOONE = "FURRET" }
    API.activeSpecies = function() return copy(registeredHere) end
    local function reportLoad(message)
        local ok, Runtime = pcall(require, "src.mods.Runtime")
        if ok and type(Runtime) == "table" and type(Runtime.reportError) == "function" then
            pcall(Runtime.reportError, mod.id, message)
        end
    end
    if activeGeneration() == 2 then
        local rowsOk, rows = pcall(function()
            return assert(load(assert(mod:read("species/active.lua")), "species/active.lua"))()
        end)
        if not rowsOk or type(rows) ~= "table" then
            reportLoad("SPECIES LIST\n" .. tostring(rows))
            rows = {}
        end
        local registry = mod.content and mod.content.pokemon
        for _, row in ipairs(rows) do
            local okRow, why = pcall(function()
                local def = assert(load(assert(mod:read(row.file)), row.file)())[1]
                -- A row with no art (artFrom: Pikablu, Raiblu) keeps the definition's own picture rule.
                if row.front then def.spriteFront = mod.assets:path(row.front) end
                if row.back then def.spriteBack = mod.assets:path(row.back) end
                if type(def.anim) == "table" and row.anim then
                    def.anim.sheet = mod.assets:path(row.anim)
                end
                local current = registry and registry:get(def.id)
                if type(current) == "table" then
                    if type(current.icon) == "table" then
                        def.icon = copy(current.icon)
                        if row.icon then def.icon.image = mod.assets:path(row.icon) end
                    else
                        def.icon = nil
                    end
                    def.iconFallback = current.iconFallback
                elseif row.icon then
                    def.icon = { image = mod.assets:path(row.icon), frames = 2, width = 16, height = 32 }
                else
                    def.iconFallback = def.iconFallback or ICON_FALLBACK[def.id]
                end
                local rec, how = API.registerShared(mod, def)
                if rec then registeredHere[def.id] = how
                else reportLoad("SPECIES " .. tostring(row.id) .. "\n" .. tostring(how)) end
            end)
            if not okRow then reportLoad("SPECIES " .. tostring(row.id) .. "\n" .. tostring(why)) end
        end

        -- 0.11.0 (REQUESTS 2956, developer 2026-12-16: babies "1) Yes"): incense babies. The real rule is
        -- pokefirered src/daycare.c AlterEggSpeciesWithIncenseItem (ported in engine
        -- src/core/game3/breeding.lua:396), kept by the newer games for every incense baby: the egg is the
        -- baby only when EITHER parent holds that baby's incense, and the incense is not used up; otherwise
        -- the middle stage, as before. Crystal's GetPreEvolution walk (engine src/core/gen2/Breeding.lua
        -- baseForm, ~421) reaches a registered baby on its own, so without this every Marill egg would hatch
        -- Azurill. Installed here only (never by an embedded copy), once per load (stash-originals), and
        -- inert for a baby that is not registered. Engine seam: Breeding.eggSpecies (Breeding.lua:435),
        -- called only by makeEgg (Breeding.lua:580) when the Day-Care makes a new egg; an egg that exists
        -- already keeps its species (Breeding.hatch builds from egg.species).
        local INCENSE = {
            AZURILL = { adult = "MARILL", item = "SEA_INCENSE" },
            BONSLY = { adult = "SUDOWOODO", item = "ROCK_INCENSE" },
            MIME_JR = { adult = "MR__MIME", item = "ODD_INCENSE" },
            HAPPINY = { adult = "CHANSEY", item = "LUCK_INCENSE" },
            MUNCHLAX = { adult = "SNORLAX", item = "FULL_INCENSE" },
            MANTYKE = { adult = "MANTINE", item = "WAVE_INCENSE" },
        }
        local okB, Breeding = pcall(require, "src.core.gen2.Breeding")
        if okB and type(Breeding) == "table" and type(Breeding.eggSpecies) == "function" then
            Breeding._expandedSpeciesOriginals = Breeding._expandedSpeciesOriginals
                or { eggSpecies = Breeding.eggSpecies }
            local original = Breeding._expandedSpeciesOriginals.eggSpecies
            local babyOf = {}
            for baby, rule in pairs(INCENSE) do babyOf[rule.adult] = baby end
            local function holds(mon, item) return type(mon) == "table" and mon.item == item end
            Breeding.eggSpecies = function(data, mon1, mon2, rng, ...)
                local species, slot = original(data, mon1, mon2, rng, ...)
                local pokemon = type(data) == "table" and data.pokemon
                if type(pokemon) ~= "table" then return species, slot end
                local rule = INCENSE[species]
                if rule and pokemon[rule.adult] then
                    if not (holds(mon1, rule.item) or holds(mon2, rule.item)) then species = rule.adult end
                    return species, slot
                end
                -- A baby whose own evolution is an item row elsewhere (Happiny's Oval Stone, Modern
                -- Battles gap_items.lua) is not reached by the walk.
                local baby = babyOf[species]
                if baby and pokemon[baby] and (holds(mon1, INCENSE[baby].item)
                    or holds(mon2, INCENSE[baby].item)) then
                    species = baby
                end
                return species, slot
            end
        else
            reportLoad("BREEDING\nno eggSpecies seam")
        end
    end

    -- 0.11.0 (REQUESTS 2967): in-game artist credits, framework only. The species art shipped here is
    -- credited to its artists on the shared CREDITS screen. lib/credits.lua is Credits Book's shared code
    -- byte for byte; lib/credits_data.lua is GENERATED (exchange/credits_table.py --mod Expanded-Species);
    -- neither is edited here. Same call as Indigo 1.1.89. A failure is reported, never fatal.
    do
        local okCredits, why = pcall(function()
            local function module(path)
                return assert(load(assert(mod:read(path)), "@" .. mod.id .. "/" .. path))()
            end
            module("lib/credits.lua").attach(mod, module("lib/credits_data.lua"))
        end)
        if not okCredits then reportLoad("CREDITS\n" .. tostring(why)) end
    end

    mod.log:info("Expanded Species %s loaded", VERSION)
end
