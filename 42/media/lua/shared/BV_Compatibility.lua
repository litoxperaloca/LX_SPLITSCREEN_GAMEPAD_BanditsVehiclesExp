-- LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp: lee el ORIGINAL de Bandits Vehicles instalado
-- (media/lua/shared/BV_Compatibility.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_banditsvehicles_split.py: no editar a mano.
require "LXBV_Core"

return LXBV.LoadPatched("media/lua/shared/BV_Compatibility.lua", {
    {
        id = "event_player",
        count = 1,
        find = [=[
local player = args.player or getSpecificPlayer(0)]=],
        repl = [=[
local player = args.player or LXBV.nearest(args.x, args.y) or getSpecificPlayer(0)]=],
    },
})
