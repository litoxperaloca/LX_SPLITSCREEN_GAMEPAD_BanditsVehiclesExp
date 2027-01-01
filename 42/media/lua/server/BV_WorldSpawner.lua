-- LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp: lee el ORIGINAL de Bandits Vehicles instalado
-- (media/lua/server/BV_WorldSpawner.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_banditsvehicles_split.py: no editar a mano.
require "LXBV_Core"

return LXBV.LoadPatched("media/lua/server/BV_WorldSpawner.lua", {
    {
        id = "cooldown_key",
        group = "cooldown",
        count = 1,
        find = [=[
if ok and id then return tostring(id) end]=],
        repl = [=[
if ok and id then return LXBV.cooldownKey(player, tostring(id)) end]=],
    },
    {
        id = "cooldown_set",
        group = "cooldown",
        count = 1,
        find = [=[
wmd.playerCooldownUntilHours[pkey] = nowHours + eventCdHours]=],
        repl = [=[
LXBV.coolDown(wmd.playerCooldownUntilHours, player, pkey, nowHours + eventCdHours)]=],
    },
})
