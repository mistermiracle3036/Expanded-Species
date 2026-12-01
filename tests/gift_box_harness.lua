-- Gift-to-box harness (0.8.8, REQUESTS 1354 Gemini finding 2).
--
--   luajit tests/gift_box_harness.lua <engine root>
--
-- A gift with a full party goes to a PC box. On Gen 2 that must go through
-- the Gen 2 box module: 0.8.7 used Gen 1's src.pokemon.Boxes, which leaves a
-- Gen 2 save's sparse `boxes` table alone and crashed on the first unopened
-- box ("attempt to get length of field '?'"), and clamped currentBox 13/14
-- to 12. Starts from the engine's own Gen 2 Save.newGame (boxes = {}), uses
-- the REAL src.core.gen2.Boxes, src.pokemon.Party and GameVersion, and round-
-- trips the save through SaveSerializer + Save.normalize before checking.
-- Only Mon.new / stampOT / Unown are stubbed: building a mon needs game data.
-- Every case here FAILS on 0.8.7.
local engineRoot = assert(arg and arg[1], "engine root argument is required")
engineRoot = engineRoot:gsub("\\", "/"):gsub("/$", "")
package.path = engineRoot .. "/?.lua;" .. engineRoot .. "/?/init.lua;" .. package.path
love = love or {}
-- Save.newGame stamps GameVersion.get(), which is "red" until set
require("src.core.GameVersion").set("crystal")

local failures = 0
local function check(name, cond, detail)
    if cond then
        print("PASS " .. name)
    else
        failures = failures + 1
        print("FAIL " .. name .. (detail and ("  -- " .. tostring(detail)) or ""))
    end
end

-- the stubbed mon builder: everything else below is the engine's own code
local RealMon = require("src.battle.gen2.Mon")
local stubMon = setmetatable({
    new = function(_, species, level)
        return { species = species, level = level, hp = 3, maxHp = 30, status = "PSN",
                 moves = { { id = "TACKLE", pp = 1 } } }
    end,
    stampOT = function() end,
    hasCaughtData = function() return false end,
    restoreAllPp = function(mon) for _, m in ipairs(mon.moves or {}) do m.pp = 35 end end,
}, { __index = RealMon })
package.loaded["src.battle.gen2.Mon"] = stubMon
package.loaded["src.core.gen2.Boxes"] = nil
package.loaded["src.core.gen2.Unown"] = { registerCatch = function() end }

local Save = require("src.core.gen2.Save")
local Boxes2 = require("src.core.gen2.Boxes")
local SaveSerializer = require("src.core.SaveSerializer")

local SOURCE = assert(io.open("main.lua", "rb")):read("*a")

local function freshGame(setup)
    local save = Save.newGame({ version = "crystal" })
    save.modData = save.modData or {}
    save.party = {}
    for i = 1, 6 do save.party[i] = { species = "PIDGEY", level = 5, hp = 10, maxHp = 10 } end
    if setup then setup(save) end
    local game = { save = save, data = { pokemon = { PIDGEY = { id = "PIDGEY" },
        SHARED_RALTS = { id = "SHARED_RALTS", name = "RALTS" } }, moves = {} } }
    local m = { id = "expanded_species", exports = {}, events = { on = function() end },
                hooks = { wrap = function() end }, log = {}, game = game }
    for _, level in ipairs({ "info", "warn", "error" }) do m.log[level] = function() end end
    m.content = { pokemon = { register = function() return true end,
        override = function() return true end, get = function() return nil end } }
    m.find = function() return nil end
    local init = assert(loadstring(SOURCE, "@main.lua"))()
    init(m)
    return game, m.exports
end

local function roundTrip(save)
    local decoded = SaveSerializer.decode(SaveSerializer.encode(save))
    if Save.normalize then Save.normalize(decoded) end
    return decoded
end

local function gift(exports)
    local ok, result = pcall(exports.givePokemon, "SHARED_RALTS", 7)
    if not ok then return { ok = false, error = "CRASH: " .. tostring(result) } end
    return result
end

local function ralts(list)
    local n = 0
    for _, mon in ipairs(list or {}) do if mon.species == "SHARED_RALTS" then n = n + 1 end end
    return n
end

-- 1. a fresh Crystal save: no box opened yet, current box 1
do
    local game, exports = freshGame()
    check("new save really has a sparse box list", next(game.save.boxes) == nil)
    local r = gift(exports)
    check("full party + unopened boxes: gift is boxed", r.ok and r.destination == "box" and r.box == 1, r.error)
    local loaded = roundTrip(game.save)
    check("after save and reload the gift is in box 1", ralts(loaded.boxes and loaded.boxes[1]) == 1)
    check("party untouched", #loaded.party == 6 and ralts(loaded.party) == 0)
    local mon = r.mon or {}
    check("boxed like SendMonIntoBox: HP full, status cleared, PP restored",
        mon.hp == 30 and mon.status == nil and mon.moves and mon.moves[1].pp == 35)
end

-- 2. the player is on box 13: the gift goes there and currentBox stays 13
do
    local game, exports = freshGame(function(save) save.currentBox = 13 end)
    local r = gift(exports)
    check("current box 13: gift goes to box 13", r.ok and r.box == 13, r.error or r.box)
    local loaded = roundTrip(game.save)
    check("current box 13 survives the gift and a reload", loaded.currentBox == 13, loaded.currentBox)
    check("box 13 holds the gift after reload", ralts(loaded.boxes and loaded.boxes[13]) == 1)
end

-- 3. box 14 current and full: wraps to box 1, current box unchanged
do
    local game, exports = freshGame(function(save)
        save.currentBox = 14
        save.boxes[14] = {}
        for i = 1, Boxes2.MONS_PER_BOX do save.boxes[14][i] = { species = "PIDGEY", level = 2 } end
    end)
    local r = gift(exports)
    check("box 14 full: wraps to box 1", r.ok and r.box == 1, r.error or r.box)
    check("current box stays 14", game.save.currentBox == 14)
    check("box 14 not overfilled", #game.save.boxes[14] == Boxes2.MONS_PER_BOX)
end

-- 4. every box full: refused, nothing written
do
    local game, exports = freshGame(function(save)
        for b = 1, Boxes2.NUM_BOXES do
            save.boxes[b] = {}
            for i = 1, Boxes2.MONS_PER_BOX do save.boxes[b][i] = { species = "PIDGEY", level = 2 } end
        end
    end)
    local r = gift(exports)
    check("all 14 boxes full: refused, not crashed",
        r.ok == false and r.error == "party and all boxes are full", r.error)
    local n = 0
    for b = 1, Boxes2.NUM_BOXES do n = n + ralts(game.save.boxes[b]) end
    check("all full: no gift written anywhere", n == 0 and ralts(game.save.party) == 0)
end

-- 5. a free party slot still takes the gift first
do
    local game, exports = freshGame(function(save) table.remove(save.party) end)
    local r = gift(exports)
    check("party slot free: gift joins the party", r.ok and r.destination == "party", r.error)
end

print(failures == 0 and "ALL PASS" or (failures .. " FAILED"))
os.exit(failures == 0 and 0 or 1)
