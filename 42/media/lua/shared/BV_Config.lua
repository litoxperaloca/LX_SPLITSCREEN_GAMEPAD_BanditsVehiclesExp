-- LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp: lee el ORIGINAL de Bandits Vehicles instalado
-- (media/lua/shared/BV_Config.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_banditsvehicles_split.py: no editar a mano.
require "LXBV_Core"

return LXBV.LoadPatched("media/lua/shared/BV_Config.lua", {
    {
        id = "log",
        count = 1,
        find = [=[
enabled = (sv.DebugLogging == true)]=],
        repl = [=[
enabled = (sv.DebugLogging == true) and LXBV.verbose()]=],
    },
})
