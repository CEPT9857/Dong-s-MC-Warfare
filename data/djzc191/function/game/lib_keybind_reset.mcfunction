advancement grant @s only djzc191:default_is_best
function djzc191:game/lib_keybind_resolve_gun
execute unless data storage djzc191:kb_ui slot run return 0
function djzc191:game/lib_keybind_reset_macro with storage djzc191:kb_ui
execute at @s run playsound djzc191:ui.gunsmith.click player @s ~ ~ ~ 0.75 1.15
function djzc191:game/lib_keybind_update_lore
function djzc191:game/lib_keybind_open
