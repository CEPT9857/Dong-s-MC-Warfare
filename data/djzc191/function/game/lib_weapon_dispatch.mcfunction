# 按当前主控武器 id 分派每 tick 主调度（with storage djzc191:cur；id 白名单仅 qbz191 / qbu201）
execute unless data storage djzc191:cur {id:"qbz191"} unless data storage djzc191:cur {id:"qbu201"} run return 0
$function djzc191:game/lib_weapon_$(id)_tick with storage djzc191:cur
