--[[
    LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp - opciones (Menu principal -> Opciones -> MODS) y aviso si falta la parte Java.
]]

require "LXBV_Core"

require("LXBV_Notice").register(function()
    if LXBV.javaLoaded() then return {} end
    return { LXBV.text("no_java") }
end)

if not PZAPI or not PZAPI.ModOptions then return end

local opts = PZAPI.ModOptions:create("LXBanditsVehicles", LXBV.text("name"))
if not LXBV.javaLoaded() then opts:addDescription(LXBV.text("no_java")) end
opts:addDescription(LXBV.text("desc"))
local log = opts:addTickBox("log", LXBV.text("log"), false, LXBV.text("log_tip"))

opts.apply = function() LXBV.options.log = log:getValue() == true end

-- PZAPI no llama apply() al cargar: lo forzamos al entrar al menu y al iniciar partida.
Events.OnMainMenuEnter.Add(function() opts:apply() end)
Events.OnGameStart.Add(function() opts:apply() end)
