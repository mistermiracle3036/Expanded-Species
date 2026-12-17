local function fail(message)
    error("TEST FAILED: " .. message, 2)
end

local function expect(condition, message)
    if not condition then
        fail(message)
    end
end

local function expectEqual(actual, expected, message)
    if actual ~= expected then
        fail(string.format("%s (expected %s, got %s)",
            message, tostring(expected), tostring(actual)))
    end
end

local readyCallback
local eventCallbacks = {}
local encounterRollHook
local fishingHook
local trainerPartyHook
local spriteHook
local iconHook
local logs = {}
local framework = {
    id = "expanded_species",
    exports = {},
    events = {},
    hooks = {},
    log = {},
}

eventPriorities = {}
function framework.events:on(eventName, callback, priority)
    expect(eventCallbacks[eventName] == nil,
        "framework should subscribe once to " .. tostring(eventName))
    eventCallbacks[eventName] = callback
    eventPriorities[eventName] = priority
    if eventName == "game.ready" then readyCallback = callback end
end

function framework.log:info(formatString, ...)
    logs[#logs + 1] = string.format(formatString, ...)
end

function framework.log:warn(formatString, ...)
    logs[#logs + 1] = string.format(formatString, ...)
end

function framework.hooks:wrap(hookName, callback)
    if hookName == "encounter.roll" then
        encounterRollHook = callback
    elseif hookName == "encounter.fishing" then
        fishingHook = callback
    elseif hookName == "trainer.party" then
        trainerPartyHook = callback
    elseif hookName == "pokemon.sprite" then
        spriteHook = callback
    elseif hookName == "pokemon.icon" then
        iconHook = callback
    elseif hookName == "evolution.check" then
        -- 0.10.0: EVOLVE_ES conditions (tests/evolution_conditions_harness.lua covers them)
    else
        fail("unexpected framework hook " .. tostring(hookName))
    end
end

local init = assert(loadfile("main.lua"))()
init(framework)

expectEqual(framework.exports.api_version, 1, "additive API remains backward-compatible")
expect(framework.exports.supportsApi(1), "API 1 negotiation")
expectEqual(framework.exports.getApi(1), framework.exports, "API 1 facade")
expectEqual(framework.exports.getApi(2), nil, "unknown API facade is refused")
expectEqual(framework.exports.requireCapabilities({ "scriptedTrainers", "gifts" }),
    framework.exports, "capability negotiation")
expect(framework.exports.supports("scriptedTrainers"), "trainer capability")
expect(framework.exports.supports("batchRegistration"), "batch capability")
expect(framework.exports.supports("vanillaTrainerPatches"),
    "vanilla trainer patch capability")
expect(framework.exports.supports("extendedFishing"), "fishing capability")
expect(framework.exports.supports("extendedBugContest"), "Bug Contest capability")
expect(framework.exports.supports("cosmeticForms"), "forms capability")
expect(framework.exports.supports("goldFormScreens"), "Gen 2 form screens capability")
expect(framework.exports.supports("goldNestScreen"), "Gen 2 nest screen capability")
expect(framework.exports.supports("checkpointProfiles"), "checkpoint capability")
expect(framework.exports.supports("compatibilityReports"), "report capability")
expect(type(readyCallback) == "function", "game.ready callback was not registered")
for _, eventName in ipairs({ "save.created", "save.loading", "save.writing",
    "save.loaded", "checkpoint.restored" }) do
    expect(type(eventCallbacks[eventName]) == "function",
        eventName .. " callback was not registered")
end
expect(type(encounterRollHook) == "function", "encounter.roll hook was not registered")
expect(type(fishingHook) == "function", "encounter.fishing hook was not registered")
expect(type(trainerPartyHook) == "function", "trainer.party hook was not registered")
expect(type(spriteHook) == "function", "pokemon.sprite hook was not registered")
expect(type(iconHook) == "function", "pokemon.icon hook was not registered")

local registered = {}
local registeredCommands = {}
local registeredTrainers = {}
local function vanillaSlots(count, prefix)
    local slots = {}
    for index = 1, count do
        slots[index] = { level = index + 1, species = prefix .. index }
    end
    return slots
end

local encounterTables = {
    grass = {
        ROUTE_29 = {
            rates = { MORN = 25, DAY = 25, NITE = 25 },
            slots = {
                MORN = vanillaSlots(7, "MORN_"),
                DAY = vanillaSlots(7, "DAY_"),
                NITE = vanillaSlots(7, "NITE_"),
            },
        },
    },
    water = {
        ROUTE_30 = {
            rate = 15,
            slots = vanillaSlots(3, "WATER_"),
        },
    },
    swarmGrass = {
        ROUTE_29 = {
            rates = { MORN = 25, DAY = 25, NITE = 25 },
            slots = {
                MORN = vanillaSlots(7, "SWARM_MORN_"),
                DAY = vanillaSlots(7, "SWARM_DAY_"),
                NITE = vanillaSlots(7, "SWARM_NITE_"),
            },
        },
    },
    swarmWater = {
        ROUTE_30 = {
            rate = 15,
            slots = vanillaSlots(3, "SWARM_WATER_"),
        },
    },
}

local provider = {
    id = "test_species_pack",
    content = {
        pokemon = {},
        encounters = {},
        commands = {},
        trainers = {},
    },
    save = { values = {} },
}

function provider.content.pokemon:register(speciesId, definition)
    expect(registered[speciesId] == nil, "provider tried to overwrite a species")
    registered[speciesId] = definition
end


function provider.content.commands:register(commandId, handler)
    expect(registeredCommands[commandId] == nil, "provider command must register once")
    registeredCommands[commandId] = handler
end


function provider.content.trainers:register(classId, definition)
    expect(registeredTrainers[classId] == nil, "provider trainer class must be unique")
    registeredTrainers[classId] = definition
end


function provider.save:get(key, default)
    local value = self.values[key]
    if value == nil then return default end
    return value
end


function provider.save:set(key, value)
    self.values[key] = value
end

function provider.content.encounters:get(kind)
    return encounterTables[kind]
end

local function applyListPatch(target, patch)
    if patch.__append then
        for _, row in ipairs(patch.__append) do
            target[#target + 1] = row
        end
    end
end

function provider.content.encounters:patch(kind, partial)
    for mapId, mapPatch in pairs(partial) do
        local target = assert(encounterTables[kind][mapId])
        if kind == "grass" or kind == "swarmGrass" then
            for time, slotsPatch in pairs(mapPatch.slots or {}) do
                applyListPatch(target.slots[time], slotsPatch)
            end
        else
            applyListPatch(target.slots, mapPatch.slots)
        end
    end
end

local function speciesDefinition(speciesId, requestedDex)
    return {
        id = speciesId,
        name = speciesId,
        dex = requestedDex,
        index = requestedDex,
        types = { "NORMAL" },
        baseStats = {
            hp = 70,
            attack = 70,
            defense = 70,
            speed = 70,
            specialAttack = 70,
            specialDefense = 70,
        },
        catchRate = 100,
        baseExp = 100,
        growthRate = "MEDIUM_FAST",
        levelMoves = {},
        tmhm = {},
        evolutions = {},
        eggGroups = { "FIELD" },
        eggMoves = {},
        eggSteps = 5120,
        genderRatio = 127,
        items = {},
        spriteFront = "assets/front.png",
        spriteBack = "assets/back.png",
        picSize = 7,
        dexEntry = {
            kind = "TEST",
            heightFt = 3,
            heightIn = 4,
            weightLbs = 55.5,
            text = "Harness Pokemon.",
            text2 = "It tests IDs.",
        },
    }
end

local ids = {
    "TEST_PACK_THETA",
    "TEST_PACK_ALPHA",
    "TEST_PACK_ETA",
    "TEST_PACK_BETA",
    "TEST_PACK_ZETA",
    "TEST_PACK_GAMMA",
    "TEST_PACK_EPSILON",
    "TEST_PACK_DELTA",
}

local definitions = {}
for position, speciesId in ipairs(ids) do
    local requested = position == 1 and 260 or nil
    local definition = speciesDefinition(speciesId, requested)
    if speciesId == "TEST_PACK_ALPHA" then
        definition.icon = {
            image = "mods/test_species_pack/assets/icon.png",
            width = 16,
            height = 32,
            frames = 2,
        }
        definition.palette = {
            normal = { { 240, 120, 80 }, { 120, 40, 20 } },
            shiny = { { 100, 220, 240 }, { 20, 80, 120 } },
        }
        definition.forms = {
            winter = {
                spriteFront = "mods/test_species_pack/assets/alpha_winter_front.png",
                spriteBack = "mods/test_species_pack/assets/alpha_winter_back.png",
                icon = "mods/test_species_pack/assets/alpha_winter_icon.png",
                trueColor = true,
            },
        }
        definition.defaultForm = "winter"
    end
    definitions[#definitions + 1] = definition
end

local invalidReport = framework.exports.preflight(provider, {
    id = "BROKEN_SPECIES",
    name = "BROKEN",
})
expect(not invalidReport.ok, "preflight should reject missing stats and sprites")
expect(#invalidReport.errors >= 3, "preflight should return actionable errors")

local normalizedBatch = framework.exports.registerAll(provider, definitions)
expectEqual(#normalizedBatch, #ids, "batch registration count")
for _, normalized in ipairs(normalizedBatch) do
    expectEqual(normalized.index, nil, "helper must strip byte-sized index")
    expectEqual(normalized.expandedSpecies.provider, provider.id, "provider ownership marker")
end

local minimal = speciesDefinition("TEST_PACK_DEFAULTS", nil)
minimal.types = nil
minimal.catchRate = nil
minimal.baseExp = nil
minimal.growthRate = nil
minimal.levelMoves = nil
minimal.evolutions = nil
minimal.picSize = nil
local defaultsReport = framework.exports.preflight(provider, minimal)
expect(defaultsReport.ok, "safe defaults should complete low-risk fields")
expectEqual(defaultsReport.definition.types[1], "NORMAL", "default type")
expectEqual(defaultsReport.definition.catchRate, 45, "default catch rate")

-- 0.8.4 (REQUESTS 863): artFrom borrows a vanilla species' own imported picture, back and animation sheet
do
    local borrowed = {}
    for k, v in pairs(minimal) do borrowed[k] = v end
    borrowed.id, borrowed.name = "TEST_PACK_BLUEMOUSE", "BLUEMOUSE"
    borrowed.spriteFront, borrowed.spriteBack = nil, nil
    borrowed.artFrom = "PIKACHU"
    borrowed.anim = { tiles = 5, play = { { 1, 7 } }, idle = { { 0, 5 } } }
    provider.datasets = provider.datasets or { open = function() return { assets = {
        path = function(_, p) return p end } } end }
    package.loaded["src.core.GameVersion"] = package.loaded["src.core.GameVersion"]
        or { get = function() return "crystal" end, generation = function() return 2 end,
            -- engine v0.4.8 gen2 Mon.hasCaughtData calls GameVersion.engine (0.8.9: the stub gap
            -- that stopped this harness at the NPC trade case since the 0.4.8 bump)
            engine = function() return "crystal" end }
    local r = framework.exports.preflight(provider, borrowed)
    expect(r.ok, "artFrom species passes preflight with no art of its own")
    expectEqual(r.definition.spriteFront, "assets/generated/battle/front/pikachu.png", "artFrom front")
    expectEqual(r.definition.spriteBack, "assets/generated/battle/back/pikachu_back.png", "artFrom back")
    expectEqual(r.definition.anim.sheet, "assets/generated/battle/anim/pikachu.png", "artFrom anim sheet")
    expectEqual(borrowed.anim.sheet, nil, "artFrom does not write into the caller's definition")
    local own = {}
    for k, v in pairs(borrowed) do own[k] = v end
    own.spriteFront = "assets/own_front.png"
    expectEqual(framework.exports.preflight(provider, own).definition.spriteFront, "assets/own_front.png",
        "an explicit spriteFront wins over artFrom")
end

framework.exports.addGrassEncounter(provider, {
    map = "ROUTE_29",
    species = "TEST_PACK_ALPHA",
    level = 4,
    weight = 10,
})
framework.exports.addWaterEncounter(provider, {
    map = "ROUTE_30",
    species = "TEST_PACK_BETA",
    level = 12,
    weight = 25,
})
framework.exports.addSwarmGrassEncounter(provider, {
    map = "ROUTE_29",
    species = "TEST_PACK_GAMMA",
    level = 9,
    weight = 20,
    time = "DAY",
})
framework.exports.addSwarmWaterEncounter(provider, {
    map = "ROUTE_30",
    species = "TEST_PACK_DELTA",
    level = 14,
    weight = 15,
})
framework.exports.addFishingEncounter(provider, {
    map = "ROUTE_30",
    rods = { "GOOD_ROD", "super" },
    species = "TEST_PACK_EPSILON",
    level = 16,
    weight = 30,
})
framework.exports.addFishingEncounter(provider, {
    map = "ROUTE_30",
    rod = "GOOD_ROD",
    species = "TEST_PACK_ZETA",
    level = 17,
    weight = 40,
    time = "NITE",
})
framework.exports.addBugContestEncounter(provider, {
    species = "TEST_PACK_ZETA",
    minLevel = 12,
    maxLevel = 14,
    weight = 25,
})

local giftRow = framework.exports.registerGift(provider, {
    id = "alpha_gift",
    species = "TEST_PACK_ALPHA",
    level = 10,
    form = "winter",
})
local stationaryRow = framework.exports.registerStationaryEncounter(provider, {
    id = "beta_statue",
    species = "TEST_PACK_BETA",
    level = 18,
    shiny = true,
    hideObject = true,
})
local trainerRow, trainerClass = framework.exports.registerTrainerEncounter(provider, {
    id = "alpha_tester",
    className = "TESTER",
    trainerName = "ADA",
    picFallback = "YOUNGSTER",
    party = {
        { species = "TEST_PACK_ALPHA", level = 15, form = "winter" },
        { species = "TEST_PACK_BETA", level = 16 },
    },
})
local tradeRow = framework.exports.registerTrade(provider, {
    id = "alpha_for_beta",
    give = "TEST_PACK_BETA",
    get = "TEST_PACK_ALPHA",
    nickname = "ALPHATEST",
    form = "winter",
    shiny = true,
    otName = "QA",
    otId = 3036,
})
local trainerPatch = framework.exports.patchVanillaTrainer(provider, {
    id = "joey_custom_party",
    class = "YOUNGSTER",
    member = "JOEY1",
    changes = {
        { action = "insert", position = 1,
          species = "TEST_PACK_ALPHA", level = 6, form = "winter" },
        { action = "insert", position = 3,
          species = "TEST_PACK_BETA", level = 7,
          moves = { "TACKLE", "GROWL" } },
        { action = "replace", position = 2,
          species = "TEST_PACK_GAMMA", level = 8 },
        { action = "insert", position = 5,
          species = "TEST_PACK_DELTA", level = 9 },
        { action = "append",
          species = "TEST_PACK_ZETA", level = 10 },
    },
})
local secondProvider = { id = "zzz_species_pack" }
framework.exports.patchVanillaTrainer(secondProvider, {
    id = "joey_conflicting_replace",
    class = "YOUNGSTER",
    member = "JOEY1",
    changes = {
        { action = "replace", position = 2,
          species = "TEST_PACK_EPSILON", level = 10 },
    },
})
framework.exports.patchVanillaTrainer(provider, {
    id = "full_party_guard",
    class = "ACE_TRAINER",
    member = "FULL1",
    changes = {
        { action = "insert", position = 1,
          species = "TEST_PACK_ALPHA", level = 30 },
    },
})

expectEqual(giftRow[1], "test_species_pack:expanded_species", "gift command verb")
expectEqual(giftRow[2], "gift", "gift command kind")
expectEqual(stationaryRow[2], "stationary", "stationary command kind")
expectEqual(trainerRow[2], "trainer", "trainer command kind")
expectEqual(tradeRow[2], "trade", "trade command kind")
expectEqual(trainerClass.trainers[1].party[2].species, "TEST_PACK_BETA",
    "trainer party keeps custom string ids")
expectEqual(trainerClass.trainers[1].party[1].form, nil,
    "cosmetic form metadata stays outside Gen 2's trainer schema")
expectEqual(registeredCommands["test_species_pack:expanded_species"] ~= nil, true,
    "one provider-owned script command")
expectEqual(trainerPatch.changes[2].position, 3,
    "trainer patch keeps arbitrary insertion position")

for _, time in ipairs({ "MORN", "DAY", "NITE" }) do
    expectEqual(#encounterTables.grass.ROUTE_29.slots[time], 8,
        "grass placement appends beyond seven slots for " .. time)
end
expectEqual(#encounterTables.water.ROUTE_30.slots, 4,
    "water placement appends beyond three slots")
expectEqual(#encounterTables.swarmGrass.ROUTE_29.slots.DAY, 8,
    "swarm grass placement appends beyond seven slots")
expectEqual(#encounterTables.swarmWater.ROUTE_30.slots, 4,
    "swarm water placement appends beyond three slots")

local vanillaEncounter = { species = "VANILLA_001", level = 2, slot = 1 }
local nextCalls = 0
local function vanillaRoll()
    nextCalls = nextCalls + 1
    return vanillaEncounter
end

local customGrass = encounterRollHook(vanillaRoll, encounterTables, {
    mapId = "ROUTE_29",
    terrain = "grass",
    daytime = "MORN",
    rng = function(total)
        expectEqual(total, 110, "grass weighted total")
        return 101
    end,
})
expectEqual(customGrass.species, "TEST_PACK_ALPHA", "custom grass selection")
expectEqual(customGrass.level, 4, "custom grass level")
expectEqual(customGrass.slot, 8, "custom grass virtual slot")

local customWater = encounterRollHook(vanillaRoll, encounterTables, {
    mapId = "ROUTE_30",
    terrain = "water",
    rng = function(total)
        expectEqual(total, 125, "water weighted total")
        return 101
    end,
})
expectEqual(customWater.species, "TEST_PACK_BETA", "custom water selection")
expectEqual(customWater.slot, 4, "custom water virtual slot")

local preservedVanilla = encounterRollHook(vanillaRoll, encounterTables, {
    mapId = "ROUTE_29",
    terrain = "grass",
    daytime = "DAY",
    rng = function() return 100 end,
})
expectEqual(preservedVanilla, vanillaEncounter, "vanilla weighted branch")
local unrelatedRoute = encounterRollHook(vanillaRoll, encounterTables, {
    mapId = "ROUTE_31",
    terrain = "grass",
    daytime = "DAY",
})
expectEqual(unrelatedRoute, vanillaEncounter, "unpatched route remains vanilla")
local unloadedProvider = encounterRollHook(vanillaRoll, encounterTables, {
    mapId = "ROUTE_29",
    terrain = "grass",
    daytime = "DAY",
    data = { pokemon = {} },
    rng = function() fail("dormant provider must not consume a weighted roll") end,
})
expectEqual(unloadedProvider, vanillaEncounter,
    "provider placement is dormant when its species unloads")

local swarmView = {}
for key, value in pairs(encounterTables) do swarmView[key] = value end
swarmView.grass = {}
for key, value in pairs(encounterTables.grass) do swarmView.grass[key] = value end
swarmView.grass.ROUTE_29 = encounterTables.swarmGrass.ROUTE_29
local swarmPick = encounterRollHook(vanillaRoll, swarmView, {
    mapId = "ROUTE_29",
    terrain = "grass",
    daytime = "DAY",
    kind = "wild",
    data = {
        gen2Encounters = encounterTables,
        pokemon = {
            TEST_PACK_ALPHA = {},
            TEST_PACK_GAMMA = {},
        },
    },
    rng = function(total)
        expectEqual(total, 130, "combined normal and swarm-only weight")
        return 111
    end,
})
expectEqual(swarmPick.species, "TEST_PACK_GAMMA", "swarm-only custom selection")

local contestPick = encounterRollHook(vanillaRoll, nil, {
    mapId = "NATIONAL_PARK",
    terrain = "grass",
    kind = "contest",
    data = { pokemon = {
        TEST_PACK_EPSILON = {}, TEST_PACK_ZETA = {},
    } },
    rng = function(total)
        if total == 125 then return 101 end
        expectEqual(total, 3, "Bug Contest custom level span")
        return 3
    end,
})
expectEqual(contestPick.species, "TEST_PACK_ZETA", "custom Bug Contest selection")
expectEqual(contestPick.level, 14, "custom Bug Contest level range")

local fishingNextCalls = 0
local fishingPick = fishingHook(function()
    fishingNextCalls = fishingNextCalls + 1
    return { species = "MAGIKARP", level = 10 }
end, "GOOD_ROD", "ROUTE_30", {}, {
    data = { pokemon = { TEST_PACK_EPSILON = {} } },
    tod = "DAY",
    rng = function(total)
        expectEqual(total, 130, "fishing weighted total")
        return 101
    end,
})
expectEqual(fishingNextCalls, 1, "fishing helper preserves wrapped roll")
expectEqual(fishingPick.species, "TEST_PACK_EPSILON", "custom fishing selection")
expectEqual(fishingPick.level, 16, "custom fishing level")

local nightFishingPick = fishingHook(function()
    fishingNextCalls = fishingNextCalls + 1
    return { species = "MAGIKARP", level = 10 }
end, "GOOD_ROD", "ROUTE_30", {}, {
    data = { pokemon = {
        TEST_PACK_EPSILON = {}, TEST_PACK_ZETA = {},
    } },
    daytime = "NITE",
    rng = function(total)
        expectEqual(total, 170, "all-day and night fishing weighted total")
        return 131
    end,
})
expectEqual(nightFishingPick.species, "TEST_PACK_ZETA",
    "night fishing uses only the NITE custom sub-pool")
expectEqual(nightFishingPick.level, 17, "night fishing custom level")
expectEqual(fishingNextCalls, 2, "both fishing rolls preserve the wrapped result")

expectEqual(nextCalls, 7, "encounter hook must preserve the wrapped roll")

if arg and arg[1] then
    local engineRoot = arg[1]:gsub("\\", "/"):gsub("/$", "")
    package.path = engineRoot .. "/?.lua;" .. engineRoot .. "/?/init.lua;" .. package.path
    package.loaded["src.pokemon.Sprites"] = {
        path = function(data, species, side, opts)
            opts = opts or {}
            local def = data and data.pokemon and data.pokemon[species]
            local path = def and (side == "back" and def.spriteBack or def.spriteFront)
            local context = {
                species = species,
                side = side == "back" and "back" or "front",
                kind = opts.kind,
                mon = opts.mon,
                trueColor = def and def.trueColor == true or false,
                data = data,
            }
            if path then
                path = spriteHook(function(value) return value end, path, context)
            end
            return path, context.trueColor
        end,
        iconPath = function(data, mon, path, opts)
            return iconHook(function(value) return value end, path, {
                species = mon and mon.species,
                mon = mon,
                name = opts and opts.name,
                data = data,
                kind = "icon",
            })
        end,
        playerPic = function(path) return path, false end,
        -- engine 0.3.x screens (BoxMenu.lua:790) resolve through Sprites.pic;
        -- mirrors engine/src/pokemon/Sprites.lua:39-53 over the same hook
        pic = function(path, ctx)
            ctx = ctx or {}
            ctx.side = ctx.side == "back" and "back" or "front"
            ctx.kind = ctx.kind or "battle"
            if ctx.trueColor == nil then
                local def = ctx.data and ctx.data.pokemon and ctx.species
                    and ctx.data.pokemon[ctx.species]
                ctx.trueColor = (def and def.trueColor) and true or false
            end
            if path then
                local hooked = spriteHook(function(value) return value end, path, ctx)
                if type(hooked) == "string" and hooked ~= "" then path = hooked end
            end
            return path, ctx.trueColor and true or false
        end,
    }
    local Schemas = require("src.mods.Schemas")
    local sample = registered.TEST_PACK_ALPHA
    local ok, schemaError = Schemas.check(
        Schemas.REGISTRIES.pokemon,
        "pokemon",
        sample.id,
        sample,
        "register",
        2
    )
    expect(ok, "normalized species must satisfy Gen 2's real schema: "
        .. tostring(schemaError))
    local trainerOk, trainerError = Schemas.check(
        Schemas.REGISTRIES.trainers,
        "trainers",
        trainerClass.id,
        trainerClass,
        "register",
        2
    )
    expect(trainerOk, "custom trainer must satisfy Gen 2's real schema: "
        .. tostring(trainerError))
end

local pokemon = {}
local entries = {}
local newOrder = {}
for index = 1, 251 do
    local speciesId = index == 132 and "DITTO" or string.format("VANILLA_%03d", index)
    pokemon[speciesId] = {
        id = speciesId,
        name = speciesId,
        dex = index,
        index = index,
    }
    entries[speciesId] = {
        id = speciesId,
        dex = index,
        kind = "VANILLA",
        height = 100,
        weight = 100,
        text = "Vanilla.",
        text2 = "Vanilla.",
    }
    newOrder[#newOrder + 1] = speciesId
end

for speciesId, definition in pairs(registered) do
    pokemon[speciesId] = definition
end

pokemon.TEST_PACK_DIRECT = speciesDefinition("TEST_PACK_DIRECT", 999)
pokemon.TEST_PACK_DIRECT.index = nil

registeredTrainers.YOUNGSTER = {
    id = "YOUNGSTER",
    index = 16,
    name = "YOUNGSTER",
    trainers = {
        {
            id = "JOEY1",
            index = 1,
            name = "JOEY",
            party = {
                { species = "VANILLA_019", level = 4 },
                { species = "VANILLA_020", level = 5 },
            },
        },
    },
}
registeredTrainers.ACE_TRAINER = {
    id = "ACE_TRAINER",
    index = 17,
    name = "ACE TRAINER",
    trainers = {
        {
            id = "FULL1",
            index = 1,
            name = "FULL",
            party = vanillaSlots(6, "VANILLA_"),
        },
    },
}

local data = {
    pokemon = pokemon,
    gen2Encounters = encounterTables,
    moves = {
        TACKLE = { id = "TACKLE", pp = 35 },
        GROWL = { id = "GROWL", pp = 40 },
    },
    audio = { cries = {} },
    gen2Pokedex = {
        entries = entries,
        newOrder = newOrder,
        alphabeticalOrder = {},
    },
    gen2Landmarks = {
        landmarks = {
            ROUTE_29 = { id = "ROUTE_29", index = 2, name = "ROUTE 29",
                x = 24, y = 80 },
        },
        order = { [3] = "ROUTE_29" },
    },
    gen2Icons = {
        icons = {
            MON_ICON = {
                id = "MON_ICON",
                image = "vanilla.png",
                width = 16,
                height = 32,
                frames = 2,
            },
        },
        species = {
            DITTO = "MON_ICON",
        },
    },
    gen2Palettes = {
        pokemon = {
            DITTO = {
                normal = { { 255, 255, 255 }, { 120, 120, 120 } },
                shiny = { { 255, 255, 255 }, { 80, 80, 180 } },
            },
        },
        trainers = {
            YOUNGSTER = { { 248, 200, 120 }, { 120, 72, 32 } },
        },
    },
    gen2Trainers = { classes = registeredTrainers },
    gen2MenuGfx = {
        battleHud = {
            trainerPics = { YOUNGSTER = "vanilla_youngster.png" },
        },
    },
}

for speciesId in pairs(registered) do data.audio.cries[speciesId] = {} end

local battleStarted
local battleDone
local disappearedObject
local shownText
local game = {
    data = data,
    save = {
        version = "crystal",
        party = {
            { species = "DITTO", level = 20, hp = 40, stats = { hp = 40 } },
        },
        boxes = {},
        currentBox = 1,
        player = { name = "TESTER", id = 1234, gender = "female" },
        pokedex = { seen = {}, caught = {} },
        tradeFlags = {},
    },
    world = {
        eventTables = { trades = { {}, {}, {}, {}, {}, {} } },
    },
}
function game.world:startBattle(opts, onDone)
    battleStarted = opts
    battleDone = onDone
    return true
end
function game.world:disappearObject(objectId)
    disappearedObject = objectId
end
function game.world:showText(body)
    shownText = body
end
framework.game = game
package.loaded["src.core.Strings"] = {
    source = function(source) return source end,
    get = function(source) return source end,
    lookup = function(source, context)
        if context == "expanded_species.TEST_PACK_ALPHA.name" then
            return "ALPHA LOCAL"
        end
        if context == "expanded_species.TEST_PACK_ALPHA.dex.text" then
            return "Localized harness Pokemon."
        end
        return source
    end,
}

local nestProbeCalls = 0
if arg and arg[1] then
    local PokedexMenu = require("src.ui.gen2.PokedexMenu")
    PokedexMenu.drawArea = function(screen)
        nestProbeCalls = nestProbeCalls + 1
        expectEqual(screen.data.landmarks, screen.data.gen2Landmarks,
            "nest renderer receives Gen 2's landmark registry")
        expectEqual(screen.landmarkByIndex, nil,
            "stale landmark cache is cleared before the corrected draw")
        if screen.failNestProbe then error("nest probe failure") end
        screen.landmarkByIndex = { [2] = screen.data.landmarks.landmarks.ROUTE_29 }
        return "nest-drawn"
    end
end

readyCallback({ game = game })

local allocatedIds = framework.exports.all()
expectEqual(#allocatedIds, 9, "all custom species should be allocated")
expectEqual(framework.exports.nextIndex(), 261, "next index should cross the byte ceiling")

local used = {}
for _, speciesId in ipairs(allocatedIds) do
    local index = framework.exports.virtualIndex(speciesId)
    expect(index >= 252 and index <= 260, "custom runtime index should be contiguous")
    expect(not used[index], "custom runtime indices should be unique")
    used[index] = speciesId
    expectEqual(pokemon[speciesId].dex, index, "Pokedex number should match runtime index")
    expectEqual(pokemon[speciesId].index, index, "runtime index should be installed")
    expectEqual(data.gen2Pokedex.entries[speciesId].dex, index, "Pokedex row should be installed")
    if speciesId == "TEST_PACK_ALPHA" then
        local iconId = data.gen2Icons.species[speciesId]
        expect(iconId:match("^ICON_EXPANDED_SPECIES_"), "custom icon ID")
        expectEqual(data.gen2Icons.icons[iconId].image,
            "mods/test_species_pack/assets/icon.png", "custom icon image")
        expectEqual(data.gen2Palettes.pokemon[speciesId].normal[1][1], 240,
            "custom palette")
    else
        expectEqual(data.gen2Icons.species[speciesId], "MON_ICON", "Ditto icon fallback")
        expect(data.gen2Palettes.pokemon[speciesId] ~= nil, "Ditto palette fallback")
    end
end

expect(used[256] ~= nil, "allocation must prove species 256 is usable")
expect(used[260] ~= nil, "allocation must prove species above 255 are usable")
expectEqual(pokemon.VANILLA_001.index, 1, "vanilla species index must not change")
expectEqual(pokemon.DITTO.index, 132, "vanilla Ditto index must not change")
expectEqual(data.gen2Pokedex.entries.TEST_PACK_ALPHA.height, 304,
    "Pokedex height convenience conversion")
expectEqual(data.gen2Pokedex.entries.TEST_PACK_ALPHA.weight, 555,
    "Pokedex weight convenience conversion")
expectEqual(pokemon.TEST_PACK_ALPHA.name, "ALPHA LOCAL",
    "custom species name uses the namespaced localization context")
expectEqual(data.gen2Pokedex.entries.TEST_PACK_ALPHA.text,
    "Localized harness Pokemon.", "custom Dex text is localized")
expectEqual(#data.gen2Pokedex.newOrder, 260, "new-order Pokedex should contain every species once")
expectEqual(#data.gen2Pokedex.alphabeticalOrder, 260,
    "alphabetical Pokedex should contain every species once")
expectEqual(framework.exports.owner("TEST_PACK_ALPHA"), provider.id,
    "owner query")
expectEqual(#framework.exports.byProvider(provider), 8,
    "provider query excludes directly adopted species")
expectEqual(framework.exports.info("TEST_PACK_ALPHA").virtualIndex,
    framework.exports.virtualIndex("TEST_PACK_ALPHA"), "metadata query")
local diagnostic = framework.exports.diagnose("TEST_PACK_ALPHA")
expect(diagnostic.ok, "registered custom species diagnostic should pass")
local formMon = { species = "TEST_PACK_ALPHA" }
framework.exports.setForm(formMon, "winter")
expectEqual(framework.exports.getForm(formMon), "winter", "form setter persists id")
expect(framework.exports.forms("TEST_PACK_ALPHA").winter ~= nil,
    "form definition query")
expectEqual(framework.exports.formInfo(formMon).definition.trueColor, true,
    "form info query")
local spriteContext = {
    species = "TEST_PACK_ALPHA", side = "back", kind = "battle",
    mon = formMon, trueColor = false, data = data,
}
local formBack = spriteHook(function(path) return path end,
    pokemon.TEST_PACK_ALPHA.spriteBack, spriteContext)
expectEqual(formBack,
    "mods/test_species_pack/assets/alpha_winter_back.png",
    "per-mon back sprite form")
expectEqual(spriteContext.trueColor, true, "form can select true-color art")
local formIcon = iconHook(function(path) return path end, "base_icon.png", {
    species = "TEST_PACK_ALPHA", mon = formMon, data = data,
})
expectEqual(formIcon,
    "mods/test_species_pack/assets/alpha_winter_icon.png",
    "per-mon party icon form")
framework.exports.setForm(formMon, nil)
expectEqual(formMon.expandedForm, nil, "form can be cleared")
expectEqual(data.gen2Trainers.classes[trainerClass.id].pic,
    "vanilla_youngster.png", "trainer portrait fallback")
expect(data.gen2Palettes.trainers[trainerClass.id] ~= nil,
    "trainer palette fallback")
expectEqual(#game.world.eventTables.trades, 7,
    "custom trade appends after six vanilla trades")
expectEqual(game.world.eventTables.trades[7].expandedSpeciesForm, "winter",
    "custom NPC trade row keeps the received cosmetic form")

if arg and arg[1] then
    framework.exports.setForm(formMon, "winter")
    local frontPath = "mods/test_species_pack/assets/alpha_winter_front.png"
    local backPath = "mods/test_species_pack/assets/alpha_winter_back.png"
    local status = framework.exports.formScreenStatus()
    expect(status.installed, "Gen 2 form screen bridge installs")
    for _, adapter in ipairs({
        "pc.sprite", "summary.sprite", "pokedex.sprite", "evolution.sprite",
        "trade.records", "trade.receivedForm", "trade.sprite",
        "hof.records", "hof.sprite", "eggHatch.sprite", "photoStudio.sprite",
    }) do
        expect(status.adapters[adapter], "Gen 2 form adapter " .. adapter .. ": "
            .. tostring(status.errors[adapter]))
    end
    expect(next(status.errors) == nil, "Gen 2 form bridge has no missing adapters")

    local nestStatus = framework.exports.nestScreenStatus()
    expect(nestStatus.installed, "Gen 2 Pokedex nest bridge installs: "
        .. tostring(nestStatus.error))
    local PokedexMenu = require("src.ui.gen2.PokedexMenu")
    local nestScreen = {
        data = data,
        landmarkByIndex = { stale = true },
    }
    expectEqual(PokedexMenu.drawArea(nestScreen), "nest-drawn",
        "Gen 2 Pokedex nest draw completes through corrected landmarks")
    expectEqual(nestProbeCalls, 1, "corrected nest renderer is called once")
    expectEqual(data.landmarks, nil,
        "temporary landmark compatibility alias is removed after drawing")
    expectEqual(nestScreen.landmarkByIndex[2].name, "ROUTE 29",
        "corrected nest renderer can resolve Route 29")

    nestScreen.failNestProbe = true
    nestScreen.landmarkByIndex = { stale = true }
    nestScreen._expandedSpeciesNestLandmarks = nil
    local nestOk = pcall(PokedexMenu.drawArea, nestScreen)
    expect(not nestOk, "nest renderer errors still propagate")
    expectEqual(data.landmarks, nil,
        "temporary landmark alias is restored after a draw error")

    local function screen(moduleName, extra)
        local module = require(moduleName)
        extra = extra or {}
        extra.game = extra.game or game
        extra.data = extra.data or data
        extra.pokemon = extra.pokemon or pokemon
        extra.palettes = extra.palettes or data.gen2Palettes
        extra.picCache = extra.picCache or {}
        return setmetatable(extra, module)
    end
    local function expectCached(view, path, message)
        expect(view.picCache[path] ~= nil, message)
    end

    local pc = screen("src.ui.gen2.BoxMenu")
    pc:picFor(formMon)
    expectCached(pc, frontPath, "PC preview resolves individual form art")

    local summary = screen("src.ui.gen2.SummaryMenu", { mon = formMon })
    summary:picFor(formMon)
    expectCached(summary, frontPath, "Gen 2 Summary resolves individual form art")

    local pokedex = screen("src.ui.gen2.PokedexMenu", { save = game.save })
    pokedex:picFor("TEST_PACK_ALPHA")
    expectCached(pokedex, frontPath, "Pokedex resolves the species default form")

    local evolution = screen("src.ui.gen2.EvolutionAnim", {
        mon = formMon, oldSpecies = "TEST_PACK_ALPHA",
        newSpecies = "TEST_PACK_ALPHA", blackout = false,
    })
    evolution:pic("TEST_PACK_ALPHA")
    expectCached(evolution, frontPath, "evolution resolves individual form art")
    expectEqual(evolution:picColors("TEST_PACK_ALPHA"), nil,
        "evolution bypasses palette remapping for true-color form art")

    local TradeRecords = require("src.core.gen2.TradeAnim")
    local giveRecord, getRecord = TradeRecords.records(data, game.save,
        { get = "TEST_PACK_ALPHA" }, formMon, formMon)
    expectEqual(giveRecord.expandedForm, "winter",
        "trade animation preserves the outgoing form")
    expectEqual(getRecord.expandedForm, "winter",
        "trade animation preserves the received form")
    local trade = screen("src.ui.gen2.TradeAnim")
    trade:pic(getRecord)
    expectCached(trade, frontPath, "trade animation resolves individual form art")

    local NpcTrade = require("src.core.gen2.NpcTrade")
    local tradeSave = {
        party = { { species = "TEST_PACK_BETA", level = 12,
            dvs = { attack = 9, defense = 8, speed = 8, special = 8 } } },
    }
    local _, received = NpcTrade.perform(data, tradeSave, {
        give = "TEST_PACK_BETA", get = "TEST_PACK_ALPHA",
        dvs = { 0x98, 0x88 }, nickname = "ALPHATEST",
        otName = "QA", otId = 3036, expandedSpeciesForm = "winter",
    }, 1)
    expect(received ~= nil, "custom NPC trade builds the received Pokemon")
    expectEqual(received.expandedForm, "winter",
        "custom NPC trade applies its declared form")

    local HallRecords = require("src.core.gen2.HallOfFame")
    local hallEntry = HallRecords.buildParty({
        hallOfFame = { count = 1, teams = {} },
    }, { formMon })
    expectEqual(hallEntry.mons[1].expandedForm, "winter",
        "Hall of Fame records persist cosmetic forms")
    local hall = screen("src.ui.gen2.HallOfFame")
    hall:monPic(hallEntry.mons[1], false)
    hall:monPic(hallEntry.mons[1], true)
    expectCached(hall, frontPath, "Hall of Fame resolves front form art")
    expectCached(hall, backPath, "Hall of Fame resolves back form art")
    expectEqual(hall:monColors(hallEntry.mons[1]), nil,
        "Hall of Fame bypasses palette remapping for true-color form art")

    local hatch = screen("src.ui.gen2.EggHatchAnim", {
        mon = formMon, species = "TEST_PACK_ALPHA", showMon = true,
    })
    hatch:pic()
    expectCached(hatch, frontPath, "egg hatch resolves individual form art")
    expectEqual(hatch:picColors(), nil,
        "egg hatch bypasses palette remapping for true-color form art")

    local photo = screen("src.ui.gen2.PhotoStudio", { mon = formMon })
    photo:picFor("TEST_PACK_ALPHA")
    expectCached(photo, frontPath, "Photo Studio resolves individual form art")
end

local checkpointProfile = framework.exports.checkpointProfile()
expectEqual(checkpointProfile.format, 1, "checkpoint profile format")
expectEqual(#checkpointProfile.species, 9,
    "checkpoint profile includes every custom species")
expect(framework.exports.compareCheckpointProfile(checkpointProfile).ok,
    "unchanged checkpoint content profile is compatible")
local unknownProfile = framework.exports.compareCheckpointProfile({ species = {} })
expect(not unknownProfile.ok and unknownProfile.unknown,
    "checkpoint profile without a recognized format requires attention")
local incompatibleProfile = {
    format = 1,
    species = {
        { id = "REMOVED_PACK_MON", provider = "removed_pack" },
    },
}
local incompatible = framework.exports.compareCheckpointProfile(incompatibleProfile)
expect(not incompatible.ok and #incompatible.missing == 1,
    "checkpoint profile reports missing species definitions")

local compatibility = framework.exports.compatibilityReport(provider)
expect(compatibility.ok, "provider compatibility report should pass")
expectEqual(#compatibility.species, 8, "compatibility report filters by provider")
expectEqual(compatibility.game, "crystal",
    "compatibility report identifies the active Gen 2 edition")
expectEqual(#compatibility.encounters, 10,
    "compatibility report includes every provider encounter placement")
local formattedCompatibility = framework.exports.formatCompatibilityReport(provider)
expect(formattedCompatibility:find("STATUS: COMPATIBLE", 1, true),
    "formatted compatibility report is author-readable")

-- Save Guardian: missing provider definitions move full mon records into the
-- framework's hidden modData bucket before any party/box UI can read them.
local guardedIds = {
    "TEST_PACK_ALPHA", "TEST_PACK_BETA", "TEST_PACK_GAMMA",
    "TEST_PACK_DELTA", "TEST_PACK_EPSILON",
}
local guardedDefinitions = {}
for _, speciesId in ipairs(guardedIds) do
    guardedDefinitions[speciesId] = pokemon[speciesId]
    pokemon[speciesId] = nil
end
local guardedSave = {
    party = {
        { species = "DITTO", level = 20 },
        { species = "TEST_PACK_ALPHA", level = 31, item = "FLOWER_MAIL",
            customField = "party-record", expandedSpecies = { provider = provider.id } },
        { species = "DITTO", level = 12, item = "SURF_MAIL",
            customField = "trailing-party-record" },
    },
    boxes = {
        [2] = {
            { species = "TEST_PACK_BETA", level = 22, customField = "box-record" },
        },
    },
    dayCare = {
        man = { mon = { species = "TEST_PACK_GAMMA", level = 18,
            customField = "daycare-record" } },
        lady = {},
    },
    -- 0.8.9: no stash here. A stash exists only while BugContest.dropOffMons has the
    -- party down to its lead, and a three-member party beside one cannot happen; the
    -- stash cases (and a party PARKED by one) have their own realistic save below.
    bugContest = {
        active = true,
        caught = { species = "TEST_PACK_EPSILON", level = 14,
            customField = "contest-record" },
    },
    mail = {
        party = {
            [2] = { item = "FLOWER_MAIL", message = "KEEP THIS LETTER" },
            [3] = { item = "SURF_MAIL", message = "TRAILING LETTER" },
        },
        box = {},
    },
    modData = {},
}
eventCallbacks["save.loading"]({ raw = guardedSave })
game.save = guardedSave
expectEqual(#guardedSave.party, 2, "missing party species is hidden")
expectEqual(guardedSave.party[2].customField, "trailing-party-record",
    "party closes around a hidden species")
expectEqual(guardedSave.mail.party[2].message, "TRAILING LETTER",
    "later party MAIL shifts with its mon while a species is hidden")
expectEqual(#guardedSave.boxes[2], 0, "missing boxed species is hidden")
expectEqual(guardedSave.dayCare.man.mon, nil, "missing Day-Care species is hidden")
expectEqual(guardedSave.bugContest.caught, nil, "missing contest catch is hidden")
expectEqual(framework.exports.missingCount(), 4, "all missing records are quarantined")
expectEqual(guardedSave.boxes[15], nil,
    "hidden storage is not a visible extra PC box")
local hidden = guardedSave.modData.expanded_species.saveGuardian.missing
expectEqual(hidden[1].mon.customField ~= nil, true,
    "hidden storage preserves arbitrary mon fields")
eventCallbacks["save.loaded"]({ save = guardedSave })
expect(shownText and shownText:find("4 CUSTOM POKEMON", 1, true),
    "player receives an in-game missing-pack notice")

if arg and arg[1] then
    local SaveSerializer = require("src.core.SaveSerializer")
    local encoded = SaveSerializer.encode(guardedSave)
    guardedSave = assert(SaveSerializer.decode(encoded))
    game.save = guardedSave
    expectEqual(framework.exports.missingCount(), 4,
        "hidden records survive Gen 2's real save serializer")
end

for _, speciesId in ipairs(guardedIds) do
    pokemon[speciesId] = guardedDefinitions[speciesId]
end
shownText = nil
eventCallbacks["save.loading"]({ raw = guardedSave })
game.save = guardedSave
expectEqual(framework.exports.missingCount(), 0,
    "hidden records restore when definitions return")
expectEqual(guardedSave.party[2].customField, "party-record",
    "party record returns to its original position")
expectEqual(guardedSave.mail.party[2].message, "KEEP THIS LETTER",
    "party MAIL follows the restored mon")
expectEqual(guardedSave.party[3].customField, "trailing-party-record",
    "restoring a party position preserves later members")
expectEqual(guardedSave.mail.party[3].message, "TRAILING LETTER",
    "restoring a party position preserves later MAIL")
expectEqual(guardedSave.boxes[2][1].customField, "box-record",
    "box record returns to its original position")
expectEqual(guardedSave.dayCare.man.mon.customField, "daycare-record",
    "Day-Care record returns to its original side")
expectEqual(guardedSave.bugContest.caught.customField, "contest-record",
    "contest caught record returns")
eventCallbacks["save.loaded"]({ save = guardedSave })
expect(shownText and shownText:find("4 CUSTOM POKEMON\fRESTORED.", 1, true),
    "player receives an in-game restoration notice")
expect(not shownText:find("<NEXT>", 1, true),
    "guardian notice uses TextBox page breaks, not ROM charmap tokens")
for page in (shownText .. "\f"):gmatch("(.-)\f") do
    local lineCount = 0
    for line in (page .. "\n"):gmatch("(.-)\n") do
        lineCount = lineCount + 1
        expect(#line <= 18, "guardian notice line fits the 18-column box")
    end
    expect(lineCount <= 2, "guardian notice page has at most two lines")
end

-- ===== 0.8.9 pre-phone save cases. Each one FAILS on 0.8.8. =====
local function hideSpecies(id) pokemon[id] = nil end
local function showSpecies(id) pokemon[id] = guardedDefinitions[id] end
local function guardianSave(fields, missing)
    fields.boxes = fields.boxes or {}
    fields.mail = fields.mail or { party = {}, box = {} }
    fields.modData = { expanded_species = { saveGuardian = { format = 1,
        catalog = {}, nextSequence = 100, missing = missing or {} } } }
    return fields
end
local function loadPass(save)
    game.save = save
    eventCallbacks["save.loading"]({ raw = save })
end

-- (A) REQUESTS 1290 / 1354 finding 3: the Bug-Catching Contest, in the shape the engine
-- really makes (BugContest.dropOffMons: party = lead, stash = old 2-6, mail.party still
-- keyed by the ORIGINAL slot, so stash[i]'s letter is mail.party[i + 1]).
do
    hideSpecies("TEST_PACK_DELTA")
    showSpecies("TEST_PACK_ALPHA")
    local save = guardianSave({
        party = { { species = "DITTO", level = 30, customField = "lead" } },
        bugContest = { active = true, stash = {
            { species = "DITTO", level = 21, customField = "stash-1" },
            { species = "TEST_PACK_DELTA", level = 15, customField = "stash-delta" },
            { species = "DITTO", level = 22, customField = "stash-3" },
        } },
        mail = { party = { [3] = { message = "DELTA LETTER" },
            [4] = { message = "STASH 3 LETTER" } }, box = {} },
    }, {
        { sequence = 1, species = "TEST_PACK_ALPHA", source = { kind = "party", index = 2 },
          mon = { species = "TEST_PACK_ALPHA", level = 31, customField = "hidden-party" } },
    })
    loadPass(save)
    expectEqual(#save.party, 1, "parked contest party: a hidden party member stays hidden")
    expectEqual(framework.exports.missingCount(), 2,
        "parked contest party: the stash species is hidden, the party one kept hidden")
    expectEqual(#save.bugContest.stash, 2, "contest stash closes around the hidden mon")
    expectEqual(save.mail.party[3] and save.mail.party[3].message, "STASH 3 LETTER",
        "stash letter rows shift with the hidden stash mon (no stranger's letter)")
    -- the contest ends: ContestReturnMons appends the stash behind the party
    require("src.core.gen2.BugContest").returnMons(save)
    save.bugContest.active = false
    showSpecies("TEST_PACK_DELTA")
    loadPass(save)
    expectEqual(framework.exports.missingCount(), 0, "after the contest both come back")
    expectEqual(#save.party, 5, "no party past six, nothing trimmed")
    expectEqual(save.party[2].customField, "hidden-party",
        "the hidden party member returns to its exact slot once the team is home")
    expectEqual(save.party[4].customField, "stash-3", "later members keep their order")
    expectEqual(save.mail.party[4] and save.mail.party[4].message, "STASH 3 LETTER",
        "a later member keeps its own letter")
    expectEqual(save.party[5].customField, "stash-delta", "the stash mon comes home")
    expectEqual(save.mail.party[5] and save.mail.party[5].message, "DELTA LETTER",
        "the stash mon's letter comes home with it")
end

-- (B) REQUESTS 1354 finding 1: Kanto Contests' parked team (CONTRACTS party-parked).
do
    showSpecies("TEST_PACK_ALPHA")
    hideSpecies("TEST_PACK_GAMMA")
    local team = {
        { species = "DITTO", level = 10, customField = "team-1" },
        { species = "DITTO", level = 11, customField = "team-3" },
        { species = "TEST_PACK_GAMMA", level = 12, customField = "team-entrant" },
    }
    local save = guardianSave({
        party = { team[3] },
        kcPartyStash = team, kcPartySlot = 3,
    }, {
        { sequence = 1, species = "TEST_PACK_ALPHA", source = { kind = "party", index = 2 },
          mon = { species = "TEST_PACK_ALPHA", level = 31, customField = "hidden-party" } },
    })
    loadPass(save)
    expectEqual(#save.party, 1, "Kanto-parked party: nothing restored into the masked party")
    expectEqual(save.party[1].customField, "team-entrant",
        "Kanto-parked party: the entrant is not hidden out from under the contest")
    expectEqual(framework.exports.missingCount(), 1, "Kanto-parked party: entry kept")
    -- Kanto's restoreParty puts the team back
    save.party, save.kcPartyStash, save.kcPartySlot = team, nil, nil
    showSpecies("TEST_PACK_GAMMA")
    loadPass(save)
    expectEqual(#save.party, 4, "team home: the hidden member returns")
    expectEqual(save.party[2].customField, "hidden-party", "team home: exact slot")
end

-- (C) REQUESTS 2428: exact restores for every held mon before any fallback.
do
    showSpecies("TEST_PACK_ALPHA")
    showSpecies("TEST_PACK_BETA")
    local box1, box2 = {}, {}
    for i = 1, 20 do box1[i] = { species = "DITTO", level = i } end
    for i = 1, 19 do box2[i] = { species = "DITTO", level = 40 + i } end
    local save = guardianSave({ party = { { species = "DITTO", level = 5 } },
        boxes = { box1, box2 } }, {
        { sequence = 1, species = "TEST_PACK_ALPHA", source = { kind = "box", box = 1, index = 20 },
          mon = { species = "TEST_PACK_ALPHA", level = 9, customField = "A" } },
        { sequence = 2, species = "TEST_PACK_BETA", source = { kind = "box", box = 2, index = 1 },
          mon = { species = "TEST_PACK_BETA", level = 9, customField = "B" } },
    })
    loadPass(save)
    expectEqual(save.boxes[2][1].customField, "B",
        "exact first: B takes back its own slot in box 2")
    expectEqual(save.boxes[3] and save.boxes[3][1] and save.boxes[3][1].customField, "A",
        "exact first: A (its box full) falls back only after, to box 3")
end

-- (D) REQUESTS 1383 / 1385: a hidden Day-Care egg takes hasEgg with it.
do
    hideSpecies("TEST_PACK_ALPHA")
    local save = guardianSave({ party = { { species = "DITTO", level = 5 } },
        dayCare = { man = { mon = { species = "DITTO", level = 20 } },
            lady = { mon = { species = "DITTO", level = 20 } },
            egg = { species = "TEST_PACK_ALPHA", isEgg = true, customField = "egg" },
            hasEgg = true, compatible = false } })
    loadPass(save)
    expectEqual(save.dayCare.egg, nil, "the custom egg is hidden")
    expectEqual(save.dayCare.hasEgg, false,
        "Day-Care Man is not left offering an egg he cannot give")
    showSpecies("TEST_PACK_ALPHA")
    loadPass(save)
    expectEqual(save.dayCare.egg and save.dayCare.egg.customField, "egg", "the egg returns")
    expectEqual(save.dayCare.hasEgg, true, "and the Day-Care Man offers it again")
end

-- (E) ChatGPT medium: switching packs at a full party. A (hidden, slot 2) comes back while
-- B's pack goes off in the same launch: A takes its own slot, not the PC.
do
    showSpecies("TEST_PACK_ALPHA")
    hideSpecies("TEST_PACK_BETA")
    local party = {}
    for i = 1, 5 do party[i] = { species = "DITTO", level = i } end
    party[6] = { species = "TEST_PACK_BETA", level = 6, customField = "B" }
    local save = guardianSave({ party = party }, {
        { sequence = 1, species = "TEST_PACK_ALPHA", source = { kind = "party", index = 2 },
          mon = { species = "TEST_PACK_ALPHA", level = 31, customField = "A" } },
    })
    loadPass(save)
    expectEqual(#save.party, 6, "pack switch at a full party: still six")
    expectEqual(save.party[2].customField, "A", "pack switch: A back in its own slot")
    expectEqual(#(save.boxes[1] or {}), 0, "pack switch: nothing sent to the PC")
    showSpecies("TEST_PACK_BETA")
end

-- (G) REQUESTS 2967, 0.11.0: one Togekiss and one Mismagius. A save holding the old private
-- copies (Pokedex Research PR_TOGEKISS, Kanto Contests KC_MISMAGIUS / KC_HONCHKROW) loads them
-- as the shared species once the private id is gone and the shared one is registered, in the
-- party, a box, the Day-Care and the held list, with every other field kept. A private id still
-- registered is left alone (its owner mod's quests still use it), and a target not registered
-- (Honchkrow, art undecided) leaves the old mon held as before.
do
    local function shared(id)
        local def = {}
        for k, v in pairs(pokemon.DITTO) do def[k] = v end
        def.id, def.name = id, id
        return def
    end
    pokemon.TOGEKISS, pokemon.MISMAGIUS = shared("TOGEKISS"), shared("MISMAGIUS")
    local save = guardianSave({
        party = { { species = "DITTO", level = 30 },
            { species = "PR_TOGEKISS", level = 41, nickname = "TOGE", otId = 1234,
              heldItem = "KINGS_ROCK", customField = "party-toge" } },
        boxes = { { { species = "KC_MISMAGIUS", level = 33, customField = "box-mis" } } },
        dayCare = { man = { mon = { species = "PR_TOGEKISS", level = 25, customField = "dc-toge" } },
            lady = {} },
        pokedex = { seen = { PR_TOGEKISS = true, KC_MISMAGIUS = true },
            caught = { PR_TOGEKISS = true } },
    }, {
        { sequence = 1, species = "KC_MISMAGIUS", source = { kind = "party", index = 3 },
          mon = { species = "KC_MISMAGIUS", level = 44, customField = "held-mis" } },
        { sequence = 2, species = "KC_HONCHKROW", source = { kind = "party", index = 4 },
          mon = { species = "KC_HONCHKROW", level = 45, customField = "held-honch" } },
    })
    loadPass(save)
    expectEqual(save.party[2].species, "TOGEKISS", "rename: party PR_TOGEKISS becomes TOGEKISS")
    expectEqual(save.party[2].nickname, "TOGE", "rename: nickname kept")
    expectEqual(save.party[2].otId, 1234, "rename: trainer id kept")
    expectEqual(save.party[2].heldItem, "KINGS_ROCK", "rename: held item kept")
    expectEqual(save.party[2].level, 41, "rename: level kept")
    expectEqual(save.party[2].customField, "party-toge", "rename: other fields kept")
    expectEqual(save.boxes[1][1].species, "MISMAGIUS", "rename: box KC_MISMAGIUS becomes MISMAGIUS")
    expectEqual(save.boxes[1][1].customField, "box-mis", "rename: box record kept")
    expectEqual(save.dayCare.man.mon.species, "TOGEKISS", "rename: Day-Care mon renamed")
    expectEqual(save.dayCare.man.mon.customField, "dc-toge", "rename: Day-Care record kept")
    expectEqual(save.party[3] and save.party[3].species, "MISMAGIUS",
        "rename: a held KC_MISMAGIUS comes back as MISMAGIUS in its own slot")
    expectEqual(save.party[3] and save.party[3].customField, "held-mis", "rename: held record kept")
    expectEqual(framework.exports.missingCount(), 1, "rename: only Honchkrow stays held")
    expectEqual(save.pokedex.caught.TOGEKISS, true, "rename: Pokedex caught carries over")
    expectEqual(save.pokedex.seen.MISMAGIUS, true, "rename: Pokedex seen carries over")
    -- a private id still registered is never touched
    pokemon.PR_TOGEKISS = shared("PR_TOGEKISS")
    local kept = guardianSave({ party = { { species = "PR_TOGEKISS", level = 9 } } })
    loadPass(kept)
    expectEqual(kept.party[1].species, "PR_TOGEKISS", "rename: a registered private id is kept")
    -- 0.11.1: Honchkrow's art chosen (developer 2026-12-17, "2) animated art"); once HONCHKROW is
    -- registered the held KC_HONCHKROW comes back as HONCHKROW.
    pokemon.HONCHKROW = shared("HONCHKROW")
    loadPass(save)
    local back
    for _, mon in ipairs(save.party) do if mon.customField == "held-honch" then back = mon end end
    expectEqual(back and back.species, "HONCHKROW", "rename: a held KC_HONCHKROW comes back as HONCHKROW")
    expectEqual(framework.exports.missingCount(), 0, "rename: nothing held once Honchkrow is registered")
    pokemon.PR_TOGEKISS, pokemon.TOGEKISS, pokemon.MISMAGIUS, pokemon.HONCHKROW = nil, nil, nil, nil
end

-- (F) REQUESTS 1383: the guardian visits every box the PC has (Bigger PC raises
-- src.core.gen2.Boxes.NUM_BOXES); 0.8.8 stopped at 14.
if arg and arg[1] then
    local Boxes = require("src.core.gen2.Boxes")
    local savedCount = Boxes.NUM_BOXES
    Boxes.NUM_BOXES = 16
    hideSpecies("TEST_PACK_GAMMA")
    local save = guardianSave({ party = { { species = "DITTO", level = 5 } },
        boxes = { [15] = { { species = "TEST_PACK_GAMMA", level = 9, customField = "box15" } } } })
    loadPass(save)
    expectEqual(#save.boxes[15], 0, "a custom mon in box 15 is hidden like any other")
    showSpecies("TEST_PACK_GAMMA")
    loadPass(save)
    expectEqual(save.boxes[15][1] and save.boxes[15][1].customField, "box15",
        "and comes back to box 15")
    Boxes.NUM_BOXES = savedCount
end
for _, speciesId in ipairs(guardedIds) do showSpecies(speciesId) end

local conflictParty = {}
for index = 1, 6 do
    conflictParty[index] = { species = "DITTO", level = index }
end
local conflictSave = {
    party = conflictParty,
    boxes = {},
    mail = { party = {}, box = {} },
    modData = {
        expanded_species = {
            saveGuardian = {
                format = 1,
                nextSequence = 3,
                catalog = {},
                missing = {
                    {
                        sequence = 1,
                        species = "TEST_PACK_ALPHA",
                        mon = { species = "TEST_PACK_ALPHA", customField = "fallback-box" },
                        source = { kind = "party", index = 2 },
                    },
                    {
                        sequence = 2,
                        species = "TEST_PACK_BETA",
                        mon = { species = "TEST_PACK_BETA", item = "FLOWER_MAIL",
                            customField = "wait-for-party" },
                        mail = { item = "FLOWER_MAIL", message = "WAIT SAFELY" },
                        source = { kind = "party", index = 3 },
                    },
                },
            },
        },
    },
}
local conflictResult = framework.exports.guardSave(conflictSave)
expectEqual(conflictResult.restored, 1,
    "full party sends a mail-free restored mon to an ordinary box")
expectEqual(conflictSave.boxes[1][1].customField, "fallback-box",
    "fallback box preserves the complete record")
expectEqual(conflictResult.remaining, 1,
    "MAIL mon remains hidden while no legal party destination exists")
table.remove(conflictSave.party, 6)
local secondConflictPass = framework.exports.guardSave(conflictSave)
expectEqual(secondConflictPass.restored, 1,
    "MAIL mon restores after a party slot becomes available")
expectEqual(conflictSave.party[3].customField, "wait-for-party",
    "delayed restore uses the original party position")
expectEqual(conflictSave.mail.party[3].message, "WAIT SAFELY",
    "delayed restore preserves the party MAIL record")

local checkpointDefinition = pokemon.TEST_PACK_ALPHA
local checkpointSave = {
    party = { { species = "TEST_PACK_ALPHA", level = 20,
        customField = "checkpoint-record" } },
    boxes = {},
    mail = { party = {}, box = {} },
    modData = {},
}
game.save = checkpointSave
framework.exports.guardSave(checkpointSave)
pokemon.TEST_PACK_ALPHA = nil
shownText = nil
eventCallbacks["checkpoint.restored"]({ game = game, kind = "overworld" })
expectEqual(framework.exports.missingCount(), 1,
    "successful checkpoint restore quarantines newly missing content")
expect(shownText and shownText:find("MOVED TO SAFE\nSTORAGE.", 1, true),
    "checkpoint restore gives an overworld safety notice")
pokemon.TEST_PACK_ALPHA = checkpointDefinition
framework.exports.guardSave(checkpointSave)
expectEqual(checkpointSave.party[1].customField, "checkpoint-record",
    "checkpoint-protected record restores when content returns")

-- REQUESTS 860 / 898 item 2: restore order. Hidden party/box members come back in their ORIGINAL
-- order whether their packs went missing in one load or in separate loads.
do
    local alphaDef, betaDef = pokemon.TEST_PACK_ALPHA, pokemon.TEST_PACK_BETA
    local function orderOf(list)
        local out = {}
        for i, mon in ipairs(list) do out[i] = mon.tag end
        return table.concat(out, ",")
    end
    local function freshSave()
        return {
            party = { { species = "TEST_PACK_ALPHA", level = 9, tag = "A" },
                      { species = "TEST_PACK_BETA", level = 9, tag = "B" },
                      { species = "DITTO", level = 9, tag = "D" } },
            boxes = { [1] = { { species = "DITTO", level = 5, tag = "x" },
                              { species = "TEST_PACK_ALPHA", level = 5, tag = "a" },
                              { species = "DITTO", level = 5, tag = "y" },
                              { species = "TEST_PACK_BETA", level = 5, tag = "b" } } },
            mail = { party = {}, box = {} },
            modData = {},
        }
    end

    -- same load: both packs missing at once
    local s = freshSave()
    game.save = s
    pokemon.TEST_PACK_ALPHA, pokemon.TEST_PACK_BETA = nil, nil
    framework.exports.guardSave(s)
    expectEqual(orderOf(s.party), "D", "same load: both hidden")
    expectEqual(orderOf(s.boxes[1]), "x,y", "same load: both hidden in the box")
    pokemon.TEST_PACK_ALPHA, pokemon.TEST_PACK_BETA = alphaDef, betaDef
    framework.exports.guardSave(s)
    expectEqual(orderOf(s.party), "A,B,D", "same load: party order restored (was A,D,B)")
    expectEqual(orderOf(s.boxes[1]), "x,a,y,b", "same load: box order restored")

    -- separate loads: BETA's pack goes first, ALPHA's on a later load
    s = freshSave()
    game.save = s
    pokemon.TEST_PACK_BETA = nil
    framework.exports.guardSave(s)
    expectEqual(orderOf(s.party), "A,D", "separate loads: BETA hidden first")
    pokemon.TEST_PACK_ALPHA = nil
    framework.exports.guardSave(s)
    expectEqual(orderOf(s.party), "D", "separate loads: ALPHA hidden next")
    expectEqual(orderOf(s.boxes[1]), "x,y", "separate loads: box members hidden")
    -- only one pack returns: it goes back in place, the other stays hidden
    pokemon.TEST_PACK_ALPHA = alphaDef
    framework.exports.guardSave(s)
    expectEqual(orderOf(s.party), "A,D", "separate loads: ALPHA alone returns to slot 1")
    expectEqual(orderOf(s.boxes[1]), "x,a,y", "separate loads: box ALPHA returns in place")
    pokemon.TEST_PACK_BETA = betaDef
    framework.exports.guardSave(s)
    expectEqual(orderOf(s.party), "A,B,D", "separate loads: party order restored (was B,A,D)")
    expectEqual(orderOf(s.boxes[1]), "x,a,y,b", "separate loads: box order restored")
    -- REQUESTS 1128: the restore sort must be a total order. 0.8.5's comparator cycled on
    -- party slot 2 (seq 1) < Day-Care (seq 2) < party slot 1 (seq 3) < party slot 2, and a cycle
    -- misorders only for some input orders, so every order of the three entries is tried.
    local perms = { {1,2,3}, {1,3,2}, {2,1,3}, {2,3,1}, {3,1,2}, {3,2,1} }
    for _, perm in ipairs(perms) do
        local label = "1128 order " .. table.concat(perm, "")
        s = freshSave()
        s.dayCare = { man = { mon = { species = "TEST_PACK_ALPHA", level = 7, tag = "M" } } }
        game.save = s
        pokemon.TEST_PACK_ALPHA, pokemon.TEST_PACK_BETA = nil, nil
        framework.exports.guardSave(s)
        local guardian
        for _, bucket in pairs(s.modData) do
            if type(bucket) == "table" and type(bucket.saveGuardian) == "table" then guardian = bucket.saveGuardian end
        end
        expect(guardian ~= nil, label .. ": guardian bucket found")
        local cycled, others = {}, {}
        for _, entry in ipairs(guardian.missing) do
            local src = entry.source or {}
            if src.kind == "party" and tonumber(src.index) == 1 then entry.sequence = 3; cycled[1] = entry
            elseif src.kind == "dayCare" then entry.sequence = 2; cycled[2] = entry
            elseif src.kind == "party" and tonumber(src.index) == 2 then entry.sequence = 1; cycled[3] = entry
            else others[#others + 1] = entry end
        end
        expect(cycled[1] and cycled[2] and cycled[3], label .. ": party 1, party 2 and Day-Care entries hidden")
        guardian.missing = { cycled[perm[1]], cycled[perm[2]], cycled[perm[3]] }
        for _, entry in ipairs(others) do guardian.missing[#guardian.missing + 1] = entry end
        pokemon.TEST_PACK_ALPHA, pokemon.TEST_PACK_BETA = alphaDef, betaDef
        local ok, err = pcall(framework.exports.guardSave, s)
        expect(ok, label .. ": restore does not raise: " .. tostring(err))
        expectEqual(orderOf(s.party), "A,B,D", label .. ": party order restored with a Day-Care entry waiting")
        expectEqual(orderOf(s.boxes[1]), "x,a,y,b", label .. ": box order restored alongside")
        expectEqual(s.dayCare.man.mon and s.dayCare.man.mon.tag, "M", label .. ": Day-Care mon back in the Day-Care")
    end
    expectEqual(framework.exports.missingCount(), 0, "restore-order cases leave nothing hidden")

    -- REQUESTS 860 item 2: the guardian listens at a low priority, after other mods' restores
    expectEqual(eventPriorities and eventPriorities["save.loading"], -100,
        "guardian save.loading runs after other listeners (priority -100)")
    expectEqual(eventPriorities and eventPriorities["checkpoint.restored"], -100,
        "guardian checkpoint.restored runs after other listeners (priority -100)")
end

game.save = {
    version = "crystal",
    party = {
        { species = "DITTO", level = 20, hp = 40, stats = { hp = 40 } },
    },
    boxes = {},
    currentBox = 1,
    player = { name = "TESTER", id = 1234, gender = "female" },
    pokedex = { seen = {}, caught = {} },
    tradeFlags = {},
}

package.loaded["src.battle.gen2.Mon"] = {
    new = function(_, species, level, opts)
        opts = opts or {}
        return {
            species = species,
            name = species,
            level = level,
            hp = 30,
            stats = { hp = 30 },
            dvs = opts.dvs,
            shiny = opts.shiny or (opts.dvs and opts.dvs.attack == 14),
            nickname = opts.nickname,
            item = opts.item,
            moves = opts.moves or {},
        }
    end,
    stampOT = function(save, mon)
        mon.ot = save.player.name
        mon.otId = save.player.id
        return mon
    end,
    hasCaughtData = function(version)
        return version == "crystal"
    end,
    setGiftCaughtData = function(mon, gender)
        mon.caughtTime = 0
        mon.caughtLevel = 0
        mon.caughtLocation = 126
        -- 0.8.9: the engine's vocabulary (gen2 Mon.CAUGHT_BY = unknown/girl/boy). This stub
        -- used to accept "female", which the real setter maps to UNKNOWN; that hid the bug.
        mon.caughtByGender = (gender == "girl" and "girl")
            or (gender == "boy" and "boy") or "unknown"
        return mon
    end,
}
if not (arg and arg[1]) then
    package.loaded["src.world.gen2.Trainers"] = {
        party = function(_, entry)
            local out = {}
            for _, row in ipairs(entry.roster or {}) do
                out[#out + 1] = {
                    species = row.species,
                    level = row.level,
                    item = row.item,
                    moves = row.moves or {},
                    hp = 30,
                    stats = { hp = 30 },
                    dvs = { attack = 9, defense = 8, speed = 8, special = 8 },
                    trainerBuilt = true,
                }
            end
            return out
        end,
    }
else
    package.loaded["src.world.gen2.Trainers"] = nil
end
package.loaded["src.pokemon.Party"] = {
    add = function(party, mon)
        if #party >= 6 then return false end
        party[#party + 1] = mon
        return true
    end,
    firstHealthy = function(party)
        for _, mon in ipairs(party or {}) do
            if (mon.hp or 0) > 0 then return mon end
        end
    end,
}
package.loaded["src.pokemon.Boxes"] = {
    deposit = function(save, mon)
        save.boxes[1] = save.boxes[1] or {}
        if #save.boxes[1] >= 20 then return nil end
        save.boxes[1][#save.boxes[1] + 1] = mon
        return 1
    end,
}
package.loaded["src.core.gen2.Unown"] = { registerCatch = function() end }

local trainerDiagnostic = framework.exports.diagnoseTrainerPatches(
    "YOUNGSTER", "JOEY1")
expect(not trainerDiagnostic.ok,
    "two providers replacing the same trainer position must be diagnosed")
expectEqual(trainerDiagnostic.baseSize, 2, "trainer diagnostic base size")
expectEqual(trainerDiagnostic.composedSize, 6, "trainer diagnostic composed size")
expectEqual(#framework.exports.trainerPatches("YOUNGSTER", "JOEY1"), 2,
    "trainer patch query lists both providers")

local vanillaTrainerParty = {
    { species = "VANILLA_019", level = 4 },
    { species = "VANILLA_020", level = 5 },
}
local trainerNextCalls = 0
local composedTrainerParty = trainerPartyHook(function(classId, memberId, party)
    trainerNextCalls = trainerNextCalls + 1
    expectEqual(classId, "YOUNGSTER", "trainer hook class id")
    expectEqual(memberId, "JOEY1", "trainer hook member id")
    expectEqual(party, vanillaTrainerParty, "trainer hook receives vanilla party")
    return party
end, "YOUNGSTER", "JOEY1", vanillaTrainerParty)
expectEqual(trainerNextCalls, 1, "trainer hook preserves the wrapped hook")
expectEqual(#vanillaTrainerParty, 2, "trainer patch must not mutate wrapped party")
expectEqual(#composedTrainerParty, 6, "trainer inserts respect the six-mon limit")
expectEqual(composedTrainerParty[1].species, "TEST_PACK_ALPHA",
    "trainer insert can use the first position")
expectEqual(composedTrainerParty[1].expandedForm, "winter",
    "vanilla trainer insert can select a cosmetic form")
expectEqual(composedTrainerParty[2].species, "TEST_PACK_GAMMA",
    "trainer replacement uses the current composed position")
expectEqual(composedTrainerParty[3].species, "TEST_PACK_BETA",
    "trainer insert can use a middle position")
expectEqual(composedTrainerParty[4].species, "VANILLA_020",
    "trainer insert preserves later vanilla members")
expectEqual(composedTrainerParty[5].species, "TEST_PACK_DELTA",
    "trainer insert can use the final position")
expectEqual(composedTrainerParty[6].species, "TEST_PACK_ZETA",
    "trainer patch can append without knowing the final position")
expectEqual(composedTrainerParty[3].dvs.attack, 9,
    "custom trainer member uses Gen 2's fixed trainer DVs")
local secondTrainerMove = composedTrainerParty[3].moves[2]
expectEqual(type(secondTrainerMove) == "table" and secondTrainerMove.id
        or secondTrainerMove,
    "GROWL", "custom trainer member keeps explicit moves")

local customTrainerParty = {
    { species = "TEST_PACK_ALPHA", level = 15 },
    { species = "TEST_PACK_BETA", level = 16 },
}
local decoratedCustomParty = trainerPartyHook(function(_, _, party) return party end,
    trainerClass.id, trainerClass.trainers[1].id, customTrainerParty)
expectEqual(decoratedCustomParty[1].expandedForm, "winter",
    "custom trainer helper applies its cosmetic form after Gen 2 builds the party")
expect(decoratedCustomParty ~= customTrainerParty,
    "custom trainer form decoration returns a composed party array")

local untouchedParty = { { species = "VANILLA_010", level = 3 } }
expectEqual(trainerPartyHook(function(_, _, party) return party end,
        "BUG_CATCHER", "DON", untouchedParty),
    untouchedParty, "unregistered vanilla trainer party remains identical")

local fullParty = vanillaSlots(6, "FULL_")
local guardedParty = trainerPartyHook(function(_, _, party) return party end,
    "ACE_TRAINER", "FULL1", fullParty)
expectEqual(#guardedParty, 6, "trainer insert cannot create a seventh member")
expectEqual(guardedParty[1].species, "FULL_1",
    "full-party guard keeps the original order")
expect(not framework.exports.diagnoseTrainerPatches("ACE_TRAINER", "FULL1").ok,
    "full-party overflow is diagnosed")

local helper = registeredCommands["test_species_pack:expanded_species"]
local shown = {}
local vm = {
    showRaw = function(_, text) shown[#shown + 1] = text end,
}
helper({ vm = vm }, "gift", "alpha_gift")
expectEqual(#game.save.party, 2, "gift adds custom species to party")
expectEqual(game.save.party[2].species, "TEST_PACK_ALPHA", "gift species")
expectEqual(game.save.party[2].expandedForm, "winter", "gift cosmetic form")
expectEqual(game.save.party[2].caughtLevel, 0,
    "Crystal gift receives native gift caught-level metadata")
expectEqual(game.save.party[2].caughtLocation, 126,
    "Crystal gift receives native gift landmark metadata")
expectEqual(game.save.party[2].caughtByGender, "girl",
    "Crystal gift records the player gender")
expect(game.save.pokedex.caught.TEST_PACK_ALPHA, "gift marks caught dex state")
helper({ vm = vm }, "gift", "alpha_gift")
expectEqual(#game.save.party, 2, "one-time gift cannot duplicate")

local stationaryCo
local stationaryVm = {}
function stationaryVm:resume(outcome)
    local ok, err = coroutine.resume(stationaryCo, outcome)
    expect(ok, "stationary command resume: " .. tostring(err))
end
stationaryCo = coroutine.create(function()
    helper({ vm = stationaryVm, object = 9 }, "stationary", "beta_statue")
end)
local stationaryOk, stationaryRequest = coroutine.resume(stationaryCo)
expect(stationaryOk, "stationary command should yield")
expectEqual(stationaryRequest.kind, "expanded_species_battle",
    "stationary command blocks the script")
expectEqual(battleStarted.wild.species, "TEST_PACK_BETA", "stationary species")
expectEqual(battleStarted.wild.dvs.attack, 14, "stationary shiny DVs")
battleDone("win")
expectEqual(coroutine.status(stationaryCo), "dead", "stationary resumes after battle")
expectEqual(disappearedObject, 9, "stationary helper hides its object")
expect(framework.exports.helperComplete(provider, "stationary", "beta_statue"),
    "stationary completion uses provider save")

-- 0.8.9 (REQUESTS 1383, ChatGPT 0.8.8 high): two mons built from ONE moves list must not
-- share it (battle spends PP in place on the record Mon.new keeps).
do
    local sharedMoves = { { id = "TACKLE", pp = 35 } }
    local partyBefore = #game.save.party
    framework.exports.givePokemon("TEST_PACK_BETA", 5, { moves = sharedMoves })
    framework.exports.givePokemon("TEST_PACK_BETA", 5, { moves = sharedMoves })
    local first = game.save.party[partyBefore + 1]
    local second = game.save.party[partyBefore + 2]
    expect(first and second, "two scripted gifts arrive")
    expect(first.moves ~= sharedMoves and second.moves ~= first.moves,
        "each gift gets its own move list")
    first.moves[1].pp = 10
    expectEqual(second.moves[1].pp, 35, "PP spent by one gift is not spent by the next")
    expectEqual(sharedMoves[1].pp, 35, "the provider's spec is untouched")
    for _ = 1, 2 do table.remove(game.save.party) end
end

-- 0.8.9 (REQUESTS 1290 / 1383): a CANCELLED battle (nil) is not a win.
do
    local cancelCo = coroutine.create(function()
        helper({ vm = {} }, "trainer", "alpha_tester")
    end)
    expect(coroutine.resume(cancelCo), "trainer command yields before cancel")
    expect(coroutine.resume(cancelCo, nil), "trainer command resumes on cancel")
    expect(not framework.exports.helperComplete(provider, "trainer", "alpha_tester"),
        "a cancelled one-time trainer is not marked done")
end

local trainerCo = coroutine.create(function()
    helper({ vm = {} }, "trainer", "alpha_tester")
end)
local trainerOk, trainerRequest = coroutine.resume(trainerCo)
expect(trainerOk, "trainer command should yield")
expectEqual(trainerRequest.kind, "battle", "trainer uses Gen 2 VM battle request")
expectEqual(trainerRequest.trainer.roster[2].species, "TEST_PACK_BETA",
    "trainer roster keeps custom species id")
expect(coroutine.resume(trainerCo, "win"), "trainer command resumes")
expect(framework.exports.helperComplete(provider, "trainer", "alpha_tester"),
    "trainer completion uses provider save")

local tradeCo = coroutine.create(function()
    helper({ vm = {} }, "trade", "alpha_for_beta")
end)
local tradeOk, tradeRequest = coroutine.resume(tradeCo)
expect(tradeOk, "trade command should yield")
expectEqual(tradeRequest.kind, "trade", "trade uses Gen 2 VM trade request")
expectEqual(tradeRequest.trade, 6, "custom trade follows six vanilla rows")
game.save.tradeFlags[6] = true
expect(coroutine.resume(tradeCo), "trade command resumes")
expect(framework.exports.helperComplete(provider, "trade", "alpha_for_beta"),
    "trade completion is stored under provider save")
expectEqual(game.save.tradeFlags[6], nil, "runtime trade flag does not leak")

-- 0.8.9 trade guard on Expanded Species' own rows (REQUESTS 1290; ChatGPT 0.8.6 highs).
do
    local NpcTrade = require("src.core.gen2.NpcTrade")
    local row = game.world.eventTables.trades[7]
    expect(row and row.expandedSpeciesTrade, "custom trade row is installed")
    local plain = { species = "TEST_PACK_BETA", level = 12, dvs = { 0x98, 0x88 } }
    expectEqual(NpcTrade.check(row, plain), nil, "an ordinary mon of the asked species trades")
    local lent = { species = "TEST_PACK_BETA", level = 12, dvs = { 0x98, 0x88 },
        onLoanFrom = "larry" }
    expectEqual(NpcTrade.check(row, lent), NpcTrade.DIALOG_WRONG,
        "a lent mon (onLoanFrom) is refused, as the wrong one")
    local reward = pokemon[row.get]
    pokemon[row.get] = nil
    expectEqual(NpcTrade.check(row, plain), NpcTrade.DIALOG_CANCEL,
        "a reward whose pack is off is refused BEFORE the done flag is written")
    pokemon[row.get] = reward
    expectEqual(row.dialog, "TRADE_DIALOGSET_COLLECTOR",
        "a trade with no dialog set uses a set the ROM has")
end

readyCallback({ game = game })
expectEqual(#data.gen2Pokedex.newOrder, 260, "hot reload must not duplicate Pokedex rows")
expectEqual(#data.gen2Pokedex.alphabeticalOrder, 260,
    "hot reload must not duplicate alphabetical rows")
expectEqual(#game.world.eventTables.trades, 7,
    "hot reload must not duplicate custom trade rows")

-- 0.8.9 (REQUESTS 1383, both reviewers): the hatch wrapper passes the world's fifth
-- argument (landmark/time) through, and a Day-Care withdrawal keeps an individual form.
if arg and arg[1] then
    local Breeding = require("src.core.gen2.Breeding")
    local originals = Breeding._expandedSpeciesFormOriginals
    local realHatch, realWithdraw = originals.hatch, originals.withdraw
    local seenWhere
    originals.hatch = function(_, _, _, _, where) seenWhere = where; return nil end
    originals.withdraw = function(_, save, which)
        local slot = Breeding.side(save, which)
        local mon = slot.mon
        slot.mon = nil
        return true, { species = mon.species, level = mon.level }, 100
    end
    readyCallback({ game = game })
    local where = { landmark = 9, timeOfDay = "DAY" }
    Breeding.hatch(data, { party = {} }, 1, nil, where)
    expect(seenWhere == where, "hatch passes the landmark and time through")
    local dcSave = { dayCare = { man = { mon = { species = "TEST_PACK_ALPHA",
        level = 20, expandedForm = "winter" } }, lady = {} } }
    local ok, rebuilt = Breeding.withdraw(data, dcSave, "man")
    expect(ok and rebuilt, "Day-Care withdraw returns the mon")
    expectEqual(rebuilt and rebuilt.expandedForm, "winter",
        "a Day-Care stay keeps the individual form")
    originals.hatch, originals.withdraw = realHatch, realWithdraw
    readyCallback({ game = game })
end

print(string.format(
    "PASS: allocated %d custom Gen 2 species at IDs 252-260; trainer inserts cover first, middle and final positions",
    #allocatedIds
))
