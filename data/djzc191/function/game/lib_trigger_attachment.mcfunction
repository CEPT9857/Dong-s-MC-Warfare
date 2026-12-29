# 配件/装配触发器统一分发：预存触发器值到 @s djzc191.tmp 后清零并重新启用，解析持枪槽后调用对应配件处理宏
$scoreboard players operation @s djzc191.tmp = @s $(objective)
$scoreboard players set @s $(objective) 0
$scoreboard players enable @s $(objective)
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
$function djzc191:game/$(handler) with storage djzc191:hand
