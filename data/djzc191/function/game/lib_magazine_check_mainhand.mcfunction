# 校验主手弹匣剩余弹药（副手持枪时主手作为最高优先级）
scoreboard players set #mag_dmg djzc191.tmp 0
execute if data entity @s SelectedItem.components."minecraft:damage" store result score #mag_dmg djzc191.tmp run data get entity @s SelectedItem.components."minecraft:damage"
execute if score #mag_dmg djzc191.tmp matches ..-1 run scoreboard players set #mag_dmg djzc191.tmp 0
$execute if score #mag_dmg djzc191.tmp matches $(cap).. run scoreboard players set #mag_dmg djzc191.tmp $(cap)
$scoreboard players set #mag_rem djzc191.tmp $(cap)
scoreboard players operation #mag_rem djzc191.tmp -= #mag_dmg djzc191.tmp
scoreboard players set #mag_found djzc191.tmp 1
scoreboard players operation #mag_best_rem djzc191.tmp = #mag_rem djzc191.tmp
data modify storage djzc191:mag best_slot set value "weapon.mainhand"
