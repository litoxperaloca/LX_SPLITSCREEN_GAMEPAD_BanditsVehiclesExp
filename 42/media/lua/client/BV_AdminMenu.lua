-- LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp: lee el ORIGINAL de Bandits Vehicles instalado
-- (media/lua/client/BV_AdminMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_banditsvehicles_split.py: no editar a mano.
require "LXBV_Core"

return LXBV.LoadPatched("media/lua/client/BV_AdminMenu.lua", {
    {
        id = "menu_test",
        count = 1,
        find = [=[
    local coopHost = isCoopHost and isCoopHost() or false]=],
        repl = [=[
    if test then return end
    local coopHost = isCoopHost and isCoopHost() or false]=],
    },
    {
        id = "menu_square",
        count = 1,
        find = [=[
    if not square and player then]=],
        repl = [=[
    square = LXBV.menuSquare(playerID, square)
    if not square and player then]=],
    },
    {
        id = "text_menu",
        count = 1,
        find = [=[
"[BV] Motorized Bandits (Test)"]=],
        repl = [=[
LXBV.text("menu")]=],
    },
    {
        id = "text_driveby",
        count = 1,
        find = [=[
"Spawn Pursuit Drive-by Crew (Auto KI5 / Best)"]=],
        repl = [=[
LXBV.text("driveby")]=],
    },
    {
        id = "text_assault",
        count = 1,
        find = [=[
"Spawn Tactical Assault Crew (Auto KI5 / Best)"]=],
        repl = [=[
LXBV.text("assault")]=],
    },
    {
        id = "text_vanilla_patrol",
        count = 1,
        find = [=[
"Spawn Drive-by Patrol (Vanilla PickUp)"]=],
        repl = [=[
LXBV.text("vanilla_patrol")]=],
    },
    {
        id = "text_stealth",
        count = 1,
        find = [=[
"Spawn Stealth Road Patrol (Sensory AI)"]=],
        repl = [=[
LXBV.text("stealth")]=],
    },
    {
        id = "text_highway",
        count = 1,
        find = [=[
"Trigger Virtual Highway Pursuit (On Road)"]=],
        repl = [=[
LXBV.text("highway")]=],
    },
    {
        id = "text_pick_ki5",
        count = 1,
        find = [=[
"Pick KI5 Vehicle (Drive-by)"]=],
        repl = [=[
LXBV.text("pick_ki5")]=],
    },
    {
        id = "text_pick_vanilla",
        count = 1,
        find = [=[
"Pick Vanilla Vehicle (Drive-by)"]=],
        repl = [=[
LXBV.text("pick_vanilla")]=],
    },
    {
        id = "text_clan",
        count = 1,
        find = [=[
"Spawn Specific Clan (Auto KI5)"]=],
        repl = [=[
LXBV.text("clan")]=],
    },
    {
        id = "text_bailout",
        count = 1,
        find = [=[
"[BV] Force Bailout All AI Vehicles"]=],
        repl = [=[
LXBV.text("bailout")]=],
    },
    {
        id = "text_despawn",
        count = 1,
        find = [=[
"[BV] Despawn All Test AI Vehicles"]=],
        repl = [=[
LXBV.text("despawn")]=],
    },
})
