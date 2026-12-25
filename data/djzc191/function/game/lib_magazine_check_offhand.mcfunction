# 校验副手弹匣剩余弹药（0..容量均有效，确保副手/另一手绝对最高优先级）
scoreboard players set #mag_dmg djzc191.tmp 0
execute if data entity @s Inventory[{Slot:-106b}].components."minecraft:damage" store result score #mag_dmg djzc191.tmp run data get entity @s Inventory[{Slot:-106b}].components."minecraft:damage"
execute if data entity @s equipment.offhand.components."minecraft:damage" store result score #mag_dmg djzc191.tmp run data get entity @s equipment.offhand.components."minecraft:damage"
execute if score #mag_dmg djzc191.tmp matches ..-1 run scoreboard players set #mag_dmg djzc191.tmp 0
$execute if score #mag_dmg djzc191.tmp matches $(cap).. run scoreboard players set #mag_dmg djzc191.tmp $(cap)
$scoreboard players set #mag_rem djzc191.tmp $(cap)
scoreboard players operation #mag_rem djzc191.tmp -= #mag_dmg djzc191.tmp
scoreboard players set #mag_found djzc191.tmp 1
scoreboard players operation #mag_best_rem djzc191.tmp = #mag_rem djzc191.tmp
data modify storage djzc191:mag best_slot set value "weapon.offhand"
