-- Growth curve harness (0.10.2, REQUESTS 2551).
--
--   luajit tests/growth_rates_harness.lua <engine root>
--
-- Runs main.lua over the engine's REAL content Registry (src/mods/Registry.lua) and checks:
--   * a species on GROWTH_ERRATIC / GROWTH_FLUCTUATING registers its curve first (Gen 2)
--   * level 100 totals 600,000 and 1,640,000, the games' boundary values, and every curve rises
--   * the engine's own Gen 2 level walk (src/battle/gen2/Mon.lua) reads the registered curve
--   * two carriers: one curve; the first rolled back alone keeps it
--   * a species on a vanilla curve registers nothing
--   * Gen 1 maps GROWTH_ERRATIC to ERRATIC and registers it
--   * a saved mon keeps its level: experience set to that level's floor when it does not fit;
--     a fitting total, an egg and a vanilla species are left alone (Gen 2 experience, Gen 1 exp)
local engineRoot = assert(arg and arg[1], "engine root argument is required")
engineRoot = engineRoot:gsub("\\", "/"):gsub("/$", "")
package.path = engineRoot .. "/?.lua;" .. engineRoot .. "/?/init.lua;" .. package.path
love = love or {}

local Registry = require("src.mods.Registry")
local GameVersion = require("src.core.GameVersion")

local failures = 0
local function check(name, cond)
    if cond then print("PASS " .. name) else failures = failures + 1; print("FAIL " .. name) end
end

local SOURCE = assert(io.open("main.lua", "rb")):read("*a")

local function world(gen)
    local w = { listeners = {}, mods = {}, logs = {},
        pokemon = Registry.new("pokemon", { semantics = "record" }),
        type_chart = Registry.new("type_chart", { semantics = "record" }),
        constants = Registry.new("constants", { semantics = "record" }),
        growth_rates = Registry.new("growth_rates", { semantics = "record" }) }
    local medium = gen == 2 and "GROWTH_MEDIUM_FAST" or "MEDIUM_FAST"
    w.medium = medium
    w.growth_rates:register(medium, { expForLevel = function(n) return n * n * n end }, "engine")
    for _, id in ipairs({ "NORMAL", "FLYING", "DRAGON", "ROCK", "BUG" }) do
        w.type_chart:register(id, { name = id, category = "physical" }, "engine")
    end
    function w.emit(name, payload)
        for _, entry in ipairs(w.listeners[name] or {}) do entry.cb(payload) end
    end
    return w
end

local function handle(reg, owner)
    return {
        register = function(_, id, v) return reg:register(id, v, owner) end,
        override = function(_, id, v) return reg:override(id, v, owner) end,
        patch = function(_, id, v) return reg:patch(id, v, owner) end,
        get = function(_, id) return reg:get(id) end,
        each = function(_) return reg:each() end,
    }
end

local function makeMod(w, id)
    local m = { id = id, exports = {}, events = {}, hooks = {}, log = {} }
    function m.events:on(name, cb)
        w.listeners[name] = w.listeners[name] or {}
        table.insert(w.listeners[name], { owner = id, cb = cb })
    end
    function m.hooks:wrap(name, fn) end
    for _, level in ipairs({ "info", "warn", "error" }) do
        m.log[level] = function(_, fmt, ...) table.insert(w.logs, { mod = id, text = string.format(fmt, ...) }) end
    end
    m.content = { pokemon = handle(w.pokemon, id), type_chart = handle(w.type_chart, id),
                  constants = handle(w.constants, id), growth_rates = handle(w.growth_rates, id) }
    m.find = function(other)
        local o = w.mods[other]
        return o and { id = other, version = o.version, exports = o.exports } or nil
    end
    return m
end

local function loadCopy(w, id, embedded)
    local init = assert(loadstring(SOURCE, "@main.lua"))()
    local m = makeMod(w, id)
    w.mods[id] = { version = "0.10.2", exports = m.exports }
    local api = init(m, embedded and { embedded = true } or nil)
    return m, (embedded and api or m.exports)
end

local function species(id, dex, growth)
    return {
        id = id, name = id, dex = dex, types = { "DRAGON", "FLYING" },
        baseStats = { hp = 50, attack = 50, defense = 50, speed = 50,
                      specialAttack = 50, specialDefense = 50 },
        catchRate = 45, baseExp = 100, growthRate = growth,
        levelMoves = { { level = 1, move = "TACKLE" } }, tmhm = {},
        spriteFront = "assets/species/" .. id:lower() .. "_front.png",
        spriteBack = "assets/species/" .. id:lower() .. "_back.png",
    }
end

local function rises(record)
    for n = 1, 99 do
        if record.expForLevel(n + 1) <= record.expForLevel(n) then return false, n end
    end
    return true
end

-- 1. Gen 2: both curves register, with the games' totals
GameVersion.set("crystal")
local erratic, fluctuating
do
    local w = world(2)
    local _, api = loadCopy(w, "indigo_conference", true)
    local host = makeMod(w, "indigo_conference")
    local a, how = api.registerShared(host, species("ALTARIA", 334, "GROWTH_ERRATIC"))
    local b = api.registerShared(host, species("BRELOOM", 286, "GROWTH_FLUCTUATING"))
    check("Gen 2: Erratic species registers", a ~= nil and how == "registered")
    check("Gen 2: Fluctuating species registers", b ~= nil)
    erratic, fluctuating = w.growth_rates:get("GROWTH_ERRATIC"), w.growth_rates:get("GROWTH_FLUCTUATING")
    check("Gen 2: GROWTH_ERRATIC registered", erratic and type(erratic.expForLevel) == "function")
    check("Gen 2: GROWTH_FLUCTUATING registered", fluctuating and type(fluctuating.expForLevel) == "function")
    -- level 100 totals and each formula's band edges
    local E, F = erratic.expForLevel, fluctuating.expForLevel
    check("Erratic 100 = 600,000", E(100) == 600000)
    check("Fluctuating 100 = 1,640,000", F(100) == 1640000)
    check("Erratic 49/50 = 120,001/125,000", E(49) == 120001 and E(50) == 125000)
    check("Erratic 67/68 = 249,633/257,834", E(67) == 249633 and E(68) == 257834)
    check("Erratic 97/98 = 571,333/583,539", E(97) == 571333 and E(98) == 583539)
    check("Fluctuating 14/15 = 1,591/1,957", F(14) == 1591 and F(15) == 1957)
    check("Fluctuating 35/36 = 42,017/46,656", F(35) == 42017 and F(36) == 46656)
    check("Fluctuating 50 = 142,500", F(50) == 142500)
    check("Erratic rises every level", (rises(erratic)))
    check("Fluctuating rises every level", (rises(fluctuating)))
    local vanilla = api.registerShared(host, species("SWABLU", 333, "GROWTH_MEDIUM_FAST"))
    local count = 0
    for _ in w.growth_rates:each() do count = count + 1 end
    check("a vanilla curve registers nothing new", vanilla ~= nil and count == 3)

    -- the engine's own Gen 2 level walk reads the registered curve
    local okMon, Mon = pcall(require, "src.battle.gen2.Mon")
    if okMon then
        local data = { growth_rates = { GROWTH_ERRATIC = erratic, GROWTH_FLUCTUATING = fluctuating } }
        local ge = Mon.growthFor(data, "GROWTH_ERRATIC")
        check("engine Mon: 600,000 exp is level 100 on Erratic", Mon.levelForExperience(ge, 600000) == 100)
        check("engine Mon: 124,999 exp is level 49 on Erratic", Mon.levelForExperience(ge, 124999) == 49)
        local gf = Mon.growthFor(data, "GROWTH_FLUCTUATING")
        check("engine Mon: 1,639,999 exp is level 99 on Fluctuating", Mon.levelForExperience(gf, 1639999) == 99)
    else
        print("SKIP engine Mon checks: " .. tostring(Mon))
    end
end

-- 2. Two carriers; the first rolled back alone keeps the curve
do
    local w = world(2)
    local _, a = loadCopy(w, "indigo_conference", true)
    local _, b = loadCopy(w, "johto_quest_pack", true)
    a.registerShared(makeMod(w, "indigo_conference"), species("ALTARIA", 334, "GROWTH_ERRATIC"))
    local rec = b.registerShared(makeMod(w, "johto_quest_pack"), species("ALTARIA", 334, "GROWTH_ERRATIC"))
    check("second carrier: species accepted", rec ~= nil)
    w.growth_rates:rollback("indigo_conference")
    local kept = w.growth_rates:get("GROWTH_ERRATIC")
    check("rollback of one carrier keeps GROWTH_ERRATIC", kept ~= nil and kept.expForLevel(100) == 600000)
end

-- 3. Gen 1
GameVersion.set("red")
do
    local w = world(1)
    local _, api = loadCopy(w, "indigo_conference", true)
    local ok, rec = pcall(api.registerShared, makeMod(w, "indigo_conference"),
        species("ALTARIA", 334, "GROWTH_ERRATIC"))
    local registered = w.pokemon:get("ALTARIA")
    check("Gen 1: species registers", ok and registered ~= nil)
    if not ok then print("  " .. tostring(rec)) end
    check("Gen 1: growthRate mapped to ERRATIC", registered and registered.growthRate == "ERRATIC")
    local curve = w.growth_rates:get("ERRATIC")
    check("Gen 1: ERRATIC registered", curve and curve.expForLevel(100) == 600000)
    local okG, Growth = pcall(require, "src.pokemon.Growth")
    if okG then
        local rates = { ERRATIC = curve }
        check("engine Growth: Gen 1 reads the registered curve",
            Growth.expForLevel("ERRATIC", 50, rates) == 125000
            and Growth.levelForExp("ERRATIC", 600000, 100, rates) == 100)
    else
        print("SKIP engine Growth checks: " .. tostring(Growth))
    end

    -- Gen 1 save: mon.exp
    local pokemon = { ALTARIA = registered }
    local moved = { species = "ALTARIA", level = 30, exp = 27000 }      -- MEDIUM_FAST(30)
    local game = { data = { pokemon = pokemon, growth_rates = { ERRATIC = curve } },
        save = { version = "red", modData = {}, party = { moved }, boxes = {} } }
    w.emit("mods.loaded", { data = game.data })
    w.emit("game.ready", { game = game })
    w.emit("save.loading", { raw = game.save })
    check("Gen 1 save: level kept, exp set to the Erratic floor", moved.level == 30 and moved.exp == curve.expForLevel(30))
end

-- 4. Gen 2 saves keep their levels
GameVersion.set("crystal")
do
    local w = world(2)
    local _, api = loadCopy(w, "expanded_species", false)
    local host = makeMod(w, "indigo_conference")
    api.registerShared(host, species("ALTARIA", 334, "GROWTH_ERRATIC"))
    api.registerShared(host, species("BRELOOM", 286, "GROWTH_FLUCTUATING"))
    local E = w.growth_rates:get("GROWTH_ERRATIC")
    local F = w.growth_rates:get("GROWTH_FLUCTUATING")
    local pokemon = { ALTARIA = w.pokemon:get("ALTARIA"), BRELOOM = w.pokemon:get("BRELOOM"),
        PIDGEY = { id = "PIDGEY", dex = 16, growthRate = "GROWTH_MEDIUM_SLOW" } }
    -- saved under the old Medium Fast curve (n^3)
    local below = { species = "ALTARIA", level = 40, experience = 64000 + 10, hp = 90, dvs = { attack = 7 } }
    local above = { species = "BRELOOM", level = 40, experience = 64000 + 500 }
    local fits = { species = "ALTARIA", level = 40, experience = E.expForLevel(40) + 3 }
    local top = { species = "ALTARIA", level = 100, experience = 1000000 }
    local egg = { species = "ALTARIA", level = 5, experience = 1, isEgg = true }
    local vanilla = { species = "PIDGEY", level = 10, experience = 5 }
    local boxed = { species = "BRELOOM", level = 20, experience = 8000 }
    local game = { data = { pokemon = pokemon,
            growth_rates = { GROWTH_ERRATIC = E, GROWTH_FLUCTUATING = F,
                GROWTH_MEDIUM_SLOW = { expForLevel = function(n) return n * n * n end } } },
        save = { version = "crystal", modData = {}, party = { below, above, fits, top, egg, vanilla },
                 boxes = { { boxed } } } }
    local aboveBefore = above.experience
    w.emit("mods.loaded", { data = game.data })
    w.emit("game.ready", { game = game })
    w.emit("save.loading", { raw = game.save })
    check("save: below the new floor -> level kept, exp = floor",
        below.level == 40 and below.experience == E.expForLevel(40))
    check("save: HP and DVs untouched", below.hp == 90 and below.dvs.attack == 7)
    check("save: Fluctuating 64,500 at level 40 -> 66,560 (its floor), level kept",
        aboveBefore == 64500 and above.level == 40 and above.experience == 66560)
    check("save: a fitting total is left alone", fits.experience == E.expForLevel(40) + 3)
    check("save: level 100 set to 600,000", top.level == 100 and top.experience == 600000)
    check("save: an egg is left alone", egg.experience == 1)
    check("save: a vanilla species is left alone", vanilla.experience == 5)
    check("save: a boxed mon is settled too", boxed.level == 20 and boxed.experience == F.expForLevel(20))
end

-- 5. Base experience above 255 (0.10.3, Desk base-exp-2551): registers 255, plays baseExpFull
for _, gen in ipairs({ 2, 1 }) do
    GameVersion.set(gen == 2 and "crystal" or "red")
    local w = world(gen)
    local _, api = loadCopy(w, "expanded_species", false)
    local def = species("AUDINO", 531, gen == 2 and "GROWTH_MEDIUM_FAST" or "GROWTH_MEDIUM_FAST")
    def.baseExp, def.baseExpFull = 255, 390
    local ok, why = pcall(api.registerShared, makeMod(w, "indigo_conference"), def)
    local registered = w.pokemon:get("AUDINO")
    check("Gen " .. gen .. ": a baseExpFull species registers at 255", ok and registered and registered.baseExp == 255)
    if not ok then print("  " .. tostring(why)) end
    local merged = {}
    for k, v in pairs(registered or {}) do merged[k] = v end
    local plain = { id = "SHUCKLE2", dex = 702, baseExp = 100, baseExpFull = 900 }
    local vanilla = { id = "CHANSEY", dex = 113, baseExp = 255, baseExpFull = 395 }
    local game = { data = { pokemon = { AUDINO = merged, CHANSEY = vanilla } }, save = { modData = {}, party = {}, boxes = {} } }
    w.emit("mods.loaded", { data = game.data })
    w.emit("game.ready", { game = game })
    check("Gen " .. gen .. ": the merged species plays 390", merged.baseExp == 390)
    check("Gen " .. gen .. ": a vanilla species is left alone", vanilla.baseExp == 255)
    w.emit("game.ready", { game = game })
    check("Gen " .. gen .. ": applying twice changes nothing", merged.baseExp == 390)
    if gen == 2 then
        local okMon, Mon = pcall(require, "src.battle.gen2.Mon")
        if okMon then
            -- 390 * 50 / 7 = 2785 (255 gave 1821)
            check("engine Mon: a level-50 Audino gives 2,785 exp", Mon.experienceGain(merged, 50, 1, false) == 2785)
        end
    else
        local okE, Experience = pcall(require, "src.battle.Experience")
        if okE then
            check("engine Experience: Gen 1 level-50 Audino gives 2,785 exp",
                Experience.gainFor(merged, 50, false, 1, false, nil) == 2785)
        else
            print("SKIP engine Experience: " .. tostring(Experience))
        end
    end
end

os.exit(failures == 0 and 0 or 1)
