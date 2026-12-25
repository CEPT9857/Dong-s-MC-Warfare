# 校验背包指定槽位弹匣剩余弹药，择优更新（余弹多者优先，空弹匣兜底）；cap 为弹匣容量
scoreboard players set #mag_dmg djzc191.tmp 0
$execute if data entity @s Inventory[{Slot:$(inv_idx)b}].components."minecraft:damage" store result score #mag_dmg djzc191.tmp run data get entity @s Inventory[{Slot:$(inv_idx)b}].components."minecraft:damage"
execute if score #mag_dmg djzc191.tmp matches ..-1 run scoreboard players set #mag_dmg djzc191.tmp 0
$execute if score #mag_dmg djzc191.tmp matches $(cap).. run scoreboard players set #mag_dmg djzc191.tmp $(cap)
$scoreboard players set #mag_rem djzc191.tmp $(cap)
scoreboard players operation #mag_rem djzc191.tmp -= #mag_dmg djzc191.tmp
execute if score #mag_rem djzc191.tmp > #mag_best_rem djzc191.tmp run scoreboard players set #mag_found djzc191.tmp 1
$execute if score #mag_rem djzc191.tmp > #mag_best_rem djzc191.tmp run data modify storage djzc191:mag best_slot set value "$(slot)"
execute if score #mag_rem djzc191.tmp > #mag_best_rem djzc191.tmp run scoreboard players operation #mag_best_rem djzc191.tmp = #mag_rem djzc191.tmp
