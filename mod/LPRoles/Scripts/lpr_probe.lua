-- LPRoles - the host's measuring kit, hidden. The game's files say a lot, but not whether
-- turning a light down changes the picture, whether a fog shows, whether a path can be asked
-- for from Lua, how a body moved by the mod walks, how loud a voice reads... These tests
-- answer such questions in a game or in the lobby, on this machine only, and write what they
-- find to the journal (lines "Sonde n : ...").
--
-- Nothing of it runs unless config.txt holds the line "probe = oui" (or "probe = 4": the test
-- to start with), a setting the LPROLES tab never shows and that saving from the menu keeps
-- (lpr_config.lua, C.hidden); lpr_main.lua loads this file only then. While it is on, the
-- power key runs the tests one after the other: each says its number on the banner, writes to
-- the journal and puts everything back by itself after some seconds; the key pressed again
-- during a test stops it and puts everything back at once. A test is also stopped, everything
-- put back, when a game starts or ends and when the character changes (another level).
-- Nothing is sent to anybody: the other players neither see nor hear any of it.
local U = require("lpr_util")
local C = require("lpr_config")
local G = require("lpr_game")
local S = require("lpr_strings")
local W = require("lpr_ev_world")
local EV = require("lpr_ev")

local P = {}

local KEY_GAP = 0.3          -- s: presses closer than this are one press
local NEAR = 2000            -- cm: what is listed one by one around the player
local NAV_Z = -2000.0        -- the height the game asks its sound paths at (the plane lies at -1940)
local IDENTITY = { X = 0.0, Y = 0.0, Z = 0.0, W = 1.0 }
local ONE = { X = 1.0, Y = 1.0, Z = 1.0 }
local ORIGIN = { X = 0.0, Y = 0.0, Z = 0.0 }
local RED = { 1.0, 0.04, 0.02 }
local CYAN = { 0.1, 0.85, 1.0 }
local GREEN = { 0.15, 1.0, 0.3 }

local TESTS = {}             -- [n] = { name, start = fn(r) -> seconds or false, tick = fn(r, now) }
local run = nil              -- the test under way: { n, test, mec, addr, started, ends, undo, tasks, data }
local cursor = 1             -- the test the next press starts
local last_press = -10
local role_of = nil          -- lpr_client's Cl.role: a role of the mod runs its power on that key
local role_told = false      -- the key's refusal told once per character
local seen = { mec = nil, game = false, game_at = 0, ready_at = nil }
local cache = {}             -- read once per character (another level reads it again)
local voice = nil            -- what the voice test's hooks count while it runs

-- ---------------------------------------------------------------- small helpers
local function num(v)
    return tonumber(v) or 0
end

local function yes(b)
    return b and "oui" or "non"
end

local function short(obj)
    if not U.valid(obj) then return "-" end
    local ok, s = pcall(function() return obj:GetFName():ToString() end)
    return ok and tostring(s) or "?"
end

local function full(obj)
    local ok, s = pcall(function() return obj:GetFullName() end)
    return ok and tostring(s) or ""
end

local function class_of(obj)
    local ok, s = pcall(function() return obj:GetClass():GetFName():ToString() end)
    return ok and tostring(s) or "?"
end

-- A class's default object or a component template of a Blueprint: not something in the level.
local function is_template(obj)
    local f = full(obj)
    return f:find("Default__", 1, true) ~= nil or f:find("_GEN_VARIABLE", 1, true) ~= nil
end

-- The three below are also asked of the level's meshes kept from an earlier test (cache): a
-- mesh may be gone since (an item picked up, a part of the level unloaded), and a gone object
-- is never handed to the engine.
local function visible(c)
    if not U.valid(c) then return false end
    local ok, v = pcall(function() return c:IsVisible() end)
    return ok and v == true
end

local function comp_at(c)
    if not U.valid(c) then return nil end
    local ok, v = pcall(function() return c:K2_GetComponentLocation() end)
    if ok and v then return U.vec_copy(v) end
    return nil
end

local function owner_of(c)
    if not U.valid(c) then return nil end
    local ok, o = pcall(function() return c:GetOwner() end)
    if ok and U.valid(o) then return o end
    return nil
end

local function fmt_at(v)
    if not v then return "(?)" end
    return string.format("(%d, %d, %d)", U.round(v.X), U.round(v.Y), U.round(v.Z))
end

local function fmt_size(v)
    if not v then return "?" end
    return string.format("%dx%dx%d cm", U.round(v.X * 2), U.round(v.Y * 2), U.round(v.Z * 2))
end

local function every_of(class_name)
    local out = {}
    for _, a in ipairs(FindAllOf(class_name) or {}) do
        if U.valid(a) and not is_template(a) then out[#out + 1] = a end
    end
    return out
end

local function quat_yaw(yaw)
    local h = math.rad(yaw or 0) / 2
    return { X = 0.0, Y = 0.0, Z = math.sin(h), W = math.cos(h) }
end

local function transform(at, yaw, scale)
    local s = (scale or 1.0) + 0.0
    return { Rotation = quat_yaw(yaw), Translation = { X = at.X + 0.0, Y = at.Y + 0.0, Z = at.Z + 0.0 },
             Scale3D = { X = s, Y = s, Z = s } }
end

-- Which way the player looks (the camera's yaw and pitch, in degrees).
local function view(mec)
    local cam = U.get(mec, "Camera", nil)
    local yaw, pitch = 0.0, 0.0
    if U.valid(cam) then
        pcall(function()
            local rot = cam:K2_GetComponentRotation()
            yaw, pitch = rot.Yaw + 0.0, rot.Pitch + 0.0
        end)
    end
    return yaw, pitch
end

-- A spot `dist` cm ahead of the player (and `side` cm to its right), `up` cm above its feet.
local function ahead(mec, dist, side, up)
    local feet = G.location(mec)
    if not feet then return nil end
    local yaw = math.rad((view(mec)))
    local fx, fy = math.cos(yaw), math.sin(yaw)
    side = side or 0
    return { X = feet.X + fx * dist - fy * side, Y = feet.Y + fy * dist + fx * side, Z = feet.Z + (up or 0) }
end

-- ---------------------------------------------------------------- the run of a test
local function log(r, fmt, ...)
    U.log((r and ("Sonde " .. r.n .. " : ") or "Sonde : ") .. fmt, ...)
end

-- The banner at once (a test's steps follow each other faster than the banner's queue), which
-- drops what waits in it; `queued`: after what waits instead (a game starting or a level coming
-- has its own banners, the role's above all, that must not be dropped).
local function say(text, color, queued)
    if queued then
        G.say(text, S.COLOR[color or "info"])
    else
        G.say_now(text, S.COLOR[color or "info"])
    end
end

-- fn() `secs` after the test started, unless the test is over by then.
local function at(r, secs, fn)
    r.tasks[#r.tasks + 1] = { at = r.started + secs, fn = fn }
end

-- What puts back what the test changed: run at its end, whatever the end (newest first).
local function undo(r, fn)
    r.undo[#r.undo + 1] = fn
end

local ENDS = { fin = "fin", ["annulé"] = "annulé par la touche", niveau = "changement de personnage ou de niveau",
               partie = "début ou fin de partie", ["échec"] = "le test n'a pas pu commencer" }

local function finish(reason)
    local r = run
    if not r then return end
    run = nil
    for i = #r.undo, 1, -1 do U.try("sonde : remise en état", r.undo[i]) end
    r.undo, r.tasks = {}, {}
    log(r, "%s (%s, %.1f s) ; tout est remis en état", ENDS[reason] or reason, r.test.name, U.now() - r.started)
    if reason == "fin" then
        say(string.format("SONDE %d FINIE, SUIVANTE %d", r.n, cursor), "good")
    elseif reason == "annulé" then
        say(string.format("SONDE %d ANNULÉE", r.n), "warn")
    elseif reason == "échec" then
        say(string.format("SONDE %d : ÉCHEC, VOIR JOURNAL", r.n), "bad")
    else
        say(string.format("SONDE %d ARRÊTÉE", r.n), "warn", true)
    end
end

local function start(n)
    local test = TESTS[n]
    local mec = G.local_mec()
    if not (test and mec) then return end
    local r = { n = n, test = test, mec = mec, addr = mec:GetAddress(), started = U.now(), undo = {}, tasks = {}, data = {} }
    run = r
    say(string.format("SONDE %d : %s", n, test.name), "role")
    log(r, "début : %s ; hôte %s, en partie %s, vous êtes en %s, regard %.0f°", test.name, yes(G.is_host()),
        yes(G.in_game()), fmt_at(G.location(mec)), (view(mec)))
    local ok, secs = pcall(test.start, r)
    if not ok then log(r, "ERREUR : %s", tostring(secs)) end
    if run ~= r then return end            -- over already
    if not ok or not secs then
        finish("échec")
        return
    end
    -- what the start itself took (the first read of every mesh, assets loaded) does not eat
    -- into the steps: they are counted from now
    local late = U.now() - r.started
    if late > 0.2 then
        for _, t in ipairs(r.tasks) do t.at = t.at + late end
        r.started = r.started + late
        log(r, "préparation : %.1f s", late)
    end
    r.ends = r.started + secs
end

local function press()
    local now = U.now()
    if now - last_press < KEY_GAP then return end
    last_press = now
    local mec = G.local_mec()
    if not mec then return end
    local menu = U.get(mec, "New Menu", nil)
    if U.valid(menu) and U.get(menu, "Menu Open", false) then return end
    if run then
        finish("annulé")
        return
    end
    -- The key is the power's first: with a role of the mod, or while a random event waits for
    -- it (a vote, a seat...), the press is theirs and no test starts (a "probe" line forgotten
    -- in config.txt must not get in the way of a real game).
    local role = nil
    if role_of then
        local ok, v = pcall(role_of)
        role = ok and v or nil
    end
    local wanted = U.try("sonde : touche", EV.key_wanted, "act") == true
    if role or wanted then
        if not role_told then
            role_told = true
            log(nil, "touche laissée au pouvoir (%s) : aucun test ne démarre", role and ("rôle " .. tostring(role)) or "évènement")
            say("SONDE : TOUCHE DU POUVOIR", "warn", true)
        end
        return
    end
    local n = cursor
    cursor = n % #TESTS + 1
    start(n)
end

local function tick(now)
    local mec = G.local_mec()
    local addr = mec and mec:GetAddress() or nil
    if addr ~= seen.mec then
        seen.mec = addr
        cache = {}
        role_told = false
        if run then finish("niveau") end
        seen.ready_at = addr and now + 5 or nil
        return
    end
    if seen.ready_at and now >= seen.ready_at then
        seen.ready_at = nil
        say(string.format("SONDE PRÊTE, TEST %d : %s", cursor, C.format("power_key")), "info", true)
    end
    -- the game's state, twice a second (it asks for the game mode, a search of every object)
    if now - seen.game_at >= 0.5 then
        seen.game_at = now
        local game = G.in_game()
        if game ~= seen.game then
            seen.game = game
            if run then finish("partie") end
        end
    end
    local r = run
    if not r then return end
    if #r.tasks > 0 then
        local due, keep = {}, {}
        for _, t in ipairs(r.tasks) do
            if t.at <= now then due[#due + 1] = t else keep[#keep + 1] = t end
        end
        r.tasks = keep
        table.sort(due, function(a, b) return a.at < b.at end)
        for _, t in ipairs(due) do
            if run ~= r then return end
            U.try("sonde " .. r.n, t.fn)
        end
    end
    if run == r and r.test.tick then U.try("sonde " .. r.n, r.test.tick, r, now) end
    if run == r and r.ends and now >= r.ends then finish("fin") end
end

-- ---------------------------------------------------------------- things this machine adds
local function add_comp(owner, cls_path, loose, t)
    local cls = StaticFindObject(cls_path)
    if not (U.valid(owner) and U.valid(cls)) then return nil end
    local ok, c = pcall(function() return owner:AddComponentByClass(cls, loose, t, false) end)
    if ok and U.valid(c) then return c end
    return nil
end

local function drop_comp(owner, c)
    if not U.valid(c) then return end
    pcall(function() c:SetVisibility(false, false) end)        -- unseen even if it cannot be removed
    if U.valid(owner) then pcall(function() c:K2_DestroyComponent(owner) end) end
end

-- A shape of the engine's ball at a spot, of a colour, seen through the walls (the material the
-- Traqueur's silhouette is made of); `size` 1 is one metre across.
local function ball(r, spot, rgb, size)
    local mec = r.mec
    local c = add_comp(mec, "/Script/Engine.StaticMeshComponent", true, transform(spot, 0, size))
    if not c then return nil end
    undo(r, function() drop_comp(mec, c) end)
    pcall(function() c:SetCollisionEnabled(0) end)             -- before it has a shape: in nobody's way
    pcall(function() c:SetCastShadow(false) end)
    pcall(function() c:SetMobility(2) end)
    local mesh, mat = G.asset(G.BALL_MESH), G.asset(G.XRAY_MATERIAL)
    if mesh then pcall(function() c:SetStaticMesh(mesh) end) end
    if mat then
        pcall(function()
            local mid = c:CreateDynamicMaterialInstance(0, mat, FName("None"))
            mid:SetVectorParameterValue(FName("Color"), { R = rgb[1], G = rgb[2], B = rgb[3], A = 1.0 })
            mid:SetScalarParameterValue(FName("Opacity"), 0.6)
        end)
    end
    return c
end

-- A sound of the game at a spot, with one of the game's attenuations, at a pitch (1: as it is).
-- Returns the engine's component that plays it (Stop() ends it), or nil and why.
local statics = nil
local function sound_at(path, spot, pitch, att_path)
    statics = (U.valid(statics) and statics) or StaticFindObject("/Script/Engine.Default__GameplayStatics")
    local mec = G.local_mec()
    local snd = G.asset(path)
    local att = att_path and G.asset(att_path) or nil
    if not (U.valid(statics) and mec and snd and spot) then return nil, "son ou personnage introuvable" end
    local ok, comp = pcall(function()
        return statics:SpawnSoundAtLocation(mec, snd, { X = spot.X + 0.0, Y = spot.Y + 0.0, Z = spot.Z + 0.0 },
            { Pitch = 0.0, Yaw = 0.0, Roll = 0.0 }, 1.0, (pitch or 1.0) + 0.0, 0.0, att, nil, true)
    end)
    if ok and U.valid(comp) then return comp end
    return nil, ok and "aucun composant rendu (inaudible d'ici ?)" or tostring(comp)
end

-- ---------------------------------------------------------------- the static meshes of the level
-- Every static mesh component and where it is, read once per character (the first read of the
-- some fifteen thousand of them takes a moment: the tests do it at their start).
local function meshes()
    if cache.meshes then return cache.meshes end
    local t0 = os.clock()
    local out = {}
    for _, c in ipairs(FindAllOf("StaticMeshComponent") or {}) do
        if U.valid(c) then
            local spot = comp_at(c)
            if spot then out[#out + 1] = { c = c, at = spot } end
        end
    end
    cache.meshes = out
    log(nil, "%d maillages fixes lus en %.2f s", #out, os.clock() - t0)
    return out
end

local function mesh_of(e)
    if e.mesh == nil then
        local m = U.get(e.c, "StaticMesh", nil)
        e.asset = U.valid(m) and m or nil
        e.mesh = e.asset and short(e.asset) or "-"
    end
    return e.mesh
end

-- The middle of what a mesh covers and its half size, in the level (the mesh's own bounds,
-- moved and scaled with the component; its turn is left out). Merged meshes are placed at the
-- level's origin, so their position says nothing: their middle does.
local function bounds(e)
    if e.extent then return e.center, e.extent end
    mesh_of(e)
    local c, m = e.c, e.asset
    if not (U.valid(c) and U.valid(m)) then
        e.center = e.at
        return e.center, nil
    end
    local ok, center, extent = pcall(function()
        local b = m:GetBounds()
        local s = c:K2_GetComponentScale()
        local o, x = b.Origin, b.BoxExtent
        return { X = e.at.X + o.X * s.X, Y = e.at.Y + o.Y * s.Y, Z = e.at.Z + o.Z * s.Z },
               { X = math.abs(x.X * s.X), Y = math.abs(x.Y * s.Y), Z = math.abs(x.Z * s.Z) }
    end)
    if ok then
        e.center, e.extent = center, extent
    else
        e.center = e.at
    end
    return e.center, e.extent
end

-- How far a spot is from what a mesh covers (0 inside it).
local function box_dist(p, center, extent)
    if not extent then return U.dist(p, center) end
    local dx = math.max(math.abs(p.X - center.X) - extent.X, 0)
    local dy = math.max(math.abs(p.Y - center.Y) - extent.Y, 0)
    local dz = math.max(math.abs(p.Z - center.Z) - extent.Z, 0)
    return math.sqrt(dx * dx + dy * dy + dz * dz)
end

-- ---------------------------------------------------------------- 1. lights
-- The research counted 150 rect lights, 105 point lights and 27 spot lights in the map, most
-- likely baked into its light maps (and hidden in game): turning them down would change
-- nothing. This test counts them as the engine holds them (class, mobility, visible), lists
-- those around the player, turns the ones that can change (stationary, movable) off for 8 s,
-- then the fixed ones for 5 s, then darkens every room's lamp fittings through their material,
-- turns them red, and makes a few things near the player flicker.
local LIGHT_CLASSES = { "/Script/Engine.PointLightComponent", "/Script/Engine.SpotLightComponent",
                        "/Script/Engine.RectLightComponent", "/Script/Engine.DirectionalLightComponent",
                        "/Script/Engine.SkyLightComponent" }
local MOBILITY = { [0] = "fixe", [1] = "stationnaire", [2] = "mobile" }
local LAMP_LEVELS = { "Lamp Intensity 1", "Lamp Intensity 2", "Lamp Intensity 3" }
local LAMP_COLORS = { "Lamp Color 1", "Lamp Color 2", "Lamp Color 3" }

local function lights()
    local out, known = {}, {}
    for _, path in ipairs(LIGHT_CLASSES) do
        for _, c in ipairs(FindAllOf(path:match("%.([%w_]+)$")) or {}) do
            local addr = U.valid(c) and c:GetAddress() or nil
            if addr and not known[addr] and not is_template(c) then
                known[addr] = true
                -- a light whose strength cannot be read is never touched: it could not be put back
                out[#out + 1] = { c = c, cls = class_of(c), mob = U.round(num(U.get(c, "Mobility", -1))), at = comp_at(c),
                                  visible = visible(c), hidden = U.get(c, "bHiddenInGame", false) == true,
                                  level = tonumber(U.get(c, "Intensity", nil)) }
            end
        end
    end
    return out
end

local function light_share(e, share)
    local c = e.c
    if e.level and U.valid(c) then pcall(function() c:SetIntensity(e.level * share + 0.0) end) end
end

-- The lamps of a room are one merged mesh ("SM_Merged_..._Lamps") drawn with the room's surface
-- material, whose "Lamp Intensity" and "Lamp Color" parameters make the fittings glow. Each of
-- its materials gets a copy the test can change (once per test); the original goes back after.
local function lamp_copies(r, e)
    r.data.copies = r.data.copies or {}
    if r.data.copies[e] then return r.data.copies[e] end
    local c = e.c
    local out = {}
    local n = 0
    if U.valid(c) then pcall(function() n = c:GetNumMaterials() end) end
    for i = 0, math.min(U.round(num(n)), 8) - 1 do
        local ok, orig = pcall(function() return c:GetMaterial(i) end)
        if ok and U.valid(orig) then
            local made, mid = pcall(function() return c:CreateDynamicMaterialInstance(i, orig, FName("None")) end)
            -- a slot that already holds a dynamic material (one the game made) gets that very
            -- material back, not a copy: changed, it could not be put back as it was, so it is left
            if made and U.valid(mid) and mid:GetAddress() == orig:GetAddress() then
                log(r, "  plafonnier %s : matière %d déjà dynamique (%s), laissée telle quelle", short(c), i, short(orig))
            elseif made and U.valid(mid) then
                local base = {}
                for k, name in ipairs(LAMP_LEVELS) do
                    pcall(function() base[k] = mid:K2_GetScalarParameterValue(FName(name)) + 0.0 end)
                end
                out[#out + 1] = { mid = mid, base = base, name = short(orig) }
                undo(r, function()
                    if U.valid(c) and U.valid(orig) then pcall(function() c:SetMaterial(i, orig) end) end
                end)
            end
        end
    end
    r.data.copies[e] = out
    return out
end

local function lamp_share(copies, share)
    for _, m in ipairs(copies or {}) do
        local mid = m.mid
        if U.valid(mid) then
            for k, name in ipairs(LAMP_LEVELS) do
                local b = m.base[k] or 1.0
                pcall(function() mid:SetScalarParameterValue(FName(name), b * share + 0.0) end)
            end
        end
    end
end

local function lamp_tint(copies, rgb)
    for _, m in ipairs(copies or {}) do
        local mid = m.mid
        if U.valid(mid) then
            for _, name in ipairs(LAMP_COLORS) do
                pcall(function() mid:SetVectorParameterValue(FName(name), { R = rgb[1], G = rgb[2], B = rgb[3], A = 1.0 }) end)
            end
        end
    end
end

local function lamp_text(copies)
    local parts = {}
    for _, m in ipairs(copies) do
        parts[#parts + 1] = string.format("%s %s/%s/%s", m.name, tostring(m.base[1]), tostring(m.base[2]), tostring(m.base[3]))
    end
    return #parts > 0 and table.concat(parts, " ; ") or "aucune matière"
end

TESTS[1] = { name = "LUMIÈRES", start = function(r)
    local data = r.data
    local feet = G.location(r.mec)
    local list = lights()
    local kinds = {}
    for _, e in ipairs(list) do
        local k = kinds[e.cls]
        if not k then
            k = { n = 0, mob = {}, visible = 0, hidden = 0, sum = 0, unread = 0 }
            kinds[e.cls] = k
        end
        k.n = k.n + 1
        k.mob[e.mob] = (k.mob[e.mob] or 0) + 1
        if e.visible then k.visible = k.visible + 1 end
        if e.hidden then k.hidden = k.hidden + 1 end
        if e.level then k.sum = k.sum + e.level else k.unread = k.unread + 1 end
    end
    log(r, "%d lumières en tout", #list)
    for cls, k in pairs(kinds) do
        log(r, "%s : %d (fixes %d, stationnaires %d, mobiles %d) ; visibles %d, cachées en jeu %d ; intensité moyenne %.0f%s",
            cls, k.n, k.mob[0] or 0, k.mob[1] or 0, k.mob[2] or 0, k.visible, k.hidden, k.sum / math.max(k.n - k.unread, 1),
            k.unread > 0 and string.format(" (%d illisibles, laissées telles quelles)", k.unread) or "")
    end
    local near, dyn, fixed = {}, {}, {}
    for _, e in ipairs(list) do
        e.d = (feet and e.at) and U.dist(feet, e.at) or math.huge
        if e.d <= NEAR then near[#near + 1] = e end
        if e.level then
            if e.mob == 0 then fixed[#fixed + 1] = e else dyn[#dyn + 1] = e end
        end
    end
    table.sort(near, function(a, b) return a.d < b.d end)
    for i = 1, math.min(#near, 40) do
        local e = near[i]
        log(r, "  à %.1f m : %s %s, %s%s, intensité %s, %s, %s", e.d / 100, e.cls, MOBILITY[e.mob] or tostring(e.mob),
            e.visible and "visible" or "invisible", e.hidden and " (cachée en jeu)" or "",
            e.level and string.format("%.0f", e.level) or "illisible", short(owner_of(e.c)), fmt_at(e.at))
    end
    -- the lamps' meshes now: the first read of the meshes is long, better at the start than later
    local merged, other = {}, {}
    for _, e in ipairs(meshes()) do
        local name = mesh_of(e):lower()
        if name:find("lamp", 1, true) and U.valid(e.c) then
            if name:find("merged", 1, true) then merged[#merged + 1] = e else other[#other + 1] = e end
        end
    end
    log(r, "plafonniers : %d maillages fusionnés, %d autres maillages de lampe", #merged, #other)
    undo(r, function()
        for _, e in ipairs(list) do light_share(e, 1) end
    end)
    at(r, 1.5, function()
        for _, e in ipairs(dyn) do light_share(e, 0) end
        log(r, "1A : %d lumières stationnaires ou mobiles à 0 pendant 8 s", #dyn)
        say(string.format("1A : %d LUMIÈRES COUPÉES", #dyn))
    end)
    at(r, 9.5, function()
        for _, e in ipairs(dyn) do light_share(e, 1) end
        for _, e in ipairs(fixed) do light_share(e, 0) end
        log(r, "1B : les précédentes rallumées, %d lumières fixes à 0 pendant 5 s", #fixed)
        say(string.format("1B : %d LUMIÈRES FIXES", #fixed))
    end)
    at(r, 14.5, function()
        for _, e in ipairs(fixed) do light_share(e, 1) end
        local all = {}
        for _, e in ipairs(merged) do
            local center = bounds(e)
            local copies = lamp_copies(r, e)
            log(r, "  plafonnier %s (%s) : centre %s, Lamp Intensity 1/2/3 : %s", mesh_of(e), short(owner_of(e.c)),
                fmt_at(center), lamp_text(copies))
            for _, m in ipairs(copies) do all[#all + 1] = m end
        end
        data.lamps = all
        lamp_share(all, 0)
        log(r, "1C : lumières rallumées, %d matières de plafonnier éteintes pendant 5 s", #all)
        say("1C : PLAFONNIERS ÉTEINTS")
    end)
    at(r, 19.5, function()
        lamp_share(data.lamps, 1)
        lamp_tint(data.lamps, RED)
        log(r, "1D : plafonniers rallumés en rouge pendant 5 s")
        say("1D : PLAFONNIERS ROUGES")
    end)
    at(r, 24.5, function()
        -- the six lights nearest the player and the nearest room's lamps (still red) flicker
        local f = { lights = {}, lamps = {} }
        for i = 1, math.min(#near, 6) do f.lights[#f.lights + 1] = near[i] end
        local best, bd = nil, math.huge
        for _, e in ipairs(merged) do
            local center = bounds(e)
            local d = (feet and center) and U.dist(feet, center) or math.huge
            if d < bd then best, bd = e, d end
        end
        if best then f.lamps = lamp_copies(r, best) end
        data.flicker = f
        log(r, "1E : %d lumières proches et le plafonnier %s (à %.0f m) clignotent pendant 6 s", #f.lights,
            best and mesh_of(best) or "-", bd / 100)
        say("1E : CLIGNOTEMENT")
    end)
    at(r, 30.5, function()
        local f = data.flicker
        data.flicker = nil
        if f then
            for _, e in ipairs(f.lights) do light_share(e, 1) end
            lamp_share(f.lamps, 1)
        end
    end)
    return 31.5
end, tick = function(r)
    local f = r.data.flicker
    if not f then return end
    for _, e in ipairs(f.lights) do
        if math.random() < 0.35 then
            e.dark = not e.dark
            light_share(e, e.dark and 0 or 1)
        end
    end
    if math.random() < 0.35 then
        f.dark = not f.dark
        lamp_share(f.lamps, f.dark and 0.03 or 1)
    end
end }

-- ---------------------------------------------------------------- 2. darkness without the lights
-- If the lights cannot be turned down, the picture can: the character's camera has its own
-- exposure (the character itself writes -2.3 there, now and then), a post-process component
-- added to the character can darken and grey everything, so can the map's own post-process
-- volume, and the interface's parameter collection has a "Saturation" the game's post-process
-- reads. Each is held 4 s (written again ten times a second), then put back.
local COLLECTION = "/Game/UI/Materials/Clt_Interface.Clt_Interface"
local DARK_GAIN = { 0.25, 0.25, 0.3, 1.0 }
-- What a post-process volume's settings say of the exposure (each with its "bOverride_" flag).
local PP_INFO = { "AutoExposureMethod", "AutoExposureBias", "AutoExposureMinBrightness", "AutoExposureMaxBrightness",
                  "BloomIntensity" }

local function cam_pp(mec)
    local cam = U.get(mec, "Camera", nil)
    if not U.valid(cam) then return nil end
    return U.get(cam, "PostProcessSettings", nil)
end

local function expose(mec, bias, over)
    local pp = cam_pp(mec)
    if pp == nil then return false end
    return pcall(function()
        pp.bOverride_AutoExposureBias = over
        pp.AutoExposureBias = bias + 0.0
    end)
end

-- A field of a settings structure: a four-number one read as plain numbers, written from a
-- table (or field by field when the table is refused), a single value written as it is.
local function read4(s, name)
    local ok, v = pcall(function()
        local f = s[name]
        return { f.X + 0.0, f.Y + 0.0, f.Z + 0.0, f.W + 0.0 }
    end)
    return ok and v or nil
end

local function put4(s, name, v)
    if pcall(function() s[name] = { X = v[1], Y = v[2], Z = v[3], W = v[4] } end) then return true end
    return pcall(function()
        local f = s[name]
        f.X, f.Y, f.Z, f.W = v[1], v[2], v[3], v[4]
    end)
end

local function put(s, name, value)
    return pcall(function() s[name] = value end)
end

local function dark_filter(r, mec)
    local c = add_comp(mec, "/Script/Engine.PostProcessComponent", false, transform(ORIGIN))
    if not c then
        log(r, "2C : composant de post-traitement non créé")
        return nil
    end
    local parts = {}
    parts[#parts + 1] = "illimité " .. yes(U.set(c, "bUnbound", true))
    parts[#parts + 1] = "priorité " .. yes(U.set(c, "Priority", 1000.0))
    parts[#parts + 1] = "poids " .. yes(U.set(c, "BlendWeight", 1.0))
    local s = U.get(c, "Settings", nil)
    if s ~= nil then
        parts[#parts + 1] = "gain " .. yes(put(s, "bOverride_ColorGain", true) and put4(s, "ColorGain", DARK_GAIN))
        parts[#parts + 1] = "saturation " .. yes(put(s, "bOverride_ColorSaturation", true)
            and put4(s, "ColorSaturation", { 0.4, 0.4, 0.4, 1.0 }))
        parts[#parts + 1] = "vignette " .. yes(put(s, "bOverride_VignetteIntensity", true) and put(s, "VignetteIntensity", 1.2))
    else
        parts[#parts + 1] = "réglages illisibles"
    end
    log(r, "2C : filtre sombre ajouté au personnage (%s)", table.concat(parts, ", "))
    return c
end

-- The map's post-process volumes, what they hold, and their colour gain darkened (put back by
-- the undo the test registers).
local function map_volumes(r)
    local out = {}
    for _, v in ipairs(FindAllOf("PostProcessVolume") or {}) do
        if U.valid(v) and not is_template(v) then
            local s = U.get(v, "Settings", nil)
            local e = { v = v }
            local info = {}
            if s ~= nil then
                pcall(function() e.over = s.bOverride_ColorGain == true end)
                e.gain = read4(s, "ColorGain")
                for _, name in ipairs(PP_INFO) do
                    local ok, ov, val = pcall(function() return s["bOverride_" .. name], s[name] end)
                    info[#info + 1] = string.format("%s %s%s", name, ok and tostring(val) or "?", (ok and ov) and " (forcé)" or "")
                end
            end
            log(r, "volume %s : illimité %s, priorité %s, poids %s, actif %s, %s ; %s", short(v), tostring(U.get(v, "bUnbound", "?")),
                tostring(U.get(v, "Priority", "?")), tostring(U.get(v, "BlendWeight", "?")), tostring(U.get(v, "bEnabled", "?")),
                fmt_at(G.location(v)), #info > 0 and table.concat(info, ", ") or "réglages illisibles")
            out[#out + 1] = e
        end
    end
    return out
end

-- mec: the world it is asked in. Once the character is gone (another level), nothing is asked:
-- a gone object handed to the engine could crash it, and the new level has its own values.
local function collection_value(mec, name, value)
    if not U.valid(mec) then return nil end
    local lib = StaticFindObject("/Script/Engine.Default__KismetMaterialLibrary")
    local coll = G.asset(COLLECTION)
    if not (U.valid(lib) and coll) then return nil end
    if value == nil then
        local ok, v = pcall(function() return lib:GetScalarParameterValue(mec, coll, FName(name)) end)
        return ok and tonumber(v) or nil
    end
    return pcall(function() lib:SetScalarParameterValue(mec, coll, FName(name), value + 0.0) end)
end

TESTS[2] = { name = "OBSCURITÉ", start = function(r)
    local mec, data = r.mec, r.data
    local pp = cam_pp(mec)
    local bias, over = nil, false
    if pp ~= nil then
        pcall(function() bias, over = pp.AutoExposureBias + 0.0, pp.bOverride_AutoExposureBias == true end)
    end
    log(r, "caméra du personnage : exposition %s (forcée : %s)", bias and string.format("%.2f", bias) or "illisible", yes(over))
    if bias then undo(r, function() expose(mec, bias, over) end) end
    local function hold(v, label)
        if not bias then
            log(r, "%s : pas de caméra lisible", label)
            say(label .. " : PAS DE CAMÉRA")
            return
        end
        data.hold = function() expose(mec, v, true) end
        local ok = expose(mec, v, true)
        local back = nil
        pcall(function() back = cam_pp(mec).AutoExposureBias + 0.0 end)
        log(r, "%s : exposition %.1f écrite (%s), relue %s ; tenue dix fois par seconde pendant 4 s", label, v,
            ok and "acceptée" or "refusée", back and string.format("%.2f", back) or "?")
        say(string.format("%s : EXPOSITION %.1f", label, v))
    end
    at(r, 1.5, function() hold(-4.5, "2A") end)
    at(r, 5.5, function() hold(-6.5, "2B") end)
    local filter = nil
    local function filter_off()
        if filter then drop_comp(mec, filter) end
        filter = nil
    end
    undo(r, filter_off)
    at(r, 9.5, function()
        data.hold = nil
        if bias then expose(mec, bias, over) end
        filter = dark_filter(r, mec)
        say(filter and "2C : FILTRE SOMBRE" or "2C : FILTRE IMPOSSIBLE")
    end)
    at(r, 13.5, function()
        filter_off()
        local vols = map_volumes(r)
        local backs = {}
        data.volumes_back = function()
            for i = #backs, 1, -1 do
                pcall(backs[i])
                backs[i] = nil
            end
        end
        undo(r, data.volumes_back)
        for _, e in ipairs(vols) do
            local v = e.v
            local s = U.get(v, "Settings", nil)
            -- changed only when both its gain and its flag were read: they go back as they were
            if s ~= nil and e.gain and e.over ~= nil and put(s, "bOverride_ColorGain", true) and put4(s, "ColorGain", DARK_GAIN) then
                backs[#backs + 1] = function()
                    local s2 = U.valid(v) and U.get(v, "Settings", nil) or nil
                    if s2 ~= nil then
                        put4(s2, "ColorGain", e.gain)
                        put(s2, "bOverride_ColorGain", e.over)
                    end
                end
            end
        end
        local done = #backs
        log(r, "2D : %d volume(s) de post-traitement dans le niveau, %d assombri(s) pendant 4 s", #vols, done)
        say(done > 0 and "2D : VOLUME DE LA CARTE" or "2D : AUCUN VOLUME MODIFIÉ")
    end)
    at(r, 17.5, function()
        if data.volumes_back then data.volumes_back() end
        local sat = collection_value(mec, "Saturation")
        if not sat then
            log(r, "2E : paramètre Saturation de Clt_Interface illisible")
            say("2E : SATURATION ILLISIBLE")
            return
        end
        local target = sat >= 0.5 and 0.0 or 1.0
        undo(r, function() collection_value(mec, "Saturation", sat) end)
        data.hold = function() collection_value(mec, "Saturation", target) end
        data.hold()
        log(r, "2E : Saturation de Clt_Interface %.3f, mise à %.1f pendant 4 s (relue %s)", sat, target,
            tostring(collection_value(mec, "Saturation")))
        say("2E : SATURATION CHANGÉE")
    end)
    at(r, 21.5, function() data.hold = nil end)
    return 22.5
end, tick = function(r)
    if r.data.hold then r.data.hold() end
end }

-- ---------------------------------------------------------------- 3. fog and smoke
-- The map has a height fog: made thick for 6 s. The game has no smoke at all: three of its
-- particle systems are tried at the player's feet then 5 m ahead, then a ball drawn with the
-- grenades' smoke material and one of the engine's local fog volumes, side by side.
local FOG_GREY = { R = 0.25, G = 0.27, B = 0.3, A = 1.0 }
local SMOKE_MAT = "/Game/Items/Grenade/GrenadeFX/Mat_FX_RedWhite_Smoke.Mat_FX_RedWhite_Smoke"
local SMOKES = {
    { "EXPLOSION", "/Game/World/Explosion/Niagara_Explosion.Niagara_Explosion" },
    { "GRENADE", "/Game/Items/Grenade/GrenadeFX/N_FX_BlueWhite_Particles2.N_FX_BlueWhite_Particles2" },
    { "ÉTINCELLES", "/Game/Items/Guns/NewNiagaraEmitter_System.NewNiagaraEmitter_System" },
}

-- Each fog with what it is like; one whose values cannot all be read is never touched (it could
-- not be put back as it was).
local function fogs()
    local out = {}
    for _, c in ipairs(FindAllOf("ExponentialHeightFogComponent") or {}) do
        if U.valid(c) and not is_template(c) then
            local e = { c = c, at = comp_at(c), owner = short(owner_of(c)), visible = visible(c),
                        density = tonumber(U.get(c, "FogDensity", nil)), falloff = tonumber(U.get(c, "FogHeightFalloff", nil)),
                        opacity = tonumber(U.get(c, "FogMaxOpacity", nil)), start = tonumber(U.get(c, "StartDistance", nil)) }
            e.readable = e.density ~= nil and e.falloff ~= nil and e.opacity ~= nil and e.start ~= nil
            local col = U.get(c, "FogInscatteringLuminance", nil)
            pcall(function() e.color = { R = col.R + 0.0, G = col.G + 0.0, B = col.B + 0.0, A = col.A + 0.0 } end)
            out[#out + 1] = e
        end
    end
    return out
end

local function fog_set(e, density, falloff, opacity, start_cm, color)
    local c = e.c
    if not (e.readable and U.valid(c)) then return end
    pcall(function() c:SetFogDensity(density + 0.0) end)
    pcall(function() c:SetFogHeightFalloff(falloff + 0.0) end)
    pcall(function() c:SetFogMaxOpacity(opacity + 0.0) end)
    pcall(function() c:SetStartDistance(start_cm + 0.0) end)
    if color then pcall(function() c:SetFogInscatteringColor(color) end) end
end

local function niagara_at(r, path, spot)
    local lib = StaticFindObject("/Script/Niagara.Default__NiagaraFunctionLibrary")
    local sys = G.asset(path)
    local mec = r.mec
    if not (U.valid(lib) and sys and spot) then return false, "système introuvable" end
    local ok, comp = pcall(function()
        return lib:SpawnSystemAtLocation(mec, sys, spot, { Pitch = 0.0, Yaw = 0.0, Roll = 0.0 }, ONE, true, true, 0, true)
    end)
    if ok and U.valid(comp) then
        undo(r, function()
            if U.valid(comp) then pcall(function() comp:Deactivate() end) end
        end)
        return true
    end
    return false, ok and "aucun composant rendu" or tostring(comp)
end

local function smoke_ball(r, spot, size)
    local mec = r.mec
    local c = add_comp(mec, "/Script/Engine.StaticMeshComponent", true, transform(spot, 0, size))
    if not c then return false, "composant non créé" end
    undo(r, function() drop_comp(mec, c) end)
    pcall(function() c:SetCollisionEnabled(0) end)
    pcall(function() c:SetCastShadow(false) end)
    pcall(function() c:SetMobility(2) end)
    local mesh, mat = G.asset(G.BALL_MESH), G.asset(SMOKE_MAT)
    if not (mesh and mat) then return false, "forme ou matière introuvable" end
    pcall(function() c:SetStaticMesh(mesh) end)
    local ok, mid = pcall(function() return c:CreateDynamicMaterialInstance(0, mat, FName("None")) end)
    if not (ok and U.valid(mid)) then return false, "matière non modifiable" end
    local set = pcall(function()
        mid:SetVectorParameterValue(FName("Color A"), { R = 0.35, G = 0.35, B = 0.37, A = 1.0 })
        mid:SetVectorParameterValue(FName("Color B"), { R = 0.18, G = 0.18, B = 0.2, A = 1.0 })
        mid:SetScalarParameterValue(FName("Opacity"), 0.8)
    end)
    return true, set and "couleurs grises posées" or "couleurs refusées"
end

local function local_fog(r, spot, size)
    local mec = r.mec
    local c = add_comp(mec, "/Script/Engine.LocalFogVolumeComponent", true, transform(spot, 0, size))
    if not c then return false, "composant non créé" end
    undo(r, function() drop_comp(mec, c) end)
    local parts = {}
    parts[#parts + 1] = "étendue " .. yes(pcall(function() c:SetRadialFogExtinction(2.0) end))
    parts[#parts + 1] = "hauteur " .. yes(pcall(function() c:SetHeightFogExtinction(1.0) end))
    parts[#parts + 1] = "couleur " .. yes(pcall(function() c:SetFogAlbedo({ R = 0.6, G = 0.6, B = 0.62, A = 1.0 }) end))
    return true, table.concat(parts, ", ")
end

TESTS[3] = { name = "BROUILLARD", start = function(r)
    local mec = r.mec
    local list = fogs()
    for _, e in ipairs(list) do
        log(r, "brouillard %s (%s) : densité %s, décroissance %s, opacité max %s, début %s cm, couleur %s, %s, %s%s",
            short(e.c), e.owner, tostring(e.density), tostring(e.falloff), tostring(e.opacity), tostring(e.start),
            e.color and string.format("%.2f/%.2f/%.2f", e.color.R, e.color.G, e.color.B) or "?",
            e.visible and "visible" or "invisible", fmt_at(e.at), e.readable and "" or " ; illisible, laissé tel quel")
    end
    if #list == 0 then
        -- none in this level: one is added to the character for the test
        local feet = G.location(mec)
        local c = feet and add_comp(mec, "/Script/Engine.ExponentialHeightFogComponent", true,
                                    transform({ X = feet.X, Y = feet.Y, Z = feet.Z - 100 })) or nil
        if c then
            undo(r, function() drop_comp(mec, c) end)
            list[1] = { c = c, density = 0.02, falloff = 0.2, opacity = 1.0, start = 0.0, readable = true }
        end
        log(r, "aucun brouillard dans le niveau ; brouillard ajouté au personnage : %s", yes(c ~= nil))
    end
    at(r, 1.5, function()
        -- its colour changed only when it was read (else it could not go back)
        for _, e in ipairs(list) do fog_set(e, 0.35, 0.002, 1.0, 0.0, e.color and FOG_GREY or nil) end
        undo(r, function()
            for _, e in ipairs(list) do fog_set(e, e.density, e.falloff, e.opacity, e.start, e.color) end
        end)
        local thick, back = 0, nil
        for _, e in ipairs(list) do
            if e.readable then
                thick = thick + 1
                back = back or tonumber(U.get(e.c, "FogDensity", nil))
            end
        end
        log(r, "3A : %d brouillard(s) épaissi(s) pendant 6 s (densité relue %s)", thick, tostring(back))
        say("3A : BROUILLARD ÉPAIS")
    end)
    at(r, 7.5, function()
        for _, e in ipairs(list) do fog_set(e, e.density, e.falloff, e.opacity, e.start, e.color) end
    end)
    local t = 7.5
    for i, s in ipairs(SMOKES) do
        local letter = string.char(65 + i)               -- B, C, D
        at(r, t, function()
            local ok, why = niagara_at(r, s[2], G.location(mec))
            log(r, "3%s : %s (%s) à vos pieds : %s", letter, s[1], s[2], ok and "créé" or ("non créé : " .. tostring(why)))
            say(string.format("3%s : %s AU SOL", letter, s[1]))
        end)
        at(r, t + 2.5, function()
            local ok, why = niagara_at(r, s[2], ahead(mec, 500, 0, 0))
            log(r, "3%s : %s à 5 m devant vous : %s", letter, s[1], ok and "créé" or ("non créé : " .. tostring(why)))
            say(string.format("3%s : %s À 5 M", letter, s[1]))
        end)
        t = t + 5
    end
    at(r, t, function()
        local ok, why = smoke_ball(r, ahead(mec, 500, -250, 120), 3.0)
        log(r, "3E : boule de fumée (matière des grenades) de 3 m, à 5 m devant, à gauche : %s (%s)", yes(ok), tostring(why))
        -- the engine's local fog is a ball 10 m across at scale 1: at 0.4 it is 4 m across, beside
        -- the smoke ball and not around the player (at 1.5 the player would stand inside it)
        local ok2, why2 = local_fog(r, ahead(mec, 500, 250, 100), 0.4)
        log(r, "3E : volume de brouillard local (échelle 0.4, 4 m de large), à 5 m devant, à droite : %s (%s)", yes(ok2),
            tostring(why2))
        say("3E : BOULE À GAUCHE")
    end)
    at(r, t + 2.6, function() say("3E : VOLUME À DROITE") end)
    return t + 9
end }

-- ---------------------------------------------------------------- 4. the game's sounds
-- The game has no growl, scream or breath of its own: its sounds that might stand in for them
-- (and for an impact, glass, a siren) are played one after the other, 5 m ahead of the player,
-- some of them lower than they are.
local SOUND_GAP = 3.2
local SOUND_ATT = "/Game/Audio/Spatialization/Att_Damage.Att_Damage"
local SOUNDS = {
    { "IMPACT", "/Game/Audio/Files/Effects/DramaticBoom.DramaticBoom" },
    { "SIRÈNE", "/Game/World/MapCommunication/AlarmSound_01.AlarmSound_01" },
    { "SIFFLEMENT", "/Game/Audio/Files/Effects/DeafSound.DeafSound" },
    { "SIFFLEMENT AIGU", "/Game/Audio/Files/Effects/DeafHigh.DeafHigh" },
    { "SOUFFLE GRAVE", "/Game/Audio/Files/Effects/Vent_lol.Vent_lol", 0.6 },
    { "GAINES", "/Game/World/Tasks/Task_Vents/MS_Vents.MS_Vents" },
    { "GRONDEMENT", "/Game/World/Tasks/Task_Machine/MS_EngineMachine.MS_EngineMachine", 0.5 },
    { "TASSE BRISÉE", "/Game/World/Bullet_Travel/MS_BulletImpact_Mug.MS_BulletImpact_Mug" },
    { "MÉTAL", "/Game/World/Bullet_Travel/MS_BulletImpact_Spark.MS_BulletImpact_Spark" },
    { "COUP", "/Game/Character/Audio/MS_Damge_Hit.MS_Damge_Hit" },
    { "CHUTE", "/Game/Character/Audio/MS_Fall.MS_Fall" },
    { "PAS LOURDS", "/Game/Character/Audio/MS_Step_Run.MS_Step_Run", 0.7 },
    { "DÉCHARGE", "/Game/Items/Melee/Rez/MS_Rez.MS_Rez" },
    { "DÉTONATION", "/Game/Audio/Files/Weapons/Heavy_Shot.Heavy_Shot" },
    { "VENT DU HALL", "/Game/Audio/Files/Effects/Wind_tree_01.Wind_tree_01" },
}

local function stop_all(list)
    for _, c in ipairs(list) do
        if U.valid(c) then pcall(function() c:Stop() end) end
    end
end

TESTS[4] = { name = "SONS", start = function(r)
    local data = r.data
    data.comps = {}
    undo(r, function() stop_all(data.comps) end)
    for i, s in ipairs(SOUNDS) do
        at(r, 1.5 + (i - 1) * SOUND_GAP, function()
            stop_all(data.comps)                         -- one at a time: some of them loop
            local c, why = sound_at(s[2], ahead(r.mec, 500, 0, 120), s[3], SOUND_ATT)
            if c then data.comps[#data.comps + 1] = c end
            log(r, "son %d %s : %s, hauteur %.1f, à 5 m devant vous : %s", i, s[1], s[2], s[3] or 1.0,
                c and "joué" or ("non joué : " .. tostring(why)))
            say(string.format("SON %d : %s", i, s[1]))
        end)
    end
    return 1.5 + #SOUNDS * SOUND_GAP + 0.3
end }

-- ---------------------------------------------------------------- 5. alarms, and where things are
-- Every alarm box's siren at once for 5 s, on this machine only (lpr_ev_world.lua's own; the
-- boxes' real state is never written). Before that, the places the files could not all give:
-- alarm boxes and speakers, radios, card doors and their readers, vents, ambient sounds.
local function inventory(r)
    for _, a in ipairs(every_of("AlarmSpeaker_C")) do
        log(r, "haut-parleur %s : %s", short(a), fmt_at(G.location(a)))
    end
    for _, a in ipairs(every_of("Music_Small_C")) do
        log(r, "radio %s : état %d, %s", short(a), U.round(num(U.get(a, "State", 0))), fmt_at(G.location(a)))
    end
    for _, a in ipairs(every_of("Locked_Door_C")) do
        log(r, "porte à carte %s : ouverte %s, %s", short(a), yes(U.get(a, "Open", false) == true), fmt_at(G.location(a)))
    end
    for _, a in ipairs(every_of("Door_Unlocker_C")) do
        local names = {}
        local doors = U.get(a, "Doors", nil)
        pcall(function()
            for i = 1, #doors do names[#names + 1] = short(doors[i]) end
        end)
        log(r, "lecteur de carte %s : état %d, portes %s, %s", short(a), U.round(num(U.get(a, "State", 0))),
            #names > 0 and table.concat(names, " ") or "-", fmt_at(G.location(a)))
    end
    for _, a in ipairs(every_of("Vent_C")) do
        log(r, "ventilation %s : %s", short(a), fmt_at(G.location(a)))
    end
    for _, a in ipairs(every_of("AmbientSound")) do
        local ac = U.get(a, "AudioComponent", nil)
        local snd = U.valid(ac) and U.get(ac, "Sound", nil) or nil
        log(r, "son d'ambiance %s : %s, %s", short(a), short(snd), fmt_at(G.location(a)))
    end
    local rooms = {}
    for _, a in ipairs(every_of("MapSpawn_C")) do
        local s = U.round(num(U.get(a, "Room", 0)))
        rooms[s] = (rooms[s] or 0) + 1
    end
    local parts = {}
    for s = 0, 7 do parts[#parts + 1] = string.format("%d : %d", s, rooms[s] or 0) end
    log(r, "points d'apparition par secteur : %s", table.concat(parts, ", "))
end

TESTS[5] = { name = "ALARMES", start = function(r)
    local boxes = every_of("AlarmButton_C")
    for _, a in ipairs(boxes) do
        local n = 0
        local sp = U.get(a, "Speakers", nil)
        pcall(function() n = #sp end)
        log(r, "boîtier d'alarme %s : secteur %d, état %d, %d haut-parleur(s), %s", short(a), U.round(num(U.get(a, "Sector", 0))),
            U.round(num(U.get(a, "State", 0))), n, fmt_at(G.location(a)))
    end
    inventory(r)
    at(r, 1.5, function()
        undo(r, function()
            for _, a in ipairs(boxes) do W.siren(a, false) end
        end)
        for _, a in ipairs(boxes) do W.siren(a, true) end
        log(r, "%d sirènes déclenchées sur cette machine pendant 5 s", #boxes)
        say(string.format("5 : %d SIRÈNES", #boxes))
    end)
    return 7
end }

-- ---------------------------------------------------------------- 6. the voice and the steps
-- How loud the voice reads, five times a second for 10 s: the character's "Envelope Value"
-- (written from the microphone on the speaker's own machine), its VOIP talker's level, and the
-- two events the game's character gets (its own microphone, a voice it hears). Then 10 s of
-- steps: the character's "Net Step Sound" reaches the host for walking and running, the
-- crouched steps stay on their machine.
local function on_voice_event(source)
    return function(hc, value)
        local v = voice
        if not v then return end
        local mec = hc:get()
        local key = U.valid(mec) and mec:GetAddress() or 0
        local list = v.events[source]
        local e = list[key]
        if not e then
            e = { n = 0, max = 0.0, last = 0.0, name = G.player_name(mec), mine = G.is_local(mec) }
            list[key] = e
        end
        local x = 0.0
        pcall(function() x = value:get() + 0.0 end)
        e.n, e.last = e.n + 1, x
        if x > e.max then e.max = x end
    end
end

local function on_step(hc, speed)
    local v = voice
    if not (v and v.steps) then return end
    local mec = hc:get()
    local s = 0.0
    pcall(function() s = speed:get() + 0.0 end)
    v.steps[#v.steps + 1] = { t = U.now() - v.t0, speed = s, name = G.player_name(mec),
                              stance = U.round(num(U.get(mec, "Net Stance", -1))) }
end

local function voice_sample(r, now)
    local data, mec = r.data, r.mec
    local env = num(U.get(mec, "Envelope Value", 0))
    local env2 = num(U.get(mec, "Envelope Value 2", 0))
    local lvl = nil
    local voip = data.voip
    if U.valid(voip) then pcall(function() lvl = voip:GetVoiceLevel() + 0.0 end) end
    local heard = {}
    for source, list in pairs(voice.events) do
        for _, e in pairs(list) do
            heard[#heard + 1] = string.format("%s %s%s %.4f (%d)", source, e.name, e.mine and " (vous)" or "", e.last, e.n)
        end
    end
    log(r, "%.1f s : enveloppe %.4f (2 : %.4f), niveau voip %s ; évènements : %s", now - data.v0, env, env2,
        lvl and string.format("%.4f", lvl) or "?", #heard > 0 and table.concat(heard, ", ") or "aucun")
    for _, m in ipairs(G.all_mecs()) do
        if not G.is_local(m) then
            local other = U.get(m, "VOIP", nil)
            local l = nil
            if U.valid(other) then pcall(function() l = other:GetVoiceLevel() + 0.0 end) end
            if l and l > 0 then log(r, "  voix entendue de %s : %.4f", G.player_name(m), l) end
        end
    end
    G.notice(string.format("VOIX %.3f  VOIP %.3f", env, lvl or 0), S.COLOR.info)
end

TESTS[6] = { name = "VOIX", start = function(r)
    voice = { events = { micro = {}, ["écoute"] = {} }, t0 = U.now() }
    undo(r, function() voice = nil end)
    local data = r.data
    data.voip = U.get(r.mec, "VOIP", nil)
    log(r, "composant de voix : %s ; parlez 10 s, puis marchez, courez et avancez accroupi 10 s",
        U.valid(data.voip) and short(data.voip) or "absent")
    at(r, 1.5, function()
        data.phase, data.v0, data.next = "voice", U.now(), U.now()
        say("6A : PARLEZ PENDANT 10 S")
    end)
    at(r, 11.5, function()
        local any = false
        for source, list in pairs(voice.events) do
            for _, e in pairs(list) do
                any = true
                log(r, "évènement %s de %s%s : %d fois, au plus %.4f", source, e.name, e.mine and " (vous)" or "", e.n, e.max)
            end
        end
        if not any then log(r, "aucun évènement de voix reçu (ni micro ni écoute)") end
        data.phase = "steps"
        voice.steps, voice.shown, voice.t0 = {}, 0, U.now()
        say("6B : MARCHEZ, COUREZ, ACCROUPI")
    end)
    at(r, 21.5, function()
        data.phase = nil
        log(r, "%d pas reçus en 10 s (les pas accroupis ne devraient pas en faire partie)", #voice.steps)
    end)
    return 22
end, tick = function(r, now)
    local data = r.data
    if not voice then return end
    if data.phase == "voice" and now >= data.next then
        data.next = now + 0.2
        voice_sample(r, now)
    elseif data.phase == "steps" and voice.steps then
        while voice.shown < #voice.steps do
            voice.shown = voice.shown + 1
            local s = voice.steps[voice.shown]
            log(r, "pas à %.1f s : vitesse %.2f, allure %d, %s", s.t, s.speed, s.stance, s.name)
        end
    end
end }

-- ---------------------------------------------------------------- 7. navigation
-- The game asks its sound paths on a flat navigation plane (X and Y of the ship, at -1940):
-- a path from the player to the farthest spawn point of a sector, its points and length, the
-- same asked at the floor's height, and random points reachable within 15 m. The path is
-- drawn with balls seen through the walls (cyan, the end green).
local function nav_lib()
    local n = StaticFindObject("/Script/NavigationSystem.Default__NavigationSystemV1")
    if U.valid(n) then return n end
    return nil
end

-- The path from a to b (only X and Y count, asked at height z, NAV_Z by default): its points as
-- plain tables (nil when there is none) and what the engine says { ms, length, partial, err }.
local function nav_path(mec, a, b, z)
    local info = { ms = 0 }
    local nav = nav_lib()
    if not nav then
        info.err = "système de navigation introuvable"
        return nil, info
    end
    local zz = (z or NAV_Z) + 0.0
    local t0 = os.clock()
    local ok, path = pcall(function()
        return nav:FindPathToLocationSynchronously(mec, { X = a.X + 0.0, Y = a.Y + 0.0, Z = zz },
            { X = b.X + 0.0, Y = b.Y + 0.0, Z = zz }, nil, nil)
    end)
    info.ms = (os.clock() - t0) * 1000
    if not ok then
        info.err = "appel refusé : " .. tostring(path)
        return nil, info
    end
    if not U.valid(path) then
        info.err = "aucun chemin rendu"
        return nil, info
    end
    local pts = {}
    local read = pcall(function()
        local arr = U.get(path, "PathPoints", nil)
        for i = 1, #arr do
            local v = arr[i]
            pts[#pts + 1] = { X = v.X + 0.0, Y = v.Y + 0.0, Z = v.Z + 0.0 }
        end
    end)
    pcall(function() info.length = path:GetPathLength() + 0.0 end)
    pcall(function() info.partial = path:IsPartial() == true end)
    if not read then info.err = "points illisibles" end
    return pts, info
end

-- A random point of the navigation within `radius` cm of a spot, or nil and why.
local function nav_random(mec, origin, radius)
    local nav = nav_lib()
    if not nav then return nil, "système de navigation introuvable" end
    local out = {}
    local ok, found = pcall(function()
        return nav:K2_GetRandomReachablePointInRadius(mec, { X = origin.X + 0.0, Y = origin.Y + 0.0, Z = NAV_Z }, out,
            radius + 0.0, nil, nil)
    end)
    if not ok then return nil, "appel refusé : " .. tostring(found) end
    if not found then return nil, "aucun point rendu" end
    local p = nil
    pcall(function() p = { X = out.X + 0.0, Y = out.Y + 0.0, Z = out.Z + 0.0 } end)
    if p then return p end
    local keys = {}
    for k in pairs(out) do keys[#keys + 1] = tostring(k) end
    return nil, "point illisible (champs : " .. table.concat(keys, " ") .. ")"
end

TESTS[7] = { name = "NAVIGATION", start = function(r)
    local mec = r.mec
    local feet = G.location(mec)
    if not feet then return false end
    local best, bd = nil, -1
    for _, a in ipairs(every_of("MapSpawn_C")) do
        local s = U.round(num(U.get(a, "Room", 0)))
        local p = G.location(a)
        if p and s >= 1 and s <= 7 then
            local d = W.dist2d(p, feet)
            if d > bd then best, bd = { at = p, sector = s, name = short(a) }, d end
        end
    end
    if not best then
        log(r, "aucun point d'apparition de secteur trouvé")
        return false
    end
    log(r, "de vous %s à %s (secteur %d) %s, à %.1f m à vol d'oiseau", fmt_at(feet), best.name, best.sector, fmt_at(best.at), bd / 100)
    local pts, info = nav_path(mec, feet, best.at)
    pts = pts or {}
    local total = 0
    for i, p in ipairs(pts) do
        local step = i > 1 and W.dist2d(pts[i - 1], p) or 0
        total = total + step
        if i <= 80 then log(r, "  point %d : %s, %.1f m depuis le précédent", i, fmt_at(p), step / 100) end
    end
    log(r, "chemin : %d points, %.1f m (moteur : %s m, partiel : %s), calculé en %.1f ms%s", #pts, total / 100,
        info.length and string.format("%.1f", info.length / 100) or "?", yes(info.partial), info.ms,
        info.err and (" ; " .. info.err) or "")
    local pts2, info2 = nav_path(mec, feet, best.at, feet.Z)
    log(r, "même demande à la hauteur du sol (%.0f) : %s", feet.Z, (pts2 and #pts2 > 0)
        and string.format("%d points, %.1f m", #pts2, (info2.length or 0) / 100) or ("aucun chemin : " .. tostring(info2.err)))
    for i = 1, 5 do
        local p, why = nav_random(mec, feet, 1500)
        log(r, "point accessible au hasard %d (15 m autour de vous) : %s", i,
            p and string.format("%s, à %.1f m", fmt_at(p), W.dist2d(p, feet) / 100) or ("aucun : " .. tostring(why)))
    end
    at(r, 1.5, function()
        for i, p in ipairs(pts) do
            local last = i == #pts
            ball(r, { X = p.X, Y = p.Y, Z = feet.Z + 40 }, last and GREEN or CYAN, last and 0.6 or 0.3)
        end
        if #pts > 0 then
            say(string.format("7 : %d POINTS, %.0f M", #pts, total / 100))
        else
            say("7 : PAS DE CHEMIN ICI")
        end
    end)
    return 15
end }

-- ---------------------------------------------------------------- 8. a silhouette walks up
-- A body made on this machine only from what the game has: the players' own model with its walk
-- and run, dressed in the dark red skin and black, 1.3 times as big, two small red lights for
-- eyes. It appears 11 to 19 m away on the navigation (ahead of the player if it can), walks
-- along the path, runs the rest of the way, stops 2 m from the player, raises its arms and
-- goes. The engine moves it at every frame (a projectile movement whose speed the mod points
-- at the next point ten times a second); if that does not move it, the mod puts it forward
-- itself. Without navigation (the lobby) it comes in a straight line from 15 m ahead.
local BODY = {
    MESH = "/Game/Character/Astronaut/Astronaut.Astronaut",
    WALK = "/Game/Character/Astronaut/Animations/Body/Locomotion/AS_body_Walk_F.AS_body_Walk_F",
    RUN = "/Game/Character/Astronaut/Animations/Body/Locomotion/AS_Body_Run_F.AS_Body_Run_F",
    ARMS = "/Game/Character/Astronaut/Animations/Body/Locomotion/As_Body_HandsUp.As_Body_HandsUp",
    SKIN = { { "Body", "/Game/Skins/Dark/Body/M_Skin_Dark_Body_Red.M_Skin_Dark_Body_Red" },
             { "Arms", "/Game/Skins/Dark/Body/M_Skin_Dark_Arms_Red.M_Skin_Dark_Arms_Red" },
             { "Helmet", "/Game/Skins/Dark/Body/M_Dark_Helmet_Red.M_Dark_Helmet_Red" } },
    BLACK = { "Metal", "Visor", "Charm", "PatchRound", "PatchSquare" },
    BASIC = "/Game/Other/Shaders/Materials/Mat_Basic.Mat_Basic",
    GHOST = "/Game/Character/Ghost/Astronaut_Ghost_Default.Astronaut_Ghost_Default",
    GHOST_RED = "/Game/Skins/Default/Ghost/M_Skin_Default_Ghost_Red.M_Skin_Default_Ghost_Red",
    STEP_WALK = "/Game/Character/Audio/MS_Step_Walk.MS_Step_Walk",
    STEP_RUN = "/Game/Character/Audio/MS_Step_Run.MS_Step_Run",
    ATT_STEP = "/Game/Audio/Spatialization/Att_Step.Att_Step",
    SCALE = 1.3, WALK_SPEED = 170, RUN_SPEED = 520, STOP_AT = 220,
    EYE = { X = 16.0, Y = 6.5, Z = 158.0 },          -- cm, before the scale: ahead, apart, up
}

-- How the game sets the body inside its own actors (its turn and height): read from the
-- player's character first (the silhouette stands where a character's position is, at its
-- feet, so the character's own body says how high to put it), else from the tutorial room's
-- dummy (whose root may not be at its feet); both are written to the journal.
local function body_offset(r)
    local found = {}
    local function read(skm, label)
        if not U.valid(skm) then return end
        pcall(function()
            local rr, rl = U.get(skm, "RelativeRotation", nil), U.get(skm, "RelativeLocation", nil)
            found[#found + 1] = { yaw = rr.Yaw + 0.0, z = rl.Z + 0.0, label = label, parent = short(skm:GetAttachParent()) }
        end)
    end
    read(U.get(r.mec, "SkM Body", nil), "votre personnage")
    local dummy = every_of("Tuto_Mannequin_C")[1]
    if dummy then read(U.get(dummy, "SkM Body", nil), "mannequin " .. short(dummy)) end
    for _, f in ipairs(found) do
        log(r, "corps du jeu (%s) : rotation %.1f°, hauteur %.1f cm, rattaché à %s", f.label, f.yaw, f.z, f.parent)
    end
    if found[1] then return found[1].yaw, found[1].z, found[1].label end
    return -90.0, 0.0, "valeur par défaut"
end

local function spawn_actor(mec, spot, yaw)
    local cls = StaticFindObject("/Script/Engine.Actor")
    statics = (U.valid(statics) and statics) or StaticFindObject("/Script/Engine.Default__GameplayStatics")
    if not (U.valid(cls) and U.valid(statics)) then return nil end
    local t = transform(spot, yaw, 1.0)
    local ok, actor = pcall(function()
        local made = statics:BeginDeferredActorSpawnFromClass(mec, cls, t, 1, nil, 1)
        if not U.valid(made) then return nil end
        local done = statics:FinishSpawningActor(made, t, 1)
        if U.valid(done) then return done end
        return made
    end)
    if ok and U.valid(actor) then return actor end
    return nil
end

local function play(b, path, loop, rate)
    local skel = b.skel
    local anim = G.asset(path)
    if not (U.valid(skel) and anim) then return false end
    pcall(function() skel:PlayAnimation(anim, loop) end)
    pcall(function() skel:SetPlayRate(rate + 0.0) end)
    local on = false
    pcall(function() on = skel:IsPlaying() == true end)
    return on
end

local function dress(b)
    local skel = b.skel
    local done = {}
    for _, pair in ipairs(BODY.SKIN) do
        local mat = G.asset(pair[2])
        local ok = mat ~= nil and pcall(function() skel:SetMaterialByName(FName(pair[1]), mat) end)
        done[#done + 1] = pair[1] .. " " .. yes(ok)
    end
    local basic = G.asset(BODY.BASIC)
    for _, slot in ipairs(BODY.BLACK) do
        local idx = -1
        pcall(function() idx = U.round(num(skel:GetMaterialIndex(FName(slot)))) end)
        local ok = false
        if basic and idx >= 0 then
            ok = pcall(function()
                local mid = skel:CreateDynamicMaterialInstance(idx, basic, FName("None"))
                local glow = slot == "Visor" and 0.35 or 0.0
                mid:SetVectorParameterValue(FName("Color"), { R = 0.01, G = 0.01, B = 0.012, A = 1.0 })
                mid:SetVectorParameterValue(FName("eColor"), { R = glow, G = 0.0, B = 0.0, A = 1.0 })
                mid:SetScalarParameterValue(FName("eBoost"), slot == "Visor" and 2.0 or 0.0)
            end)
        end
        done[#done + 1] = string.format("%s (n° %d) %s", slot, idx, yes(ok))
    end
    b.report[#b.report + 1] = "matières : " .. table.concat(done, ", ")
end

local function eyes(b)
    local actor = b.actor
    local shapes, lamps = 0, 0
    local mesh, glow = G.asset(G.BALL_MESH), G.asset(G.ORB_MATERIAL)
    for _, side in ipairs({ -1, 1 }) do
        local spot = { X = BODY.EYE.X, Y = BODY.EYE.Y * side, Z = BODY.EYE.Z }
        local e = add_comp(actor, "/Script/Engine.StaticMeshComponent", false,
            { Rotation = IDENTITY, Translation = spot, Scale3D = { X = 0.035, Y = 0.035, Z = 0.035 } })
        if e then
            pcall(function() e:SetCollisionEnabled(0) end)
            pcall(function() e:SetCastShadow(false) end)
            if mesh then pcall(function() e:SetStaticMesh(mesh) end) end
            if glow then pcall(function() e:SetMaterial(0, glow) end) end
            shapes = shapes + 1
        end
        local l = add_comp(actor, "/Script/Engine.PointLightComponent", false,
            { Rotation = IDENTITY, Translation = { X = spot.X + 6.0, Y = spot.Y, Z = spot.Z }, Scale3D = ONE })
        if l then
            pcall(function() l:SetAttenuationRadius(90.0) end)
            pcall(function() l:SetIntensity(900.0) end)
            pcall(function() l:SetLightColor({ R = 1.0, G = 0.02, B = 0.01, A = 1.0 }, true) end)
            lamps = lamps + 1
        end
    end
    b.report[#b.report + 1] = string.format("yeux : %d boules rouges, %d lumières rouges", shapes, lamps)
end

local function mover(b)
    local pm = add_comp(b.actor, "/Script/Engine.ProjectileMovementComponent", false, transform(ORIGIN))
    if not pm then
        b.report[#b.report + 1] = "mouvement : composant non créé (position posée par le mod)"
        return nil
    end
    local root = nil
    pcall(function() root = b.actor:K2_GetRootComponent() end)
    local parts = {}
    parts[#parts + 1] = "gravité " .. yes(U.set(pm, "ProjectileGravityScale", 0.0))
    parts[#parts + 1] = "orientation " .. yes(U.set(pm, "bRotationFollowsVelocity", true))
    parts[#parts + 1] = "vitesse libre " .. yes(U.set(pm, "InitialSpeed", 0.0) and U.set(pm, "MaxSpeed", 0.0))
    parts[#parts + 1] = "rattaché " .. yes(U.valid(root) and pcall(function() pm:SetUpdatedComponent(root) end))
    b.report[#b.report + 1] = "mouvement : composant créé (" .. table.concat(parts, ", ") .. ")"
    return pm
end

local function build_body(r, spot, yaw)
    local mec = r.mec
    local actor = spawn_actor(mec, spot, yaw)
    if not actor then return nil, "acteur non créé" end
    local b = { actor = actor, report = {} }
    local report = b.report
    undo(r, function()
        if U.valid(actor) then pcall(function() actor:K2_DestroyActor() end) end
    end)
    -- the first scene component becomes the root: given the spot itself (it has no parent)
    local root = add_comp(actor, "/Script/Engine.SceneComponent", false, transform(spot, yaw, 1.0))
    if root then pcall(function() root:SetMobility(2) end) end
    report[#report + 1] = "racine " .. yes(root ~= nil)
    pcall(function() actor:K2_SetActorLocation({ X = spot.X + 0.0, Y = spot.Y + 0.0, Z = spot.Z + 0.0 }, false, {}, true) end)
    pcall(function() actor:K2_SetActorRotation({ Pitch = 0.0, Yaw = yaw + 0.0, Roll = 0.0 }, true) end)
    local off_yaw, off_z, from = body_offset(r)
    report[#report + 1] = string.format("corps tourné de %.0f° et monté de %.0f cm (%s)", off_yaw, off_z, from)
    local skel = add_comp(actor, "/Script/Engine.SkeletalMeshComponent", false,
        { Rotation = quat_yaw(off_yaw), Translation = { X = 0.0, Y = 0.0, Z = off_z }, Scale3D = ONE })
    local mesh = G.asset(BODY.MESH)
    local how = nil
    if skel and mesh then
        pcall(function() skel:SetCollisionEnabled(0) end)
        if pcall(function() skel:SetSkeletalMeshAsset(mesh) end) then
            how = "SetSkeletalMeshAsset"
        elseif pcall(function() skel:SetSkinnedAssetAndUpdate(mesh, true) end) then
            how = "SetSkinnedAssetAndUpdate"
        end
    end
    report[#report + 1] = "maillage du joueur : " .. (how or (skel and "refusé" or "composant non créé"))
    if how then
        b.skel = skel
        dress(b)
        report[#report + 1] = "animation de marche : " .. (play(b, BODY.WALK, true, 0.9) and "jouée" or "à l'arrêt")
    else
        if skel then drop_comp(actor, skel) end
        -- the ghost's still shape instead, with its red flame: at least the way it moves is seen
        local g = add_comp(actor, "/Script/Engine.StaticMeshComponent", false, transform(ORIGIN))
        local gm, gr = G.asset(BODY.GHOST), G.asset(BODY.GHOST_RED)
        if g then
            pcall(function() g:SetCollisionEnabled(0) end)
            if gm then pcall(function() g:SetStaticMesh(gm) end) end
            if gr then pcall(function() g:SetMaterial(0, gr) end) end
        end
        report[#report + 1] = "silhouette de repli (fantôme) : " .. yes(g ~= nil and gm ~= nil)
    end
    eyes(b)
    report[#report + 1] = "taille x" .. BODY.SCALE .. " : " .. yes(pcall(function()
        actor:SetActorScale3D({ X = BODY.SCALE, Y = BODY.SCALE, Z = BODY.SCALE })
    end))
    b.pm = mover(b)
    return b
end

-- The way: from a point of the navigation 11 to 19 m away (the one most ahead of the player)
-- to the player; the points are put at the floor's height. Without navigation, a straight line.
local function body_path(r)
    local mec = r.mec
    local feet = G.location(mec)
    if not feet then return nil end
    local yaw = math.rad((view(mec)))
    local fx, fy = math.cos(yaw), math.sin(yaw)
    local best, score = nil, -math.huge
    for _ = 1, 16 do
        local p = nav_random(mec, feet, 1900)
        if p then
            local dx, dy = p.X - feet.X, p.Y - feet.Y
            local d = math.sqrt(dx * dx + dy * dy)
            if d >= 1100 and d <= 1900 then
                local s = (dx * fx + dy * fy) / d
                if s > score then best, score = p, s end
            end
        end
    end
    if best then
        local pts, info = nav_path(mec, best, feet)
        if pts and #pts >= 2 then
            for _, p in ipairs(pts) do p.Z = feet.Z end
            return pts, "navigation", info
        end
    end
    return { { X = feet.X + fx * 1500, Y = feet.Y + fy * 1500, Z = feet.Z }, { X = feet.X, Y = feet.Y, Z = feet.Z } },
           "ligne droite (pas de navigation ici)", nil
end

local function body_arrive(r, b, now)
    b.done = true
    if b.pm then
        local pm = b.pm
        pcall(function() pm:StopMovementImmediately() end)
        U.set(pm, "Velocity", { X = 0.0, Y = 0.0, Z = 0.0 })
    end
    local up = play(b, BODY.ARMS, false, 0.8)
    local me, pos = G.location(r.mec), G.location(b.actor)
    local d = (me and pos) and W.dist2d(me, pos) or 0
    log(r, "arrivée à %.0f cm de vous après %.1f s et %.1f m ; bras levés : %s", d, now - b.t0, b.moved / 100, yes(up))
    say("8 : ARRIVÉE")
    local actor = b.actor
    at(r, now - r.started + 2.5, function()
        if U.valid(actor) then pcall(function() actor:K2_DestroyActor() end) end
        log(r, "silhouette retirée")
    end)
    r.ends = now + 4
end

local function body_tick(r, now)
    local b = r.data.body
    if not b or b.done then return end
    local actor = b.actor
    local pos = U.valid(actor) and G.location(actor) or nil
    local me = G.location(r.mec)
    if not (pos and me) then return end
    local dt = math.min(math.max(now - b.last, 0.0), 0.25)
    b.last = now
    b.moved = b.moved + W.dist2d(pos, b.prev)
    b.prev = pos
    if W.dist2d(pos, me) <= BODY.STOP_AT then return body_arrive(r, b, now) end
    -- the last point is wherever the player stands now
    local tgt = b.i >= #b.path and me or b.path[b.i]
    local dx, dy = tgt.X - pos.X, tgt.Y - pos.Y
    local d = math.sqrt(dx * dx + dy * dy)
    if d < 45 and b.i < #b.path then
        b.i = b.i + 1
        tgt = b.i >= #b.path and me or b.path[b.i]
        dx, dy = tgt.X - pos.X, tgt.Y - pos.Y
        d = math.sqrt(dx * dx + dy * dy)
    end
    if d < 1 then return end
    if b.phase == "walk" and (now - b.t0 >= 6 or b.moved >= b.length * 0.4) then
        b.phase = "run"
        log(r, "course à %.1f s (%.1f m faits) ; animation : %s", now - b.t0, b.moved / 100,
            play(b, BODY.RUN, true, 0.85) and "jouée" or "à l'arrêt")
    end
    local speed = b.phase == "run" and BODY.RUN_SPEED or BODY.WALK_SPEED
    if b.pm and not b.teleport then
        U.set(b.pm, "Velocity", { X = dx / d * speed, Y = dy / d * speed, Z = 0.0 })
    else
        local step = math.min(speed * dt, d)
        local nx, ny = pos.X + dx / d * step, pos.Y + dy / d * step
        pcall(function() actor:K2_SetActorLocation({ X = nx, Y = ny, Z = pos.Z }, false, {}, true) end)
        pcall(function() actor:K2_SetActorRotation({ Pitch = 0.0, Yaw = math.deg(math.atan(dy, dx)), Roll = 0.0 }, true) end)
    end
    if now >= b.next_log then
        local measured = W.dist2d(pos, b.log_pos) / math.max(now - b.log_t, 0.01)
        log(r, "%.1f s : %s %s, voulue %d cm/s, mesurée %.0f cm/s, point %d/%d, à %.1f m de vous, %s", now - b.t0,
            b.phase == "run" and "course" or "marche", (b.pm and not b.teleport) and "(moteur)" or "(mod)", speed, measured,
            b.i, #b.path, W.dist2d(pos, me) / 100, fmt_at(pos))
        if b.pm and not b.teleport and now - b.t0 >= 1.5 and measured < speed * 0.25 then
            b.teleport = true
            U.set(b.pm, "Velocity", { X = 0.0, Y = 0.0, Z = 0.0 })
            log(r, "le composant de mouvement ne fait pas avancer le corps : le mod le pose lui-même dix fois par seconde")
        end
        b.log_pos, b.log_t, b.next_log = pos, now, now + 1
    end
    if now >= b.next_step then
        b.next_step = now + (b.phase == "run" and 0.32 or 0.55)
        local c, why = sound_at(b.phase == "run" and BODY.STEP_RUN or BODY.STEP_WALK, pos, 0.8, BODY.ATT_STEP)
        if not b.step_told then
            b.step_told = true
            log(r, "bruit de pas à sa position : %s", c and "joué" or ("non joué : " .. tostring(why)))
        end
    end
end

TESTS[8] = { name = "SILHOUETTE", start = function(r)
    local pts, how, info = body_path(r)
    if not pts then return false end
    local len = 0
    for i = 2, #pts do len = len + W.dist2d(pts[i - 1], pts[i]) end
    log(r, "trajet : %s, %d points, %.1f m%s", how, #pts, len / 100,
        info and string.format(" (moteur : %.1f m, partiel %s)", (info.length or 0) / 100, yes(info.partial)) or "")
    local spot = pts[1]
    local yaw0 = math.deg(math.atan(pts[2].Y - spot.Y, pts[2].X - spot.X))
    local b, why = build_body(r, spot, yaw0)
    if not b then
        log(r, "silhouette impossible : %s", tostring(why))
        return false
    end
    for _, line in ipairs(b.report) do log(r, "%s", line) end
    local now = U.now()
    b.path, b.i, b.length, b.moved, b.phase = pts, 2, len, 0, "walk"
    b.t0, b.last, b.prev = now, now, spot
    b.log_pos, b.log_t, b.next_log, b.next_step = spot, now, now + 1, now + 0.5
    r.data.body = b
    at(r, 1.5, function() say("8 : SILHOUETTE EN APPROCHE") end)
    return 40
end, tick = body_tick }

-- ---------------------------------------------------------------- 9. the big hall
-- Every static mesh within 20 m of the player (its mesh, actor, place, size, material), the big
-- windows of the whole map wherever the player stands, and the meshes near the player whose
-- names speak of glass hidden for 5 s (the players should still be stopped by the walls, which
-- are other, unseen meshes).
local GLASS_WORDS = { "window", "glass", "vitre", "verre", "verri" }

TESTS[9] = { name = "GRANDE SALLE", start = function(r)
    local feet = G.location(r.mec)
    if not feet then return false end
    local list = meshes()
    local near = {}
    for _, e in ipairs(list) do
        local d = U.dist(e.at, feet)
        if d > NEAR and mesh_of(e):lower():find("merged", 1, true) then
            -- a room's merged mesh is placed far from what it shows: what it covers counts
            d = box_dist(feet, bounds(e))
        end
        if d <= NEAR and U.valid(e.c) then
            e.d = d
            near[#near + 1] = e
        end
    end
    table.sort(near, function(a, b) return a.d < b.d end)
    log(r, "%d maillages à moins de %d m (sur %d) ; vous êtes en %s, regard %.0f°", #near, NEAR / 100, #list, fmt_at(feet), (view(r.mec)))
    local glass = {}
    for i, e in ipairs(near) do
        local mesh, owner = mesh_of(e), short(owner_of(e.c))
        local mat = "-"
        pcall(function() mat = short(e.c:GetMaterial(0)) end)
        local _, extent = bounds(e)
        if i <= 250 then
            log(r, "  %.1f m : %s, acteur %s (%s), matière %s, %s, taille %s, %s", e.d / 100, mesh, owner, short(e.c), mat,
                fmt_at(e.at), fmt_size(extent), visible(e.c) and "visible" or "caché")
        end
        local text = (mesh .. " " .. owner .. " " .. mat):lower()
        for _, w in ipairs(GLASS_WORDS) do
            if text:find(w, 1, true) then
                glass[#glass + 1] = e
                break
            end
        end
    end
    -- the windows of the whole level, the largest first (by what they cover: the mesh's own size
    -- is not known, so its scale alone would not say which is the big one)
    local windows = {}
    for _, e in ipairs(list) do
        if mesh_of(e):lower():find("window", 1, true) and U.valid(e.c) then
            local _, x = bounds(e)
            e.span = x and math.max(x.X, x.Y, x.Z) or 0
            windows[#windows + 1] = e
        end
    end
    table.sort(windows, function(a, b) return a.span > b.span end)
    for i = 1, math.min(#windows, 15) do
        local e = windows[i]
        local center, extent = bounds(e)
        log(r, "vitre %d : %s, acteur %s, centre %s, taille %s, %s, à %.0f m de vous", i, mesh_of(e), full(owner_of(e.c)),
            fmt_at(center), fmt_size(extent), visible(e.c) and "visible" or "cachée", U.dist(center or e.at, feet) / 100)
    end
    log(r, "%d vitres (maillages « window ») dans le niveau ; %d maillages de verre près de vous", #windows, #glass)
    local hidden = {}
    local function show_again()
        for _, c in ipairs(hidden) do
            if U.valid(c) then pcall(function() c:SetVisibility(true, false) end) end
        end
        hidden = {}
    end
    undo(r, show_again)
    at(r, 1.5, function()
        for _, e in ipairs(glass) do
            local c = e.c
            -- only what is seen now, and so shown again as it was: a mesh already unseen (its own
            -- flag off, or hidden in game, which IsVisible also answers) is left alone
            local read, seen_now = false, false
            if U.valid(c) then read, seen_now = pcall(function() return c:IsVisible() == true end) end
            if read and seen_now then
                hidden[#hidden + 1] = c
                pcall(function() c:SetVisibility(false, false) end)
                log(r, "caché 5 s : %s (%s) %s", mesh_of(e), short(owner_of(c)), fmt_at(e.at))
            end
        end
        say(#hidden > 0 and string.format("9 : %d VITRES CACHÉES 5 S", #hidden) or "9 : AUCUNE VITRE PRÈS DE VOUS")
    end)
    at(r, 6.5, function()
        if #hidden > 0 then say("9 : VITRES REMISES") end
        show_again()
    end)
    return 8
end }

-- ---------------------------------------------------------------- setting up
-- The test to start with from the hidden line's text: "oui" (or on, true, yes) is the first, a
-- number is that test; anything else (non, 0...) means off.
function P.start_index(raw)
    local v = tostring(raw or ""):lower():gsub("%s", "")
    local n = tonumber(v)
    if n then
        if n < 1 then return nil end
        return math.min(math.floor(n), #TESTS)
    end
    if v == "oui" or v == "on" or v == "true" or v == "yes" then return 1 end
    return nil
end

-- raw: the hidden line's text (C.hidden("probe")); role: lpr_client's Cl.role. Does nothing
-- unless the line says so. UE4SS cannot change a key once registered: every key the power key
-- may be is registered, and only the one chosen in the LPROLES tab runs a test.
function P.install(raw, role)
    local first = P.start_index(raw)
    if not first then return false end
    cursor, role_of = first, role
    for _, name in ipairs(C.FREE_KEYS) do
        local code = Key[C.KEY_NAME[name] or name]
        if code then
            local ok, err = U.on_key(code, "sonde " .. name, function()
                if C.get("power_key") == name then press() end
            end)
            if not ok then log(nil, "touche %s non enregistrée (%s)", name, tostring(err)) end
        end
    end
    U.hook(G.PATH_MEC .. ":BndEvt__Mec_AudioCapture_K2Node_ComponentBoundEvent_0_OnSynthEnvelopeValue__DelegateSignature",
        on_voice_event("micro"))
    U.hook(G.PATH_MEC .. ":BndEvt__Mec_EnvelopeFollowerListener_K2Node_ComponentBoundEvent_1_OnEnvelopeFollowerUpdate__DelegateSignature",
        on_voice_event("écoute"))
    U.hook(G.PATH_MEC .. ":Net Step Sound", on_step)
    U.every_tick("sonde", tick)
    local names = {}
    for i, t in ipairs(TESTS) do names[#names + 1] = i .. " " .. t.name end
    log(nil, "active (ligne probe de config.txt) : la touche du pouvoir lance le test suivant, ou arrête celui en cours ; %s ; premier : %d",
        table.concat(names, ", "), cursor)
    return true
end

return P
