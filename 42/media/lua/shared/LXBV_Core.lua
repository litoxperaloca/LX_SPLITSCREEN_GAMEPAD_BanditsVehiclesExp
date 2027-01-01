--[[
    LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp - nucleo (global LXBV)

    Los archivos de este mod que viven en la MISMA ruta que uno de Bandits Vehicles leen el ORIGINAL instalado, le
    aplican reemplazos literales verificados y lo ejecutan en memoria (LXBV_Patch). Nada del autor se redistribuye ni
    se pisa en disco. La parte Java (rutas, mapas cargados y jugador de turno) esta en java-src.

    El original supone un solo jugador en la PC: getSpecificPlayer(0), o "el numero en linea", que en una partida propia
    es 1 para todos. Aca estan las respuestas para varios. En linea todo queda como en el original.
]]

LXBV = LXBV or {}

require("LXBV_Patch").install(LXBV, require("LXBV_Target"), "LoadPatched")

local sqrt, max = math.sqrt, math.max

LXBV.options = LXBV.options or { log = false }

-- =====================================================================
-- Quien es quien
-- =====================================================================

local function online() return isClient() == true or isServer() == true end
LXBV.online = online

-- Sin esto las rutas, los bordes y las reapariciones siguen siendo las del jugador 1.
function LXBV.javaLoaded() return type(lxbv_isLoaded) == "function" end

-- Jugadores de esta PC que estan vivos, en orden.
function LXBV.people()
    local list = {}
    for num = 0, 3 do
        local p = getSpecificPlayer(num)
        if p and not p:isDead() then list[#list + 1] = p end
    end
    return list
end

local function away(p, x, y)
    local dx, dy = p:getX() - x, p:getY() - y
    return sqrt(dx * dx + dy * dy)
end

-- El vivo mas cercano a ese punto y a cuanto esta. Sin punto, el primero.
function LXBV.nearest(x, y)
    local best, least = nil, nil
    for _, p in ipairs(LXBV.people()) do
        if not x or not y then return p, 0 end
        local d = away(p, x, y)
        if not least or d < least then best, least = p, d end
    end
    return best, least
end

-- Con quien se mide si un auto esta por salir del mapa.
function LXBV.beside(veh, first)
    if online() then return first end
    return LXBV.nearest(veh:getX(), veh:getY()) or first
end

-- =====================================================================
-- A quien persiguen
-- =====================================================================

local SWITCH = 0.7 -- dejan al que siguen solo por otro que este bastante mas cerca
local REACH = 175  -- la distancia a la que el original ve jugadores

-- Las mismas condiciones con las que el original elige a un jugador.
local function fairGame(p)
    return not p:isDead() and not p:isGhostMode() and not p:isInvisible()
end

-- found: el que eligio el original (el mas cercano). before: al que venian siguiendo.
function LXBV.keepTarget(found, before, veh)
    if not found or not before or found == before or online() then return found end
    if not instanceof(found, "IsoPlayer") or not instanceof(before, "IsoPlayer") or not fairGame(before) then return found end
    local x, y = veh:getX(), veh:getY()
    local was = away(before, x, y)
    if was > REACH or away(found, x, y) < was * SWITCH then return found end
    return before
end

-- Lo mismo para un auto que persigue fuera del mapa. Una patrulla no sigue a nadie: le importa quien tiene mas cerca.
function LXBV.keepPursued(found, entry)
    if not found or entry.isPatrol or online() then return found end
    local before = entry.lxPlayer and getSpecificPlayer(entry.lxPlayer) or nil
    local x, y = entry.lastX or 0, entry.lastY or 0
    if before and before ~= found and fairGame(before) and away(found, x, y) >= away(before, x, y) * SWITCH then
        found = before
    end
    entry.lxPlayer = found:getPlayerNum()
    return found
end

-- El rastro que siguen los autos: el de todos los que manejan o van en un auto.
function LXBV.recordTrails()
    if online() then return false end
    for _, p in ipairs(LXBV.people()) do
        if p:getVehicle() then _G.BV_RecordPlayerTrail(p) end
    end
    return true
end

-- Clave de la ruta de un jugador. Java usa la misma cuenta (Hooks.routeKey).
function LXBV.routeKey(player, key)
    if online() or not instanceof(player, "IsoPlayer") then return key end
    local num = player:getPlayerNum()
    return getSpecificPlayer(num) == player and num or 1000 + key
end

-- =====================================================================
-- Espera entre eventos
-- =====================================================================

local TOGETHER = 150 -- a esta distancia el evento de uno es el evento de los dos

-- El jugador 1 conserva la clave del original: una partida empezada sigue igual.
function LXBV.cooldownKey(player, key)
    local num = not online() and player:getPlayerNum() or 0
    return num > 0 and key .. "_" .. num or key
end

function LXBV.coolDown(list, player, key, untilHours)
    list[key] = untilHours
    if online() then return end
    local base = string.gsub(key, "_%d+$", "")
    for _, p in ipairs(LXBV.people()) do
        if p ~= player and away(p, player:getX(), player:getY()) <= TOGETHER then
            local other = LXBV.cooldownKey(p, base)
            list[other] = max(list[other] or 0, untilHours)
        end
    end
end

-- El registro del original viene encendido en las opciones de la partida: hace falta pedirlo tambien en las del mod.
-- Un servidor dedicado no tiene opciones de mod: ahi manda la partida, como en el original.
function LXBV.verbose() return isServer() == true or LXBV.options.log == true end

-- =====================================================================
-- Menu de pruebas (solo en modo debug)
-- =====================================================================

function LXBV.text(name) return getText("UI_LXBV_" .. name) end

-- Con mando, la casilla elegida es la de al lado: el auto aparecia encima del jugador. Va adelante, al aire libre.
function LXBV.menuSquare(num, square)
    local pad = JoypadState and JoypadState.players[num + 1]
    local player = getSpecificPlayer(num)
    if not pad or not player then return square end
    local dir = player:getForwardDirection()
    for steps = 16, 8, -2 do
        local ahead = getCell():getGridSquare(player:getX() + dir:getX() * steps, player:getY() + dir:getY() * steps, 0)
        if ahead and ahead:isOutside() then return ahead end
    end
    return square
end
