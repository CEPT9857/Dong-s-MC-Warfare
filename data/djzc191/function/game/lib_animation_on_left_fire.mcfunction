# QBZ-191 左键开火入口（腰射 & 开镜态均可直接击发）
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_keybind_build_hud_strings
data remove storage djzc191:hand ext_comp
data modify storage djzc191:hand ext_comp set from storage djzc191:hud ext_comp
function djzc191:game/lib_animation_on_left_fire_macro with storage djzc191:hand
