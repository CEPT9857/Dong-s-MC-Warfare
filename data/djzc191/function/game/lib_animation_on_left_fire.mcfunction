# QBZ-191 左键开火入口（腰射 & 开镜态均可直接击发）
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_animation_on_left_fire_macro with storage djzc191:hand
