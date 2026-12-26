function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
function djzc191:game/lib_keybind_build_hud_strings
data remove storage djzc191:q201_hand fm_comp
data modify storage djzc191:q201_hand fm_comp set from storage djzc191:hud fm_comp
function djzc191:game/lib_qbu201_fire_hand with storage djzc191:q201_hand
