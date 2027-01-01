-- LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp: lee el ORIGINAL de Bandits Vehicles instalado
-- (media/lua/client/BV_AIDriver.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_banditsvehicles_split.py: no editar a mano.
require "LXBV_Core"

return LXBV.LoadPatched("media/lua/client/BV_AIDriver.lua", {
    {
        id = "driver_target",
        count = 1,
        find = [=[
target = pickCombatTarget(veh, driver)]=],
        repl = [=[
target = LXBV.keepTarget(pickCombatTarget(veh, driver), tracker.cachedTarget, veh)]=],
    },
    {
        id = "gunner_target",
        count = 1,
        find = [=[
target = pickCombatTarget(veh, gunner)]=],
        repl = [=[
target = LXBV.keepTarget(pickCombatTarget(veh, gunner), cd.cachedCombatTarget, veh)]=],
    },
    {
        id = "trails",
        count = 1,
        find = [=[
        local lp = getLocalDriverPlayer()
]=],
        repl = [=[
        local lp = not LXBV.recordTrails() and getLocalDriverPlayer() or nil
]=],
    },
    {
        id = "edge_player",
        count = 1,
        find = [=[
local edgePlayer = getLocalDriverPlayer()]=],
        repl = [=[
local edgePlayer = LXBV.beside(veh, getLocalDriverPlayer())]=],
    },
})
