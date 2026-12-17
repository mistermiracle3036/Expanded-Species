-- Embeddable credits screen. Copy this file unchanged into each mod.
-- Increment on every library change, including drawing/layout changes.
-- v3 (2026-10-12): sections (PEOPLE / POKEMON / OTHER, LEFT/RIGHT) list one
-- name per row; A opens that artist's page (made, commissioned, in). Entry
-- fields `sections` and `commissions` are additive: v2 copies ignore them.
-- v4 (2026-11-10, REQUESTS 680; developer's pick "B and can it include Battle
-- portrait and maybe all of the mods they are used in if you click on the
-- sprite"): one ARTIST a page, their name large and each character on its own
-- row with its walking sprite; LEFT/RIGHT turns artists, UP/DOWN moves, A opens
-- the CHARACTER page (battle portrait, who made the walker and who made the
-- portrait -- CRYSTAL where the game's own art is used -- and USED IN, the mods
-- that ship it), B goes back. Entry fields `used` and `characters` are additive
-- (exchange/credits_table.py writes them): v3 copies ignore them, and an entry
-- without them still lists its works by name. No button hints on screen.
-- Art is never shipped here: it is read from the mods that ship it, found by
-- the paths the generator recorded (mods/<id>/<path>) or by file name among the
-- sprites those mods registered. Art that is not installed shows the name alone.
-- v5 (2026-11-17, REQUESTS 979): Pokemon fronts take their species' colours
-- (monColors); art credits too long for the top area go under the double rule.
-- v6 (2026-11-17, developer: "also menu description clipping"): the START
-- menu's description box is 10 columns (start_menu.asm ClearBox, StartMenu.lua)
-- and "Artists and" is 11, so it ran into the menu frame. Two lines of at most
-- 9, like Crystal's own ("Trainer's", "Return to"); the newest copy sets it.
-- v7 (2026-11-17, developer: "fix needs to work for all mods any version of
-- what is enabled and not"): colours no longer depend on any mod's credits
-- data. Coloured-or-grey is read from the pixels; a Pokemon picture takes the
-- species' battle colours from the game's own tables; a walker takes its
-- registered palette; with nothing known, greys -- never another palette.
-- v8 (2026-11-21, REQUESTS 432/1056; developer "Yes, Pokedex version", then
-- "Yes, build it" on UI Theme's mock): under UI THEME's DEX+WATCH both pages
-- draw through ui_theme's look.credits; VANILLA and no ui_theme draw the
-- approved white pages unchanged.
-- v9 (2026-12-02, developer: "fix credits book"; REQUESTS 1424, 1440, 1224,
-- 1222, 1431): USED IN is each work's own, so two mods' same-worded props are
-- two rows and neither borrows the other's mods; a character page opened and
-- answered before its first draw no longer does nil arithmetic; CREDITS opens
-- on Gen 1, where the overworld stays under the START menu; art is found in
-- the folder its mod is installed in when that is not mods/<id>.
-- v10 (2026-12-02, developer via the Desk: "One row, a list per mod"): a
-- counted work ("Props and UI (76)") is ONE row per artist, "Props and UI",
-- whose page lists each mod with its count; wide USED IN names go one a row.
-- v11 (2026-12-05, developer: "some anima nel sprites not right size because
-- they are bigger than standard"; pick "B: full size"): a walker's frame is
-- the table's walkFrame (the sheet's own first frame) when it has one, not a
-- fixed 16x16 corner. A character page draws the whole frame at its own size,
-- with the credit lines under the rule when it is bigger than 16x16; a list
-- row shrinks it to fit 16.
local LIB_VERSION = 11
local DESC = { "Who made", "the art" }
local ROW_ID = "credits:book"
local CRYSTAL = "CRYSTAL"
local Credits = {}

function Credits.attach(mod, initialEntries)
  local Font = mod.ui.Font
  local registered, registrationOrder = {}, {}
  local contributions = setmetatable({}, { __mode = "k" })
  local syncRow

  local function optionalString(value)
    return type(value) == "string" and value ~= "" and value or nil
  end
  local function union(target, values)
    local seen = {}
    for _, value in ipairs(target) do seen[value] = true end
    if type(values) == "table" then
      for _, value in ipairs(values) do
        if optionalString(value) and not seen[value] then
          target[#target + 1], seen[value] = value, true
        end
      end
    end
  end
  -- A character record (credits_table.py): name, credit (the exact credit
  -- text, e.g. "Lass (RBY) (as Suzie)"), walk / front file names, pal,
  -- walkBy / battleBy ("CRYSTAL" = the game's own art), battleClass, used
  -- (short mod names) and files = { [modId] = { walk = path, front = path } }.
  local function copyCharacter(c)
    if type(c) ~= "table" or not optionalString(c.credit) then return nil end
    local copy = { credit = c.credit, name = optionalString(c.name) or c.credit,
      walk = optionalString(c.walk), front = optionalString(c.front),
      walkBy = optionalString(c.walkBy), battleBy = optionalString(c.battleBy),
      battleClass = optionalString(c.battleClass),
      pal = type(c.pal) == "number" and c.pal or nil, used = {}, files = {} }
    -- v11: the walker's own first frame {x, y, w, h} on an oversized sheet
    local f = c.walkFrame
    if type(f) == "table" and type(f[1]) == "number" and type(f[2]) == "number"
        and type(f[3]) == "number" and type(f[4]) == "number" and f[3] > 0 and f[4] > 0 then
      copy.walkFrame = { f[1], f[2], f[3], f[4] }
    end
    union(copy.used, c.used)
    -- a four-grey Pokemon front's own colours (white, light, dark, black from
    -- its species definition; credits_table.py, REQUESTS 979)
    if type(c.monColors) == "table" and #c.monColors == 4 then
      local colors = {}
      for i, rgb in ipairs(c.monColors) do
        if type(rgb) ~= "table" or type(rgb[1]) ~= "number" or type(rgb[2]) ~= "number"
          or type(rgb[3]) ~= "number" then colors = nil; break end
        colors[i] = { rgb[1], rgb[2], rgb[3] }
      end
      copy.monColors = colors
    end
    if type(c.files) == "table" then
      for id, f in pairs(c.files) do
        if optionalString(id) and type(f) == "table" then
          copy.files[id] = { walk = optionalString(f.walk), front = optionalString(f.front),
            walkColour = f.walkColour == true, frontColour = f.frontColour == true }
        end
      end
    end
    return copy
  end
  local function mergeCharacters(target, values)
    if type(values) ~= "table" then return end
    for _, c in ipairs(values) do
      local copy = copyCharacter(c)
      if copy then
        local existing = target[copy.credit]
        if existing then
          union(existing.used, copy.used)
          for id, f in pairs(copy.files) do existing.files[id] = existing.files[id] or f end
          for _, k in ipairs({ "walk", "front", "walkBy", "battleBy", "battleClass", "pal", "monColors", "walkFrame" }) do
            if existing[k] == nil then existing[k] = copy[k] end
          end
        else
          target[copy.credit] = copy
        end
      end
    end
  end
  local function characterList(map)
    local list = {}
    for _, c in pairs(map) do list[#list + 1] = c end
    table.sort(list, function(a, b) return a.credit < b.credit end)
    return list
  end
  local function copyEntry(entry)
    if type(entry) ~= "table" or not optionalString(entry.artist)
      or not entry.artist:find("%S") then return nil end
    local result = { artist = entry.artist, works = {}, mods = {}, commissions = {},
      sections = {}, used = {}, source = optionalString(entry.source),
      note = optionalString(entry.note) }
    union(result.works, entry.works)
    union(result.mods, entry.mods)
    union(result.commissions, entry.commissions)
    union(result.sections, entry.sections)
    union(result.used, entry.used)
    local map = {}
    mergeCharacters(map, entry.characters)
    result.characters = characterList(map)
    return result
  end

  local function copyEntries(entries)
    local copies = {}
    if type(entries) == "table" then
      for _, entry in ipairs(entries) do
        local copy = copyEntry(entry)
        if copy then copies[#copies + 1] = copy end
      end
    end
    return copies
  end
  local baked = copyEntries(initialEntries)

  -- Owns this API and transient registrations, no save fields. Copy callers'
  -- tables so later mutation cannot change the next book unexpectedly.
  local function registerCredits(modId, entries)
    if not optionalString(modId) or type(entries) ~= "table" then return false end
    local copies = {}
    for _, entry in ipairs(entries) do
      local copy = copyEntry(entry)
      if copy then copies[#copies + 1] = copy end
    end
    if not registered[modId] then registrationOrder[#registrationOrder + 1] = modId end
    registered[modId] = copies
    -- Refresh a menu already assembled but not yet selected. Open screens
    -- retain their own snapshot, matching the runtime API in 0.1.0.
    for row in pairs(contributions) do syncRow(row) end
    return true
  end
  -- v9 (REQUESTS 1424/1440): USED IN belongs to the WORK, not the artist.
  -- Each embedded copy adds its own slice. A work with no character record
  -- ("Props and UI (1)") keeps the mods of the slice it came in, and the same
  -- words from a slice used by other mods are a different asset, so they stay
  -- a row of their own. Characters still merge by credit (one character is
  -- one piece of art); their USED IN comes from the character record.
  local function usedOf(entry)
    local used = {}
    if #entry.used > 0 then union(used, entry.used)
    else
      for _, m in ipairs(entry.mods) do used[#used + 1] = m:upper() end
    end
    table.sort(used)
    return used
  end
  local function mergeWorks(target, works, used, characters)
    local sig = table.concat(used, "\n")
    for _, work in ipairs(works) do
      local found
      for i, w in ipairs(target.works) do
        if w == work and (characters[work] or target.workSig[i] == sig) then found = i; break end
      end
      if found then
        union(target.workUsed[found], used)
      else
        local i = #target.works + 1
        target.works[i], target.workSig[i], target.workUsed[i] = work, sig, {}
        union(target.workUsed[i], used)
      end
    end
  end
  local function mergedEntries(rawEntries)
    local entries, byArtist, chars = {}, {}, {}
    for _, entry in ipairs(copyEntries(rawEntries)) do
      local existing = byArtist[entry.artist]
      local works, used = entry.works, usedOf(entry)
      if existing then
        union(existing.mods, entry.mods)
        union(existing.commissions, entry.commissions)
        union(existing.sections, entry.sections)
        union(existing.used, entry.used)
        existing.source = existing.source or entry.source
        existing.note = existing.note or entry.note
      else
        existing = entry
        entries[#entries + 1], byArtist[entry.artist] = entry, entry
        chars[entry] = {}
        entry.works, entry.workSig, entry.workUsed = {}, {}, {}
      end
      mergeCharacters(chars[existing], entry.characters)
      mergeWorks(existing, works, used, chars[existing])
    end
    for _, entry in ipairs(entries) do
      entry.charactersBy = chars[entry]
    end
    table.sort(entries, function(a, b)
      local al, bl = a.artist:lower(), b.artist:lower()
      if al == bl then return a.artist < b.artist end
      return al < bl
    end)
    return entries
  end
  local function display(text)
    text = text:gsub("%%", " percent "):gsub("%+", " plus "):gsub("%s+", " ")
    local out = {}
    for _, span in ipairs(Font.split(text)) do
      out[#out + 1] = span.code and text:sub(span.from, span.to) or "?"
    end
    return table.concat(out)
  end
  local function prefixFitting(text, width)
    local spans = Font.split(text)
    local count = Font.spansFitting(spans, width)
    return count > 0 and spans[count].to or 0
  end
  local function fit(text, width)
    text = display(text)
    return text:sub(1, prefixFitting(text, width or 144))
  end
  local function wrap(text, width)
    local lines = {}
    text = display(text):match("^%s*(.-)%s*$")
    while #text > 0 do
      local cut = prefixFitting(text, width)
      -- A custom glyph wider than the whole panel cannot supply a line.
      if cut == 0 then break end
      if cut < #text then
        local space = text:sub(1, cut + 1):match("^.*() ")
        if space and space > 1 then cut = space - 1 end
      end
      lines[#lines + 1] = text:sub(1, cut)
      text = text:sub(cut + 1):gsub("^%s+", "")
    end
    return lines
  end

  -- ---- art: read from the mods that ship it, never from this mod ----------
  -- Mods are siblings of this one (mod.path is "mods/<id>"). Every image goes
  -- through the engine's own loader, src.render.Assets.image -- the one
  -- SpriteRenderer uses for every mod-registered walker and BattleState for
  -- every mod trainer front, by these same mods/<id>/<path> paths, on the
  -- phone. NEVER hand a path to love.graphics.newImage / love.image.newImageData
  -- here: on the phone love.filesystem cannot see mod files (REQUESTS 129;
  -- tests/no_love_path_loads.lua). v7: whether a file is coloured is read from
  -- its pixels through Assets.imageData (SpriteRenderer's own OBJ-palette bake
  -- reads mod sprites the same way on the phone), so a mod's data from any
  -- version, with or without the generator's flags, draws the same.
  local function engine(name)
    local ok, module = pcall(require, name)
    return ok and module or nil
  end
  local base = (type(mod.path) == "string" and mod.path:match("^(.*/)[^/]*$")) or "mods/"
  local images, reported = {}, {}
  local openFolders = {} -- mod id -> installed folder, set by open (v9)
  local function report(message)
    if reported[message] then return end
    reported[message] = true
    local Runtime = engine("src.mods.Runtime")
    if Runtime and Runtime.reportError then pcall(Runtime.reportError, mod.id, "CREDITS ART\n" .. message) end
  end
  local function image(path)
    if images[path] == nil then
      local Assets = engine("src.render.Assets")
      local ok, img = false, nil
      if Assets and Assets.image then ok, img = pcall(Assets.image, path) end
      images[path] = ok and img or false
      if not (ok and img) then report(tostring(path) .. "\n" .. tostring(img)) end
    end
    return images[path] or nil
  end
  -- Coloured art is drawn as it is; four-grey art goes through a palette.
  -- Decided from the file's own pixels (cached), else the generator's flag.
  local colourArt = {}
  local function isColour(path, flag)
    if colourArt[path] == nil then
      local Assets = engine("src.render.Assets")
      local ok, found = false, nil
      if Assets and Assets.imageData then
        ok, found = pcall(function()
          local d = Assets.imageData(path)
          local w, h = d:getWidth(), d:getHeight()
          for y = 0, h - 1 do
            for x = 0, w - 1 do
              local r, g, b, a = d:getPixel(x, y)
              if a > 0 and (math.abs(r - g) > 0.03 or math.abs(g - b) > 0.03) then return true end
            end
          end
          return false
        end)
      end
      if ok then colourArt[path] = found else colourArt[path] = flag == true end
    end
    return colourArt[path]
  end
  local function installed(id)
    if type(mod.find) ~= "function" then return true end
    local ok, found = pcall(mod.find, id)
    return ok and found ~= nil
  end
  local function shipped(c, role)
    local ids = {}
    for id in pairs(c.files) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do
      local f = c.files[id]
      local rel = f[role]
      if rel and installed(id) then
        local folder = optionalString(openFolders[id])
        local path = (folder and folder:gsub("/+$", "") .. "/" or base .. id .. "/") .. rel
        if image(path) then return path, isColour(path, f[role .. "Colour"]) end
      end
    end
  end
  local function paletted(colors, colour, body)
    local Gbc = engine("src.render.GbcPalette")
    if colors and Gbc and not (colour and Gbc.mode == "gbc") and Gbc.available() then
      Gbc.with(colors, body)
    else
      body()
    end
  end

  local function open(game, rawEntries, folders)
    openFolders = type(folders) == "table" and folders or {}
    local entries = mergedEntries(rawEntries)
    local data = game.data or {}
    local Palettes = engine("src.world.gen2.Palettes")
    local SpriteRenderer = engine("src.render.SpriteRenderer")
    -- file name -> a registered sprite drawing that file, so art a mod moved
    -- since the table was generated is still found
    local registeredByFile, registeredPalette
    local registeredByPath = {}
    local function registeredSprite(file)
      if not registeredByFile then
        registeredByFile = {}
        for _, def in pairs(data.gen2Sprites or {}) do
          local ok, path = pcall(SpriteRenderer and SpriteRenderer.imagePath or error, def)
          if ok and type(path) == "string" then
            local name = path:match("([^/]+)$")
            if name and path:sub(1, #base) == base and not registeredByFile[name] then
              registeredByFile[name] = { path = path, colour = def.trueColor == true, def = def }
            end
            if path:sub(1, #base) == base then registeredByPath[path] = def end
          end
        end
      end
      local found = registeredByFile[file]
      if found then return found.path, isColour(found.path, found.colour) end
    end
    -- The palette the game itself gives a sprite: the registered sprite's own
    -- palette, read from its def the way the overworld reads it.
    function registeredPalette(path)
      if not registeredByFile then registeredSprite("") end
      local def = registeredByPath[path]
      if not (def and Palettes and data.gen2Palettes) then return nil end
      if def.paletteId == nil and def.palette == nil then return nil end
      local ok, colors = pcall(Palettes.spritePalette, data.gen2Palettes, "DAY", def)
      return ok and colors or nil
    end
    -- The colours the game gives a Pokemon's battle picture: the species whose
    -- spriteFront is this file (or whose name is this one), through
    -- Palettes.monColors, as the battle draws it. Independent of what any
    -- mod's credits data carries, so data from any version draws right.
    local speciesByFile, speciesByName
    local function speciesColors(path, name)
      if not speciesByFile then
        speciesByFile, speciesByName = {}, {}
        for id, mon in pairs(data.pokemon or {}) do
          if type(mon) == "table" then
            if type(mon.spriteFront) == "string" then
              speciesByFile[mon.spriteFront] = speciesByFile[mon.spriteFront] or id
              local file = mon.spriteFront:match("([^/]+)$")
              if file then speciesByFile[file] = speciesByFile[file] or id end
            end
            if type(mon.name) == "string" then
              speciesByName[mon.name:upper()] = speciesByName[mon.name:upper()] or id
            end
          end
        end
      end
      local id = (path and (speciesByFile[path] or speciesByFile[path:match("([^/]+)$") or ""]))
        or (name and speciesByName[name:upper()])
      if not (id and Palettes and Palettes.monColors and data.gen2Palettes) then return nil end
      local ok, colors = pcall(Palettes.monColors, data.gen2Palettes, id)
      return ok and colors or nil
    end
    -- OBJ colour 0 is transparent on the hardware; on this white page it is
    -- white (the palette's own entry 0 drew a tinted square behind the sprite)
    local function whiteZero(colors)
      if type(colors) ~= "table" or not colors[1] then return nil end
      local copy = { { 255, 255, 255 } }
      for i = 2, #colors do copy[i] = colors[i] end
      return copy
    end
    local function objColors(pal)
      if pal == nil or not (Palettes and data.gen2Palettes) then return nil end
      local ok, colors = pcall(Palettes.spritePalette, data.gen2Palettes, "DAY", { paletteId = pal })
      return ok and whiteZero(colors) or nil
    end
    local function walkerPath(c)
      if not c.walk then return nil end
      local path, colour = shipped(c, "walk")
      if path then return path, colour end
      return registeredSprite(c.walk)
    end
    -- A picture resolved once: {image, quad, colors, trueColor}, the shape
    -- UI Theme's look.credits takes (REQUESTS 1056), drawn the same here.
    local walkerArts, portraitArts = {}, {}
    local function walkerArt(c)
      if walkerArts[c] == nil then
        local path, colour = walkerPath(c)
        local img = path and image(path)
        if img then
          -- v11: the table's walkFrame {x, y, w, h} is the sheet's own first
          -- frame (anima-nel frames are not a grid: Gyarados 16x48, Crobat
          -- 32x16); without one, the standard 16x16 at the top left
          local w, h = img:getDimensions()
          local f = type(c.walkFrame) == "table" and c.walkFrame or {}
          local fx, fy = tonumber(f[1]) or 0, tonumber(f[2]) or 0
          local fw = math.max(1, math.min(tonumber(f[3]) or 16, w - fx))
          local fh = math.max(1, math.min(tonumber(f[4]) or 16, h - fy))
          -- the registered palette (registry), else the palette the mod registered
          -- the sprite with; with neither, the greys as drawn -- never a guess
          walkerArts[c] = { image = img, quad = love.graphics.newQuad(fx, fy, fw, fh, w, h), w = fw, h = fh,
            colors = not colour and (objColors(c.pal) or whiteZero(registeredPalette(path))) or nil,
            trueColor = colour == true }
        else
          walkerArts[c] = false
        end
      end
      return walkerArts[c] or nil
    end
    local function drawArt(a, x, y, s)
      s = s or 1
      love.graphics.setColor(1, 1, 1, 1)
      paletted(a.colors, a.trueColor, function()
        if a.quad then love.graphics.draw(a.image, a.quad, x, y, 0, s, s)
        else love.graphics.draw(a.image, x, y, 0, s, s) end
      end)
      love.graphics.setColor(0, 0, 0, 1)
    end
    -- -> drawn, drawn width, drawn height. `box` fits the frame into box x box
    -- (a list row); otherwise it is drawn at its own size (anima-nel's largest
    -- frame is 64 tall, so nothing is scaled on a page).
    local function drawWalker(c, x, y, box)
      local a = walkerArt(c)
      if not a then return false end
      local size = math.max(a.w or 16, a.h or 16)
      local limit = box or 64
      local s = size > limit and limit / size or 1
      drawArt(a, x, y, s)
      return true, math.floor((a.w or 16) * s + 0.5), math.floor((a.h or 16) * s + 0.5)
    end
    local function portraitArt(c)
      if portraitArts[c] ~= nil then return portraitArts[c] or nil end
      local path, colors, colour
      if c.battleBy == CRYSTAL and c.battleClass then
        -- the battle intro's own lookup (BattleState.trainerArt) and colours
        local hud = data.gen2MenuGfx and data.gen2MenuGfx.battleHud
        path = hud and hud.trainerPics and hud.trainerPics[c.battleClass]
        if Palettes and Palettes.trainerColors then
          colors = Palettes.trainerColors(data.gen2Palettes, c.battleClass)
        end
        colour = false
      elseif c.front then
        path, colour = shipped(c, "front")
        -- A four-grey Pokemon front takes the colours the game's battle gives
        -- that species (found at run time, so any mod's data of any version
        -- draws right), else the data's monColors. A four-grey trainer portrait
        -- has no class palette of its own, so it takes its character's
        -- registered overworld colours (TODO/CONFIRM). With none of those it
        -- is drawn in its greys: never a palette that belongs to something else.
        if not colour then
          colors = speciesColors(path, c.name) or c.monColors or objColors(c.pal)
        end
      end
      local img = path and image(path)
      portraitArts[c] = img and { image = img, colors = colors, trueColor = colour == true } or false
      return portraitArts[c] or nil
    end
    local function drawPortrait(c, x, y)
      local a = portraitArt(c)
      if not a then return false end
      drawArt(a, x, y)
      return true
    end

    -- One artist's rows: each work (a character when the generator recorded
    -- one), then what was commissioned from them, then any required credit
    -- line, verbatim. Only works and commissions can be opened.
    local function rowsFor(entry)
      local rows = {}
      local by = entry.charactersBy or {}
      -- used: that work's own USED IN (v9), nil for a commission
      local function add(work, used)
        local c = by[work]
        rows[#rows + 1] = { text = c and c.name or work, work = work, character = c, used = used }
      end
      -- Several embedded copies each add their slice, so sort what is shown
      -- by the name on the row (then by its mods, for two same-named works).
      local function sorted(list)
        local copy = {}
        for i, w in ipairs(list) do copy[i] = type(w) == "table" and w or { work = w } end
        table.sort(copy, function(a, b)
          local an = (by[a.work] and by[a.work].name or a.work):lower()
          local bn = (by[b.work] and by[b.work].name or b.work):lower()
          if an ~= bn then return an < bn end
          if a.work ~= b.work then return a.work < b.work end
          return table.concat(a.used or {}, ",") < table.concat(b.used or {}, ",")
        end)
        return copy
      end
      -- "via <pack>: a, b, c" (art that came through a pack) is a heading and
      -- one row per item, so no credited word is cut off at the row's edge
      local plain, packs = {}, {}
      local workUsed = entry.workUsed or {}
      -- v10 (developer 2026-12-02, Desk: "One row, a list per mod"): a
      -- counted work with no character record ("Props and UI (76)") is one
      -- row per artist under its name without the count ("Props and UI"),
      -- and its page lists each mod with its own count: "THE TABLE (76)".
      local counted = {}
      for i, work in ipairs(entry.works) do
        local pack, items = work:match("^(via [^:]+):%s*(.+)$")
        local name, n = work:match("^(.-)%s+%((%d+)%)$")
        if pack then packs[#packs + 1] = { pack = pack, items = items, used = workUsed[i] }
        elseif name and name ~= "" and not by[work] and not by[name]
          and workUsed[i] and #workUsed[i] > 0 then
          local group = counted[name]
          if not group then
            group = { work = name, used = {} }
            counted[name] = group
            plain[#plain + 1] = group
          end
          -- a slice from ONE mod has a count that belongs to that mod; a count
          -- shared by several (Credits Book's own table) folds into the same
          -- row as the bare names (v11, REQUESTS 2321: v10 kept it as a second row)
          if #workUsed[i] == 1 then union(group.used, { workUsed[i][1] .. " (" .. n .. ")" })
          else
            group.shared = group.shared or {}
            group.shared[#group.shared + 1] = { mods = workUsed[i], n = n }
          end
        else plain[#plain + 1] = { work = work, used = workUsed[i] } end
      end
      -- a shared count: kept whole ("COLOSSEUM, CONTESTS (158)") when none of
      -- its mods has its own count; otherwise only the mods without one are
      -- named, so no mod is listed twice
      for _, group in pairs(counted) do
        local own = {}
        for _, u in ipairs(group.used) do
          local m = u:match("^(.-) %(%d+%)$")
          if m then own[m] = true end
        end
        for _, sh in ipairs(group.shared or {}) do
          local any = false
          for _, m in ipairs(sh.mods) do any = any or own[m] end
          if not any then
            union(group.used, { table.concat(sh.mods, ", ") .. " (" .. sh.n .. ")" })
          else
            for _, m in ipairs(sh.mods) do
              if not own[m] then union(group.used, { m }) end
            end
          end
        end
        group.shared = nil
      end
      for _, w in ipairs(sorted(plain)) do add(w.work, w.used) end
      for _, p in ipairs(packs) do
        for _, line in ipairs(wrap(p.pack .. ":", 144)) do rows[#rows + 1] = { text = line, heading = true } end
        for item in p.items:gmatch("[^,]+") do add((item:gsub("^%s+", ""):gsub("%s+$", "")), p.used) end
      end
      if #entry.commissions > 0 then
        rows[#rows + 1] = { text = "COMMISSIONED/", heading = true }
        for _, w in ipairs(sorted(entry.commissions)) do add(w.work) end
      end
      for _, row in ipairs(rows) do
        if row.character and row.character.walk then rows.walkers = true end
      end
      if entry.note then
        for _, line in ipairs(wrap(entry.note, 144)) do rows[#rows + 1] = { text = line, heading = true } end
      end
      return rows
    end
    local pages = {}
    for i, entry in ipairs(entries) do
      pages[i] = { entry = entry, rows = rowsFor(entry), cursor = 1, top = 1 }
      local first = 1
      while pages[i].rows[first] and pages[i].rows[first].heading do first = first + 1 end
      pages[i].cursor = pages[i].rows[first] and first or 1
    end
    local VISIBLE, ROW_TOP, ROW_STEP = 6, 40, 16
    local NAME_X = 32 -- the name column on a page with walkers (16x16 at x 8)
    local USED_VISIBLE = 8
    local state = { isOpaque = true, artist = 1, detail = nil, usedTop = 0 }

    local function selectable(row) return row and not row.heading end
    local function move(page, delta)
      local i = page.cursor + delta
      while page.rows[i] and not selectable(page.rows[i]) do i = i + delta end
      if not selectable(page.rows[i]) then return end
      page.cursor = i
      if page.cursor < page.top then page.top = page.cursor end
      if page.cursor >= page.top + VISIBLE then page.top = page.cursor - VISIBLE + 1 end
      -- keep a heading above the first row in view when scrolling back up
      while page.top > 1 and page.rows[page.top - 1].heading and page.cursor - (page.top - 1) < VISIBLE do
        page.top = page.top - 1
      end
    end
    local function detailFor(page)
      local row = page.rows[page.cursor]
      if not selectable(row) then return nil end
      local c = row.character
      local used = {}
      if c and #c.used > 0 then union(used, c.used)
      elseif row.used and #row.used > 0 then union(used, row.used)
      elseif #page.entry.used > 0 then union(used, page.entry.used)
      else
        for _, m in ipairs(page.entry.mods) do used[#used + 1] = m:upper() end
      end
      -- copies merge in hook order, so sort what is shown
      table.sort(used)
      -- usedRows is set by drawDetail; until the first draw, one row (an
      -- input handled before it must not do nil arithmetic, REQUESTS 1224)
      local perRow = 2
      for _, m in ipairs(used) do if Font.width(display(m)) > 72 then perRow = 1 end end
      return { row = row, character = c, artist = page.entry.artist, used = used, usedRows = 1, perRow = perRow }
    end

    function state:update(_dt)
      local input = game.input
      if self.detail and self.dexShown then
        -- the Pokedex page shows USED IN names whole and says how many fit,
        -- so it pages by that count (REQUESTS 1056)
        local d = self.detail
        d.usedFirst, d.usedBack = d.usedFirst or 1, d.usedBack or {}
        if input:wasPressed("b") then self.detail, self.usedTop = nil, 0
        elseif input:wasPressed("down") and d.usedFirst + self.dexShown <= #d.used then
          d.usedBack[#d.usedBack + 1] = d.usedFirst
          d.usedFirst = d.usedFirst + self.dexShown
        elseif input:wasPressed("up") and #d.usedBack > 0 then
          d.usedFirst = table.remove(d.usedBack)
        end
        return
      end
      if self.detail then
        local rows = math.ceil(#self.detail.used / (self.detail.perRow or 2))
        if input:wasPressed("b") then self.detail, self.usedTop = nil, 0
        elseif input:wasPressed("up") then self.usedTop = math.max(0, self.usedTop - 1)
        elseif input:wasPressed("down") then
          self.usedTop = math.min(math.max(0, rows - self.detail.usedRows), self.usedTop + 1)
        end
        return
      end
      local page = pages[self.artist]
      if input:wasPressed("b") then game.stack:pop()
      elseif not page then return
      elseif input:wasPressed("left") and #pages > 1 then self.artist = (self.artist - 2) % #pages + 1
      elseif input:wasPressed("right") and #pages > 1 then self.artist = self.artist % #pages + 1
      elseif input:wasPressed("up") then move(page, -1)
      elseif input:wasPressed("down") then move(page, 1)
      elseif input:wasPressed("a") then
        self.detail, self.usedTop = detailFor(page), 0
      end
    end

    local function rule(y)
      love.graphics.setColor(0, 0, 0, 1)
      love.graphics.rectangle("fill", 0, y, 160, 1)
    end
    local function rightText(text, y)
      Font.draw(text, 160 - 8 - Font.width(text), y)
    end
    local function big(text, x, y)
      love.graphics.push()
      love.graphics.translate(x, y)
      love.graphics.scale(2, 2)
      Font.draw(text, 0, 0)
      love.graphics.pop()
    end
    local function drawArtist()
      local page = pages[state.artist]
      Font.draw("ARTIST", 8, 4)
      if not page then return end
      rightText(tostring(state.artist) .. "/" .. #pages, 4)
      -- The name as written (attribution stays exact); 2x when it fits,
      -- else the ordinary size on the same line.
      local name = display(page.entry.artist)
      if Font.width(name) * 2 <= 144 then big(name, 8, 14)
      else
        local lines = wrap(name, 144)
        for i = 1, math.min(2, #lines) do Font.draw(lines[i], 8, 14 + (i - 1) * 8 + (#lines == 1 and 4 or 0)) end
      end
      rule(34)
      for i = 1, VISIBLE do
        local index = page.top + i - 1
        local row = page.rows[index]
        if row then
          local y = ROW_TOP + (i - 1) * ROW_STEP
          if row.heading then
            Font.draw(fit(row.text, 144), 8, y)
          else
            if index == page.cursor then Font.drawCode(mod.ui.Theme.cursor, 0, y) end
            local textX = page.rows.walkers and NAME_X or 8
            if row.character and row.character.walk then drawWalker(row.character, 8, y - 4, 16) end
            Font.draw(fit(row.text, math.min(144, 160 - textX)), textX, y)
          end
        end
      end
      if page.top + VISIBLE <= #page.rows then
        Font.drawCode(mod.ui.Theme.moreArrow or 0xEE, 152, ROW_TOP + (VISIBLE - 1) * ROW_STEP + 8)
      end
    end
    local function drawDetail()
      local d = state.detail
      local c = d.character
      local name = (c and c.name or d.row.work):upper()
      local hasPortrait = c and drawPortrait(c, 4, 4)
      local x = hasPortrait and 64 or 8
      local width = 160 - 8 - x
      -- a work with no character record is shown in full (up to five lines)
      local nameLines = wrap(c and name or d.row.work, width)
      local y = 8
      for i = 1, math.min(c and 2 or 5, #nameLines) do Font.draw(nameLines[i], x, y); y = y + 8 end
      y = y + 8
      local lineX = x
      local ruleY, walkSize = 64, 0
      if c and c.walk then
        local drawn, fw, fh = drawWalker(c, x, y)
        if drawn then
          walkSize = math.max(fw, fh)
          -- v11: a frame bigger than 16x16 puts the credit lines under it
          if walkSize > 16 then ruleY = math.max(64, y + fh + 2) else lineX = x + 20 end
        end
      end
      local lineW = 160 - 8 - lineX
      local credits = {}
      if c and (c.walkBy or c.battleBy) then
        if c.walkBy then credits[#credits + 1] = { "WALK/", c.walkBy } end
        if c.battleBy then credits[#credits + 1] = { "BATTLE/", c.battleBy } end
      else
        credits[1] = { "ART/", d.artist }
      end
      -- Beside the portrait when every line fits above the rule (rows y..56);
      -- otherwise ("Fo0xerz, devamped by Rangi42") all of them go under the
      -- double rule at full width, so no credited word is cut.
      local need = 0
      for i, cr in ipairs(credits) do need = need + 1 + #wrap(cr[2], lineW) + (i > 1 and 1 or 0) end
      local below = walkSize > 16 or y + need * 8 > 64
      if not below then
        for _, cr in ipairs(credits) do
          Font.draw(cr[1], lineX, y); y = y + 8
          for _, line in ipairs(wrap(cr[2], lineW)) do Font.draw(line, lineX, y); y = y + 8 end
          y = y + 8
        end
      end
      rule(ruleY); rule(ruleY + 2)
      y = ruleY + 8
      if below then
        for _, cr in ipairs(credits) do
          for _, line in ipairs(wrap(cr[1] .. " " .. cr[2], 144)) do Font.draw(line, 8, y); y = y + 8 end
        end
        y = y + 8
      end
      -- The exact credit text when it is not the name: a stand-in sheet is
      -- credited as the sheet the artist drew ("Lass (RBY) (as Suzie)").
      if c and d.row.work:upper() ~= name then
        for _, line in ipairs(wrap(d.row.work, 144)) do Font.draw(line, 8, y); y = y + 8 end
        y = y + 8
      end
      Font.draw("USED IN/", 8, y)
      -- mods two a row, two rows apart; one row apart when space is short
      local step = (y + 16 + 8 <= 144) and 16 or 8
      y = math.min(y + step, 136)
      local rows = math.max(1, math.floor((136 - y) / 16) + 1)
      if step == 8 then rows = 1 end
      d.usedRows = math.min(rows, USED_VISIBLE / 2)
      -- v10: an entry wider than half the page ("THE TABLE (76)") puts one a row
      local per = d.perRow or 2
      for r = 1, d.usedRows do
        for col = 1, per do
          local m = d.used[(state.usedTop + r - 1) * per + col]
          if m then Font.draw(fit(m, per == 1 and 144 or 72), col == 1 and 8 or 88, y + (r - 1) * 16) end
        end
      end
      if (state.usedTop + d.usedRows) * per < #d.used then
        Font.drawCode(mod.ui.Theme.moreArrow or 0xEE, 152, y + (d.usedRows - 1) * 16)
      end
    end
    -- UI Theme's Pokedex look (REQUESTS 432/1056; developer 2026-11-21: "Yes,
    -- Pokedex version"). look.credits exists only under DEX+WATCH; absent
    -- (VANILLA, or ui_theme not installed) the approved white pages draw.
    -- Asked every frame, never by version, pcall-wrapped (ADOPT.md).
    local function uiCredits()
      local find = mod.find
      if type(find) ~= "function" then return nil end
      local ok, look = pcall(function()
        local ui = find("ui_theme")
        return ui and ui.exports and ui.exports.look and ui.exports.look(game)
      end)
      return ok and type(look) == "table" and type(look.credits) == "function" and look.credits or nil
    end
    local function creditsOf(d)
      local c = d.character
      local list = {}
      if c and (c.walkBy or c.battleBy) then
        if c.walkBy then list[#list + 1] = { "WALK/", c.walkBy } end
        if c.battleBy then list[#list + 1] = { "BATTLE/", c.battleBy } end
      else
        list[1] = { "ART/", d.artist }
      end
      return list
    end
    local function dexArtist(paint)
      local page = pages[state.artist]
      if not page then
        paint({ page = "artist", header = "ARTIST", right = "", name = "", rows = {}, cur = 0, first = 1 })
        return
      end
      local rows = {}
      for i, row in ipairs(page.rows) do
        local c = row.character
        rows[i] = { text = display(row.text), heading = row.heading or nil,
          art = c and c.walk and walkerArt(c) or nil }
      end
      paint({ page = "artist", header = "ARTIST", right = tostring(state.artist) .. "/" .. #pages,
        name = display(page.entry.artist), rows = rows, cur = page.cursor, first = page.top,
        more = page.top + VISIBLE <= #page.rows })
    end
    local function dexDetail(paint)
      local d = state.detail
      local c = d.character
      local name = (c and c.name or d.row.work):upper()
      local list = {}
      for i, cr in ipairs(creditsOf(d)) do list[i] = { cr[1], display(cr[2]) } end
      local used = {}
      for i, m in ipairs(d.used) do used[i] = display(m) end
      local first = d.usedFirst or 1
      local shown = paint({ page = "character", name = display(c and name or d.row.work),
        portrait = c and portraitArt(c) or nil, walker = c and c.walk and walkerArt(c) or nil,
        credits = list, creditText = (c and d.row.work:upper() ~= name) and display(d.row.work) or nil,
        used = used, usedFirst = first })
      state.dexShown = math.max(1, tonumber(shown) or #used)
    end
    function state:draw()
      local paint = uiCredits()
      if paint then
        local ok, err = pcall(function()
          if self.detail then dexDetail(paint) else dexArtist(paint) end
        end)
        if ok then return end
        report("POKEDEX CREDITS\n" .. tostring(err))
      end
      self.dexShown = nil
      love.graphics.setColor(1, 1, 1, 1)
      love.graphics.rectangle("fill", 0, 0, 160, 144)
      love.graphics.setColor(0, 0, 0, 1)
      if self.detail then drawDetail() else drawArtist() end
      love.graphics.setColor(1, 1, 1, 1)
    end
    game.stack:push(state)
    return state
  end
  -- Each row owns one flat shared list. Remember only our contribution's
  -- object identities, so re-running a hook or runtime registration replaces
  -- our entries without removing another embedded copy's entries.
  syncRow = function(row)
    local shared = row.creditsEntries
    local previous = contributions[row] or {}
    for i = #shared, 1, -1 do
      if previous[shared[i]] then table.remove(shared, i) end
    end
    local owned = {}
    local function append(entries)
      for _, entry in ipairs(copyEntries(entries)) do
        shared[#shared + 1], owned[entry] = entry, true
      end
    end
    append(baked)
    for _, id in ipairs(registrationOrder) do append(registered[id]) end
    contributions[row] = owned
  end

  mod.hooks:wrap("ui.start_menu.items", function(next, game, items)
    local rows = next(game, items)
    if type(rows) ~= "table" then return rows end
    local row
    for _, candidate in ipairs(rows) do
      if candidate.id == ROW_ID then row = candidate; break end
    end
    if not row then
      row = { id = ROW_ID, label = "CREDITS",
        desc = { DESC[1], DESC[2] }, creditsEntries = {} }
      rows[#rows + 1] = row
    end
    -- v9 (REQUESTS 1431): each copy says which folder it is installed in. A
    -- mod's id and its folder can differ (mods/World-Coronation-Series holds
    -- coronation_series), and mod.find gives no path, so art is found under
    -- the folder its own copy recorded, else mods/<id>.
    row.creditsFolders = row.creditsFolders or {}
    if type(mod.path) == "string" and mod.path ~= "" then row.creditsFolders[mod.id] = mod.path end
    if not row.creditsLib or row.creditsLib < LIB_VERSION then
      row.creditsLib = LIB_VERSION
      -- an older copy may have made the row with its own (too wide) wording
      row.desc = { DESC[1], DESC[2] }
      row.onSelect = function()
        local top = game.stack:top()
        if top and top.items and top.onClose then top:close() end
        -- Read the shared list at selection, after every hook has appended.
        -- v9 (REQUESTS 1222): on Gen 1 the START menu pops itself before this
        -- runs and the overworld stays on the stack, so open over anything
        -- that is not still a menu (v8 opened only over an empty stack).
        top = game.stack:top()
        if not (top and top.items) then open(game, row.creditsEntries, row.creditsFolders) end
      end
    end
    syncRow(row)
    return rows
  end)
  -- Optional return used by Credits Book to preserve its runtime API.
  -- Ordinary embedding callers only need attach(mod, theirEntries).
  return registerCredits
end

return Credits
