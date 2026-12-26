# 贯穿火花与减速单格去重（精确计算正负坐标 floor 格点，同一格仅触发一次火花与一次贯穿计数）
scoreboard players set #c1000 djzc555.ray_uid 1000
execute store result score #bx djzc555.ray_uid run data get entity @s Pos[0] 1000
execute if score #bx djzc555.ray_uid matches ..-1 run scoreboard players remove #bx djzc555.ray_uid 999
scoreboard players operation #bx djzc555.ray_uid /= #c1000 djzc555.ray_uid

execute store result score #by djzc555.ray_uid run data get entity @s Pos[1] 1000
execute if score #by djzc555.ray_uid matches ..-1 run scoreboard players remove #by djzc555.ray_uid 999
scoreboard players operation #by djzc555.ray_uid /= #c1000 djzc555.ray_uid

execute store result score #bz djzc555.ray_uid run data get entity @s Pos[2] 1000
execute if score #bz djzc555.ray_uid matches ..-1 run scoreboard players remove #bz djzc555.ray_uid 999
scoreboard players operation #bz djzc555.ray_uid /= #c1000 djzc555.ray_uid

scoreboard players set #pen_new djzc555.ray_uid 0
execute if score #pen_has_last djzc555.ray_uid matches 0 run scoreboard players set #pen_new djzc555.ray_uid 1
execute if score #pen_has_last djzc555.ray_uid matches 1 unless score #bx djzc555.ray_uid = #pen_lx djzc555.ray_uid run scoreboard players set #pen_new djzc555.ray_uid 1
execute if score #pen_has_last djzc555.ray_uid matches 1 unless score #by djzc555.ray_uid = #pen_ly djzc555.ray_uid run scoreboard players set #pen_new djzc555.ray_uid 1
execute if score #pen_has_last djzc555.ray_uid matches 1 unless score #bz djzc555.ray_uid = #pen_lz djzc555.ray_uid run scoreboard players set #pen_new djzc555.ray_uid 1

execute if score #pen_new djzc555.ray_uid matches 1 run scoreboard players operation #pen_lx djzc555.ray_uid = #bx djzc555.ray_uid
execute if score #pen_new djzc555.ray_uid matches 1 run scoreboard players operation #pen_ly djzc555.ray_uid = #by djzc555.ray_uid
execute if score #pen_new djzc555.ray_uid matches 1 run scoreboard players operation #pen_lz djzc555.ray_uid = #bz djzc555.ray_uid
execute if score #pen_new djzc555.ray_uid matches 1 run scoreboard players set #pen_has_last djzc555.ray_uid 1
execute if score #pen_new djzc555.ray_uid matches 1 if block ~ ~ ~ #minecraft:ice run scoreboard players set #djzc555_pen_ice djzc555.ray_uid 1
execute if score #pen_new djzc555.ray_uid matches 1 run particle minecraft:electric_spark ~ ~ ~ 0.04 0.04 0.04 0.02 2 force @a
execute if score #pen_new djzc555.ray_uid matches 1 run scoreboard players add #djzc555_pen_count djzc555.ray_uid 1
