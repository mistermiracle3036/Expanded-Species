-- FAIRY type registration harness (0.9.0, REQUESTS 2485).
--
--   luajit tests/fairy_type_harness.lua <engine root> [<Modern-Battles root>]
--
-- Runs main.lua over the engine's REAL content Registry (src/mods/Registry.lua)
-- for pokemon, type_chart and constants, with Modern Battles' REAL
-- lib/rules/fairy.lua as the other registrant when its root is given, and checks
-- exchange/CONTRACTS.md "FAIRY type registration":
--   * a catalog species typed FAIRY registers with no Modern Battles loaded
--   * both load orders against Modern Battles: one FAIRY, one type byte
--   * the byte search skips a byte another mod reserved
--   * a carrier rolled back alone leaves FAIRY in place
--   * Gen 1 registers FAIRY without a type byte
--   * a saved mon of a re-typed species gains Fairy; a formed mon is left alone
local engineRoot = assert(arg and arg[1], "engine root argument is required")
engineRoot = engineRoot:gsub("\\", "/"):gsub("/$", "")
local mbRoot = arg[2] and arg[2]:gsub("\\", "/"):gsub("/$", "") or nil
package.path = engineRoot .. "/?.lua;" .. engineRoot .. "/?/init.lua;" .. package.path
love = love or {}

local Registry = require("src.mods.Registry")
local GameVersion = require("src.core.GameVersion")

local failures = 0
local function check(name, cond)
    if cond then print("PASS " .. name) else failures = failures + 1; print("FAIL " .. name) end
end

local SOURCE = assert(io.open("main.lua", "rb")):read("*a")

-- Crystal's type bytes (constants "types"), 0-27 occupied.
local GEN2_TYPES = { NORMAL = 0, FIGHTING = 1, FLYING = 2, POISON = 3, GROUND = 4, ROCK = 5,
    BIRD = 6, BUG = 7, GHOST = 8, STEEL = 9, CURSE_TYPE = 19, FIRE = 20, WATER = 21, GRASS = 22,
    ELECTRIC = 23, PSYCHIC_TYPE = 24, ICE = 25, DRAGON = 26, DARK = 27 }

local function world(gen, reserved)
    local w = { listeners = {}, chains = {}, mods = {}, logs = {},
        pokemon = Registry.new("pokemon", { semantics = "record" }),
        type_chart = Registry.new("type_chart", { semantics = "record" }),
        constants = Registry.new("constants", { semantics = "record" }) }
    for id, byte in pairs(GEN2_TYPES) do
        w.type_chart:register(id, { name = id, category = "physical",
            index = gen == 2 and byte or nil }, "engine")
    end
    if gen == 2 then
        local types = {}
        for id, byte in pairs(GEN2_TYPES) do types[id] = byte end
        w.constants:register("types", types, "engine")
    end
    if reserved then
        w.type_chart:register("SOUND", { name = "SOUND", category = "special", index = reserved }, "sound_mod")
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
                  constants = handle(w.constants, id) }
    m.find = function(other)
        local o = w.mods[other]
        return o and { id = other, version = o.version, exports = o.exports } or nil
    end
    return m
end

local function loadCopy(w, id, embedded)
    local init = assert(loadstring(SOURCE, "@main.lua"))()
    local m = makeMod(w, id)
    w.mods[id] = { version = "0.9.0", exports = m.exports }
    local api = init(m, embedded and { embedded = true } or nil)
    return m, (embedded and api or m.exports)
end

local function species(id, dex, types)
    return {
        id = id, name = id, dex = dex, types = types,
        baseStats = { hp = 50, attack = 50, defense = 50, speed = 50,
                      specialAttack = 50, specialDefense = 50 },
        catchRate = 45, baseExp = 100, growthRate = "MEDIUM_FAST",
        levelMoves = { { level = 1, move = "TACKLE" } }, tmhm = {},
        spriteFront = "assets/species/" .. id:lower() .. "_front.png",
        spriteBack = "assets/species/" .. id:lower() .. "_back.png",
    }
end

local Fairy = mbRoot and assert(loadfile(mbRoot .. "/lib/rules/fairy.lua"))() or nil
local function installModernBattles(w)
    local m = makeMod(w, "modern_battles")
    return Fairy.install(m, { chart_order = { "FAIRY>DRAGON" }, chart = { ["FAIRY>DRAGON"] = 20 } })
end

local function fairyCount(w)
    local n = 0
    for id in w.type_chart:each() do if id == "FAIRY" then n = n + 1 end end
    return n
end

-- 1. No Modern Battles (Gen 2)
GameVersion.set("crystal")
do
    local w = world(2)
    local _, api = loadCopy(w, "indigo_conference", true)
    local rec, how = api.registerShared(w.mods.indigo_conference and makeMod(w, "indigo_conference"),
        species("SYLVEON", 700, { "FAIRY" }))
    check("no MB: Fairy species registers", rec ~= nil and how == "registered")
    local fairy = w.type_chart:get("FAIRY")
    check("no MB: FAIRY type registered at byte 28", fairy and fairy.index == 28 and fairy.category == "special")
    check("no MB: constants types FAIRY = 28", (w.constants:get("types") or {}).FAIRY == 28)
    local rec2 = api.registerShared(makeMod(w, "indigo_conference"), species("RALTS", 280, { "PSYCHIC_TYPE" }))
    check("no MB: non-Fairy species unaffected", rec2 ~= nil and fairyCount(w) == 1)
end

-- 2. Byte search skips a reserved byte
do
    local w = world(2, 28)
    local _, api = loadCopy(w, "johto_quest_pack", true)
    api.registerShared(makeMod(w, "johto_quest_pack"), species("SYLVEON", 700, { "FAIRY" }))
    local fairy = w.type_chart:get("FAIRY")
    check("reserved byte 28 skipped: FAIRY at 29", fairy and fairy.index == 29)
end

if Fairy then
    -- 3. Expanded Species first, then Modern Battles
    do
        local w = world(2)
        local _, api = loadCopy(w, "indigo_conference", true)
        api.registerShared(makeMod(w, "indigo_conference"), species("SYLVEON", 700, { "FAIRY" }))
        local ok, result = pcall(installModernBattles, w)
        check("ES then MB: MB installs without a duplicate error", ok and result.active)
        check("ES then MB: MB does not claim ownership", ok and result.owned == false)
        check("ES then MB: one FAIRY at byte 28", fairyCount(w) == 1 and w.type_chart:get("FAIRY").index == 28)
        check("ES then MB: MB's matchup lands", (w.type_chart:get("FAIRY>DRAGON") or {}).multiplier == 20)
    end
    -- 4. Modern Battles first, then Expanded Species
    do
        local w = world(2)
        local result = installModernBattles(w)
        local _, api = loadCopy(w, "indigo_conference", true)
        local rec, how = api.registerShared(makeMod(w, "indigo_conference"), species("SYLVEON", 700, { "FAIRY" }))
        check("MB then ES: MB owns FAIRY", result.owned == true)
        check("MB then ES: species registers", rec ~= nil and how == "registered")
        check("MB then ES: still one FAIRY at MB's byte", fairyCount(w) == 1 and w.type_chart:get("FAIRY").index == 28)
        check("MB then ES: constants types unchanged", (w.constants:get("types") or {}).FAIRY == 28)
    end
else
    print("SKIP load-order cases: no Modern-Battles root given")
end

-- 5. Two carriers; the first is rolled back alone
do
    local w = world(2)
    local _, a = loadCopy(w, "indigo_conference", true)
    local _, b = loadCopy(w, "johto_quest_pack", true)
    a.registerShared(makeMod(w, "indigo_conference"), species("SYLVEON", 700, { "FAIRY" }))
    b.registerShared(makeMod(w, "johto_quest_pack"), species("SYLVEON", 700, { "FAIRY" }))
    w.type_chart:rollback("indigo_conference")
    w.pokemon:rollback("indigo_conference")
    local fairy = w.type_chart:get("FAIRY")
    check("rollback of one carrier keeps FAIRY", fairy ~= nil and fairy.index == 28)
    check("rollback of one carrier keeps the species", w.pokemon:get("SYLVEON") ~= nil)
end

-- 6. Gen 1
GameVersion.set("red")
do
    local w = world(1)
    local _, api = loadCopy(w, "indigo_conference", true)
    local ok, rec = pcall(api.registerShared, makeMod(w, "indigo_conference"),
        species("SYLVEON", 700, { "FAIRY" }))
    local fairy = w.type_chart:get("FAIRY")
    check("Gen 1: FAIRY registered", ok and fairy ~= nil)
    check("Gen 1: no type byte, no constants patch", fairy and fairy.index == nil and w.constants:get("types") == nil)
    if not ok then print("  " .. tostring(rec)) end
end

-- 7. Saved mons gain Fairy (Gen 2)
GameVersion.set("crystal")
do
    local w = world(2)
    local _, api = loadCopy(w, "expanded_species", false)
    local host = makeMod(w, "indigo_conference")
    api.registerShared(host, species("RALTS", 280, { "PSYCHIC_TYPE", "FAIRY" }))
    api.registerShared(host, species("SHUCKLE2", 701, { "BUG", "ROCK" }))
    local pokemon = { RALTS = w.pokemon:get("RALTS"), SHUCKLE2 = w.pokemon:get("SHUCKLE2") }
    local ralts = { species = "RALTS", types = { "PSYCHIC_TYPE" }, hp = 17, dvs = { attack = 3 } }
    local formed = { species = "RALTS", types = { "PSYCHIC_TYPE" }, expandedForm = "winter" }
    local boxed = { species = "RALTS", types = { "PSYCHIC_TYPE" } }
    local other = { species = "SHUCKLE2", types = { "BUG", "ROCK" } }
    local game = { data = { pokemon = pokemon },
        save = { version = "crystal", modData = {}, party = { ralts, formed, other }, boxes = { { boxed } } } }
    w.emit("mods.loaded", { data = game.data })
    w.emit("game.ready", { game = game })
    -- the guardian runs on save.loading over the raw save (main.lua onEvent)
    w.emit("save.loading", { raw = game.save })
    check("save: party Ralts gains Fairy", ralts.types[1] == "PSYCHIC_TYPE" and ralts.types[2] == "FAIRY")
    check("save: HP and DVs untouched", ralts.hp == 17 and ralts.dvs.attack == 3)
    check("save: boxed Ralts gains Fairy", boxed.types[2] == "FAIRY")
    check("save: a formed mon is left alone", #formed.types == 1)
    check("save: a non-Fairy species is left alone", other.types[1] == "BUG" and other.types[2] == "ROCK")
end

print(failures == 0 and "ALL PASS" or (failures .. " FAILED"))
os.exit(failures == 0 and 0 or 1)
