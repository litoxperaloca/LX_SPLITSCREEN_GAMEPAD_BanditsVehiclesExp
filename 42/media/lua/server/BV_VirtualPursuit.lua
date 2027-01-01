-- LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp: lee el ORIGINAL de Bandits Vehicles instalado
-- (media/lua/server/BV_VirtualPursuit.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_banditsvehicles_split.py: no editar a mano.
require "LXBV_Core"

return LXBV.LoadPatched("media/lua/server/BV_VirtualPursuit.lua", {
    {
        id = "route_key",
        count = 1,
        find = [=[
if oid and oid >= 0 then return oid end]=],
        repl = [=[
if oid and oid >= 0 then return LXBV.routeKey(target, oid) end]=],
    },
})
