# 主副手通用操作派发宏（with storage djzc191:macro：context/prefix/handler）
function djzc191:game/lib_weapon_resolve_hand
$execute unless data storage $(context) slot run return 0
$function djzc191:game/$(prefix)_$(handler) with storage $(context)
