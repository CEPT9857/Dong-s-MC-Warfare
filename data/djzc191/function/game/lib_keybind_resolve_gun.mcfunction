data remove storage djzc191:kb_ui slot
data remove storage djzc191:kb_ui nbt_path
data remove storage djzc191:kb_ui def
scoreboard players set #kb_gtype djzc191.tmp 0
function djzc191:game/lib_weapon_each {handler:"lib_keybind_pick"}
