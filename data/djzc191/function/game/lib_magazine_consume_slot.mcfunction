# 空仓换弹：消耗目标槽位弹匣
scoreboard players set #mag_slot_ok djzc191.tmp 0
function djzc191:game/lib_magazine_guard_best_slot
execute if score #mag_slot_ok djzc191.tmp matches 0 run return 0
$item replace entity @s $(best_slot) with minecraft:air
