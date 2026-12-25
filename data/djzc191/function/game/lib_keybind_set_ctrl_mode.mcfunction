function djzc191:game/lib_keybind_resolve_gun
execute unless data storage djzc191:kb_ui slot run return 0
$data modify storage djzc191:kb_ui target_im set value "$(im)"
function djzc191:game/lib_keybind_set_ctrl_mode_macro with storage djzc191:kb_ui
execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.75 1.15
advancement grant @s only djzc191:he_chenguang
function djzc191:game/lib_keybind_update_lore
function djzc191:game/lib_keybind_open
