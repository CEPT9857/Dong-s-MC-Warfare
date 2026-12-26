function djzc191:game/lib_keybind_resolve_gun
execute unless data storage djzc191:kb_ui slot run return 0
execute if score #kb_gtype djzc191.tmp matches 201 at @s run playsound djzc191:ui.gunsmith.deny player @s ~ ~ ~ 0.65 1.0
execute if score #kb_gtype djzc191.tmp matches 201 run return run function djzc191:game/lib_keybind_update_lore
function djzc191:game/lib_keybind_toggle_ctrl_mode_macro with storage djzc191:kb_ui
execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.75 1.15
advancement grant @s only djzc191:he_chenguang
function djzc191:game/lib_keybind_update_lore
function djzc191:dialog/keybind_router
