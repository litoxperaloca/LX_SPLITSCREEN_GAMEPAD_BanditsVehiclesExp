--[[
    LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp - trazos de los disparos en la pantalla de cada jugador.

    Bandits guarda cada trazo en puntos de pantalla, calculados con la camara que este puesta en ese momento y el zoom
    del jugador 1: en pantalla dividida salen en la mitad equivocada. Aca se guarda el lugar del mundo y se dibuja en
    la parte de cada jugador que este cerca, con su camara y su zoom, sin pasarse a la de al lado. El dibujo es el mismo.
    Con un solo jugador no se toca nada.
]]

require "LXBV_Core"

local T = {}
LXBV.Tracers = T
T.list = {}

local floor, cos, sin, rad = math.floor, math.cos, math.sin, math.rad
local SPREAD = { [1] = { 0 }, [5] = { -1.7, -1.3, 0, 1.4, 1.7 } } -- las mismas cantidades que dibuja Bandits
local TICKS, LENGTH, HEIGHT, NEAR = 12, 600, 85, 70

local original

-- Con un jugador dibuja Bandits; con Project Viewpoint en 3D, Bandits Vehicles.
local function notOurs() return getNumActivePlayers() < 2 or (_G.BV_IsViewpoint3DActive and _G.BV_IsViewpoint3DActive()) end

function T.add(oid, x, y, z, dir, projectiles)
    if notOurs() then return original.Add(oid, x, y, z, dir, projectiles) end
    local base = dir + ZombRandFloat(0, 0.3) - 0.3
    for _, offset in ipairs(SPREAD[projectiles] or {}) do
        local a = rad(base + offset)
        T.list[#T.list + 1] = { oid = oid, x = x, y = y, z = z, dx = cos(a) - sin(a), dy = (cos(a) + sin(a)) / 2, tick = 0 }
    end
end

function T.stop(oid)
    for i = #T.list, 1, -1 do
        if T.list[i].oid == oid then table.remove(T.list, i) end
    end
    return original.Stop(oid)
end

-- El pedazo del segmento que cae adentro del rectangulo, o nil.
function T.clip(x1, y1, x2, y2, left, top, right, bottom)
    local from, to, dx, dy = 0, 1, x2 - x1, y2 - y1
    local function edge(p, q)
        if p == 0 then return q >= 0 end
        local r = q / p
        if p < 0 then
            if r > to then return false end
            if r > from then from = r end
        else
            if r < from then return false end
            if r < to then to = r end
        end
        return true
    end
    if edge(-dx, x1 - left) and edge(dx, right - x1) and edge(-dy, y1 - top) and edge(dy, bottom - y1) then
        return x1 + from * dx, y1 + from * dy, x1 + to * dx, y1 + to * dy
    end
    return nil
end

local function drawFor(num, player, shot, renderer)
    local dx, dy = player:getX() - shot.x, player:getY() - shot.y
    if dx * dx + dy * dy > NEAR * NEAR then return end
    local zoom = getCore():getZoom(num)
    local stepX, stepY = floor(LENGTH / zoom * shot.dx), floor(LENGTH / zoom * shot.dy)
    local x1 = isoToScreenX(num, shot.x, shot.y, shot.z) + shot.tick * stepX / zoom
    local y1 = isoToScreenY(num, shot.x, shot.y, shot.z) + shot.tick * stepY / zoom - HEIGHT / zoom
    local left, top = getPlayerScreenLeft(num), getPlayerScreenTop(num)
    local a, b, c, d = T.clip(x1, y1, x1 + stepX, y1 + stepY - ZombRandFloat(-10, 10) / zoom,
        left, top, left + getPlayerScreenWidth(num), top + getPlayerScreenHeight(num))
    if a then renderer:renderline(BanditProjectile.tex, a, b, c, d, 1, 1, 0.72, 0.14) end
end

function T.draw()
    if #T.list == 0 or not isIngameState() then return end
    local renderer, people = getRenderer(), LXBV.people()
    for i = #T.list, 1, -1 do
        local shot = T.list[i]
        for _, p in ipairs(people) do drawFor(p:getPlayerNum(), p, shot, renderer) end
        shot.tick = shot.tick + 1
        if shot.tick >= TICKS then table.remove(T.list, i) end
    end
end

-- Si otro mod ya dibuja los trazos para cada jugador (perPlayer), no se pisa.
function T.install()
    if original or not BanditProjectile or not BanditProjectile.Add or BanditProjectile.perPlayer then return end
    original = { Add = BanditProjectile.Add, Stop = BanditProjectile.Stop or function() end }
    BanditProjectile.Add, BanditProjectile.Stop, BanditProjectile.perPlayer = T.add, T.stop, true
    Events.OnPreUIDraw.Add(T.draw)
end

Events.OnGameStart.Add(T.install)
