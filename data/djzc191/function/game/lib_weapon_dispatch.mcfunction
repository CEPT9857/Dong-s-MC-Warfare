# 按当前主控武器 id 分派每 tick 主调度（with storage djzc191:cur；仅注册表登记的武器才分派）
$execute unless data storage djzc191:reg wpn.$(id) run return 0
$function djzc191:game/lib_weapon_$(id)_tick with storage djzc191:cur
