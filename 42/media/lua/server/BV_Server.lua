-- LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp: lee el ORIGINAL de Bandits Vehicles instalado
-- (media/lua/server/BV_Server.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_banditsvehicles_split.py: no editar a mano.
require "LXBV_Core"

return LXBV.LoadPatched("media/lua/server/BV_Server.lua", {
    {
        id = "pursued",
        count = 1,
        find = [=[
    return bestP
]=],
        repl = [=[
    return LXBV.keepPursued(bestP, entry)
]=],
    },
})
