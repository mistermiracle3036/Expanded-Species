-- Evolution conditions harness (0.10.0; developer 2026-12-12: evolutions work as in the games).
--
--   luajit tests/evolution_conditions_harness.lua <engine root>
--
-- Drives the engine's REAL src/core/gen2/Evolution.lua (Evolution.check -> the evolution.check
-- hook chain -> rowMatches) with main.lua's hook installed, over the engine's real Registry for
-- pokemon and evolution_methods. Checks every EVOLVE_ES condition both ways, the gates (link,
-- stone use, Everstone, level), a vanilla prevo wired through evolvesFrom, an unknown condition,
-- Nincada's shed, and the move-use counter.
local engineRoot = assert(arg and arg[1], "engine root argument is required")
engineRoot = engineRoot:gsub("\\", "/"):gsub("/$", "")
package.path = engineRoot .. "/?.lua;" .. engineRoot .. "/?/init.lua;" .. package.path
love = love or {}

local Registry = require("src.mods.Registry")
require("src.core.GameVersion").set("crystal")

local failures = 0
local function check(name, cond)
    if cond then print("PASS " .. name) else failures = failures + 1; print("FAIL " .. name) end
end

-- one world: listeners + hook chains, and a stand-in Runtime the real Evolution.lua calls
local w = { listeners = {}, chains = {}, mods = {}, logs = {},
    pokemon = Registry.new("pokemon", { semantics = "record" }),
    evolution_methods = Registry.new("evolution_methods", { semantics = "record" }) }
function w.emit(name, payload)
    for _, entry in ipairs(w.listeners[name] or {}) do entry.cb(payload) end
end
package.loaded["src.mods.Runtime"] = {
    wantsHook = function(name) return w.chains[name] ~= nil and #w.chains[name] > 0 end,
    wants = function(name) return w.listeners[name] ~= nil end,
    call = function(name, vanilla, ...)
        local chain = w.chains[name] or {}
        local function step(i, ...)
            if i < 1 then return vanilla(...) end
            return chain[i](function(...) return step(i - 1, ...) end, ...)
        end
        return step(#chain, ...)
    end,
    emit = function(name, payload) w.emit(name, payload) end,
    reportError = function() end,
}
local Evolution = require("src.core.gen2.Evolution")

local function handle(reg, owner)
    return {
        register = function(_, id, v) return reg:register(id, v, owner) end,
        override = function(_, id, v) return reg:override(id, v, owner) end,
        patch = function(_, id, v) return reg:patch(id, v, owner) end,
        get = function(_, id) return reg:get(id) end,
        each = function(_) return reg:each() end,
    }
end
local seasonsWeather = nil
local function makeMod(id)
    local m = { id = id, exports = {}, events = {}, hooks = {}, log = {} }
    function m.events:on(name, cb)
        w.listeners[name] = w.listeners[name] or {}
        table.insert(w.listeners[name], { owner = id, cb = cb })
    end
    function m.hooks:wrap(name, fn)
        w.chains[name] = w.chains[name] or {}
        table.insert(w.chains[name], fn)
    end
    for _, level in ipairs({ "info", "warn", "error" }) do
        m.log[level] = function() end
    end
    m.content = { pokemon = handle(w.pokemon, id), evolution_methods = handle(w.evolution_methods, id) }
    m.find = function(other)
        if other == "seasons" then
            return { id = "seasons", exports = { battle_weather = function() return seasonsWeather end } }
        end
        local o = w.mods[other]
        return o and { id = other, version = o.version, exports = o.exports } or nil
    end
    return m
end

-- engine-owned vanilla records
for id, record in pairs(Evolution.METHODS) do w.evolution_methods:register(id, record, "engine") end
local function vanilla(id, types, evolutions)
    w.pokemon:register(id, { id = id, name = id, dex = 190, types = types, evolutions = evolutions or {},
        baseStats = { hp = 55, attack = 70, defense = 55, speed = 85, specialAttack = 40, specialDefense = 55 },
        genderRatio = 127, growthRate = "FAST", levelMoves = {} }, "engine")
end
vanilla("AIPOM", { "NORMAL" })
vanilla("REMORAID", { "WATER" })
vanilla("UMBREON", { "DARK" })
vanilla("NINJASK", { "BUG", "FLYING" })

local SOURCE = assert(io.open("main.lua", "rb")):read("*a")
local init = assert(loadstring(SOURCE, "@main.lua"))()
local es = makeMod("expanded_species")
w.mods.expanded_species = { version = "0.10.0", exports = es.exports }
init(es, nil)
local api = es.exports  -- the framework's API is its exports

local function species(id, dex, extra)
    local d = { id = id, name = id, dex = dex, types = { "NORMAL" },
        baseStats = { hp = 50, attack = 50, defense = 50, speed = 50, specialAttack = 50, specialDefense = 50 },
        catchRate = 45, baseExp = 100, growthRate = "MEDIUM_FAST", genderRatio = 127,
        levelMoves = { { level = 1, move = "TACKLE" } }, tmhm = {},
        spriteFront = "assets/species/" .. id:lower() .. "_front.png",
        spriteBack = "assets/species/" .. id:lower() .. "_back.png" }
    for k, v in pairs(extra or {}) do d[k] = v end
    return d
end
local host = makeMod("indigo_conference")
local function reg(d)
    local rec, how = api.registerShared(host, d)
    assert(rec, "register " .. d.id .. ": " .. tostring(how))
end
local ES = "EVOLVE_ES"
reg(species("AMBIPOM", 424, { evolvesFrom = { { species = "AIPOM", conditions = { knowsMove = "DOUBLE_HIT" } } } }))
reg(species("VESPIQUEN", 416))
reg(species("COMBEE", 415, { evolutions = { { method = ES, into = "VESPIQUEN", level = 21 } },
    evolutionConditions = { VESPIQUEN = { gender = "female" } } }))
reg(species("AURORUS", 699))
reg(species("AMAURA", 698, { evolutions = { { method = ES, into = "AURORUS", level = 39 } },
    evolutionConditions = { AURORUS = { time = "night" } } }))
reg(species("MANTINE2", 226))
reg(species("MANTYKE", 458, { evolutions = { { method = ES, into = "MANTINE2" } },
    evolutionConditions = { MANTINE2 = { partySpecies = "REMORAID" } } }))
reg(species("PANGORO", 675))
reg(species("PANCHAM", 674, { evolutions = { { method = ES, into = "PANGORO", level = 32 } },
    evolutionConditions = { PANGORO = { partyType = "DARK" } } }))
reg(species("GOODRA", 706))
reg(species("SLIGGOO", 705, { evolutions = { { method = ES, into = "GOODRA", level = 50 } },
    evolutionConditions = { GOODRA = { weather = { "rain", "fog" } } } }))
reg(species("SILCOON", 266)); reg(species("CASCOON", 268))
reg(species("WURMPLE", 265, { evolutions = { { method = ES, into = "SILCOON", level = 7 },
                                              { method = ES, into = "CASCOON", level = 7 } },
    evolutionConditions = { SILCOON = { hiddenHalf = "low" }, CASCOON = { hiddenHalf = "high" } } }))
reg(species("SILVALLY", 773))
reg(species("TYPENULL", 772, { evolutions = { { method = ES, into = "SILVALLY" } },
    evolutionConditions = { SILVALLY = { minHappiness = 160 } } }))
reg(species("FUTUREMON", 900))
reg(species("ODDMON", 901, { evolutions = { { method = ES, into = "FUTUREMON" } },
    evolutionConditions = { FUTUREMON = { notARealCondition = true } } }))
vanilla("EEVEE", { "NORMAL" }, { { method = "EVOLVE_ITEM", into = "VAPOREON", item = "WATER_STONE" } })
reg(species("LEAFEON", 470, { evolvesFrom = { { species = "EEVEE", method = "EVOLVE_ITEM", item = "LEAF_STONE" } } }))
reg(species("WYRDEER", 899, { evolvesFrom = { { species = "AIPOM", conditions = { moveUses = { move = "PSYSHIELD_BASH", count = 3 } } } } }))
reg(species("SHEDINJA", 292))
reg(species("DEOXYS", 386, { baseStats = { hp = 50, attack = 150, defense = 50, speed = 150, specialAttack = 150, specialDefense = 50 } }))
reg(species("DEOXYS_DEFENSE", 386, { baseStats = { hp = 50, attack = 70, defense = 160, speed = 90, specialAttack = 70, specialDefense = 160 } }))
reg(species("NINCADA", 290, { evolutions = { { method = "EVOLVE_LEVEL", into = "NINJASK", level = 20 } },
    evolutionShed = { into = "SHEDINJA", when = "NINJASK" } }))

-- the loaded data, as the merge would leave it
local data = { pokemon = {}, moves = { MOONBLAST = { type = "FAIRY" }, TACKLE = { type = "NORMAL" } } }
for id in w.pokemon:each() do data.pokemon[id] = w.pokemon:get(id) end
data.gen2EvolutionMethods = {}
for id in w.evolution_methods:each() do data.gen2EvolutionMethods[id] = w.evolution_methods:get(id) end
local game = { data = data, save = { version = "crystal", modData = {}, party = {}, inventory = {} } }
w.emit("mods.loaded", { data = data })
w.emit("game.ready", { game = game })

local DVS = { attack = 15, defense = 15, speed = 15, special = 15 }  -- male on GENDER_F50
local DVS_F = { attack = 0, defense = 0, speed = 0, special = 0 }   -- female on GENDER_F50
local function mon(sp, level, extra)
    local m = { species = sp, level = level, dvs = DVS, moves = { { id = "TACKLE" } }, happiness = 70 }
    for k, v in pairs(extra or {}) do m[k] = v end
    return m
end
local function into(m, ctx)
    local entry = Evolution.check(data.pokemon[m.species], m, ctx or { timeOfDay = "DAY" }, data)
    return entry and entry.into or nil
end

-- vanilla prevo wired through evolvesFrom
local aipom = data.pokemon.AIPOM
check("AIPOM gains an EVOLVE_ES row into AMBIPOM", aipom.evolutions[1] and aipom.evolutions[1].method == ES
    and aipom.evolutions[1].into == "AMBIPOM")
check("AIPOM carries the knows-a-move condition", aipom.evolutionConditions.AMBIPOM.knowsMove == "DOUBLE_HIT")
check("knowsMove: Aipom without Double Hit stays", into(mon("AIPOM", 30)) == nil)
check("knowsMove: Aipom knowing Double Hit evolves", into(mon("AIPOM", 30, { moves = { { id = "DOUBLE_HIT" } } })) == "AMBIPOM")
check("Everstone stops it", into(mon("AIPOM", 30, { moves = { { id = "DOUBLE_HIT" } }, item = "EVERSTONE" })) == nil)
check("not during a trade link", into(mon("AIPOM", 30, { moves = { { id = "DOUBLE_HIT" } } }), { link = true }) == nil)
check("not from a stone's use", into(mon("AIPOM", 30, { moves = { { id = "DOUBLE_HIT" } } }), { force = true, item = "MOON_STONE" }) == nil)
-- a stone evolution wired onto a vanilla prevo keeps the prevo's own rows
check("EEVEE keeps Vaporeon and gains Leafeon", #data.pokemon.EEVEE.evolutions == 2)
check("stone: Eevee + Leaf Stone becomes Leafeon", into(mon("EEVEE", 5), { force = true, item = "LEAF_STONE" }) == "LEAFEON")
check("stone: Eevee + Water Stone still Vaporeon", into(mon("EEVEE", 5), { force = true, item = "WATER_STONE" }) == "VAPOREON")
check("stone: levelling Eevee does not make Leafeon", into(mon("EEVEE", 50)) == nil)
-- gender
check("gender: male Combee stays", into(mon("COMBEE", 21)) == nil)
check("gender: female Combee evolves at 21", into(mon("COMBEE", 21, { dvs = DVS_F })) == "VESPIQUEN")
check("level: female Combee at 20 stays", into(mon("COMBEE", 20, { dvs = DVS_F })) == nil)
-- time
check("time: Amaura by day stays", into(mon("AMAURA", 39), { timeOfDay = "DAY" }) == nil)
check("time: Amaura at night evolves", into(mon("AMAURA", 39), { timeOfDay = "NITE" }) == "AURORUS")
-- party
local mantyke = mon("MANTYKE", 10)
game.save.party = { mantyke }
check("party: Mantyke alone stays", into(mantyke) == nil)
game.save.party = { mantyke, mon("REMORAID", 10) }
check("party: Mantyke with Remoraid evolves", into(mantyke) == "MANTINE2")
local pancham = mon("PANCHAM", 32)
game.save.party = { pancham, mon("REMORAID", 10) }
check("party type: Pancham without a Dark type stays", into(pancham) == nil)
game.save.party = { pancham, mon("UMBREON", 10) }
check("party type: Pancham with a Dark type evolves", into(pancham) == "PANGORO")
game.save.party = { mon("UMBREON", 10, { isEgg = true }), pancham }
check("party type: an egg does not count", into(pancham) == nil)
-- weather
seasonsWeather = nil
check("weather: Sliggoo on a clear day stays", into(mon("SLIGGOO", 50)) == nil)
seasonsWeather = "rain"
check("weather: Sliggoo in the rain evolves", into(mon("SLIGGOO", 50)) == "GOODRA")
seasonsWeather = "snow"
check("weather: Sliggoo in snow stays", into(mon("SLIGGOO", 50)) == nil)
seasonsWeather = nil
-- hidden split
local a, b = into(mon("WURMPLE", 7, { dvs = DVS_F })), into(mon("WURMPLE", 7, { dvs = { attack = 0, defense = 0, speed = 0, special = 5 } }))
check("hidden half: two Wurmple take different branches", a and b and a ~= b)
check("hidden half: the same Wurmple always takes the same one", into(mon("WURMPLE", 7, { dvs = DVS_F })) == a)
-- happiness
check("friendship: Type: Null at 159 stays", into(mon("TYPENULL", 5, { happiness = 159 })) == nil)
check("friendship: Type: Null at 160 evolves", into(mon("TYPENULL", 5, { happiness = 160 })) == "SILVALLY")
-- unknown condition
check("an unknown condition refuses", into(mon("ODDMON", 50)) == nil)
-- an ordinary vanilla row still goes through
check("a plain EVOLVE_LEVEL row still fires", into(mon("NINCADA", 20)) == "NINJASK")
-- move uses (AIPOM -> WYRDEER here only to test the counter)
local basher = mon("AIPOM", 30)
for _ = 1, 2 do w.emit("battle.move_used", { user = basher, side = "player", moveId = "PSYSHIELD_BASH" }) end
w.emit("battle.move_used", { user = basher, side = "enemy", moveId = "PSYSHIELD_BASH" })
check("move uses: two uses are not enough", into(basher) == nil)
w.emit("battle.move_used", { user = basher, side = "player", moveId = "PSYSHIELD_BASH" })
check("move uses: the enemy's uses are not counted, three are", basher.expandedSpeciesMoveUses.PSYSHIELD_BASH == 3)
check("move uses: three uses evolve it", into(basher) == "WYRDEER")
-- shed
local okMon = pcall(require, "src.battle.gen2.Mon")
if okMon then
    local ninjask = mon("NINJASK", 20, { moves = { { id = "SCRATCH", pp = 35, maxPp = 35 } } })
    game.save.party = { ninjask }
    game.save.inventory = { POKE_BALL = 2 }
    w.emit("pokemon.evolved", { mon = ninjask, fromSpecies = "NINCADA", toSpecies = "NINJASK" })
    check("shed: Shedinja joins the party", #game.save.party == 2 and game.save.party[2].species == "SHEDINJA")
    check("shed: one Poke Ball is used", game.save.inventory.POKE_BALL == 1)
    check("shed: same level and moves", game.save.party[2] and game.save.party[2].level == 20
        and game.save.party[2].moves[1].id == "SCRATCH")
    game.save.party = { ninjask }
    game.save.inventory = {}
    w.emit("pokemon.evolved", { mon = ninjask, fromSpecies = "NINCADA", toSpecies = "NINJASK" })
    check("shed: no Poke Ball, no Shedinja", #game.save.party == 1)
    game.save.party = { ninjask, mon("A", 1), mon("B", 1), mon("C", 1), mon("D", 1), mon("E", 1) }
    game.save.inventory = { POKE_BALL = 1 }
    w.emit("pokemon.evolved", { mon = ninjask, fromSpecies = "NINCADA", toSpecies = "NINJASK" })
    check("shed: a full party, no Shedinja, ball kept", #game.save.party == 6 and game.save.inventory.POKE_BALL == 1)
else
    print("NOT RUN shed cases (src.battle.gen2.Mon did not load)")
end

-- form change (0.10.1): Deoxys swaps species inside its group, stats rebuilt, nothing else lost
if okMon then
    local Mon = require("src.battle.gen2.Mon")
    local dx = Mon.new(data, "DEOXYS", 50, { dvs = DVS, moves = { { id = "SCRATCH", pp = 35, maxPp = 35 } }, item = "LEFTOVERS", happiness = 99 })
    dx.experience = 125000; dx.hp = dx.hp - 10; dx.customField = "kept"
    local def = api.changeSpeciesForm(data, dx, "DEOXYS_DEFENSE")
    check("form change: Deoxys becomes Defense Forme", def and def.species == "DEOXYS_DEFENSE")
    check("form change: Defense stat rises, Attack falls", def and def.stats.defense > dx.stats.defense and def.stats.attack < dx.stats.attack)
    check("form change: level, exp, moves, item, friendship kept", def and def.level == 50 and def.experience == 125000
        and def.moves[1].id == "SCRATCH" and def.item == "LEFTOVERS" and def.happiness == 99 and def.customField == "kept")
    check("form change: damage taken is kept", def and (def.stats.hp - def.hp) == 10)
    check("form change: not into another group", api.changeSpeciesForm(data, dx, "VESPIQUEN") == nil)
    check("form change: not from outside a group", api.changeSpeciesForm(data, mon("COMBEE", 5), "DEOXYS") == nil)
end

print(failures == 0 and "ALL PASS" or (failures .. " FAILED"))
os.exit(failures == 0 and 0 or 1)
