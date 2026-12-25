# QBZ-191 5.8×42mm 外弹道开火入口（接入统一数据驱动ballistics/spawn_round）
scoreboard players set #zero_lvl djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:1b}] run scoreboard players set #zero_lvl djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run scoreboard players set #zero_lvl djzc191.tmp 2
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run scoreboard players set #zero_lvl djzc191.tmp 3

scoreboard players set #is_supp djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run scoreboard players set #is_supp djzc191.tmp 1
scoreboard players set #is_offhand djzc191.tmp 0
execute if data storage djzc191:hand {slot:"weapon.offhand"} run scoreboard players set #is_offhand djzc191.tmp 1

# 精确 3D 视觉枪口焰
execute if score @s djzc191.aim_lock matches 1 if score #is_supp djzc191.tmp matches 0 anchored eyes positioned ^0.0 ^-0.075 ^1.18 run function djzc191:game/lib_combat_muzzle_fx
execute if score @s djzc191.aim_lock matches 1 if score #is_supp djzc191.tmp matches 1 anchored eyes positioned ^0.0 ^-0.075 ^1.38 run function djzc191:game/lib_combat_muzzle_fx
execute unless score @s djzc191.aim_lock matches 1 if score #is_offhand djzc191.tmp matches 0 if score #is_supp djzc191.tmp matches 0 anchored eyes positioned ^-0.26 ^-0.06 ^1.32 run function djzc191:game/lib_combat_muzzle_fx
execute unless score @s djzc191.aim_lock matches 1 if score #is_offhand djzc191.tmp matches 0 if score #is_supp djzc191.tmp matches 1 anchored eyes positioned ^-0.26 ^-0.06 ^1.52 run function djzc191:game/lib_combat_muzzle_fx
execute unless score @s djzc191.aim_lock matches 1 if score #is_offhand djzc191.tmp matches 1 if score #is_supp djzc191.tmp matches 0 anchored eyes positioned ^0.26 ^-0.06 ^1.32 run function djzc191:game/lib_combat_muzzle_fx
execute unless score @s djzc191.aim_lock matches 1 if score #is_offhand djzc191.tmp matches 1 if score #is_supp djzc191.tmp matches 1 anchored eyes positioned ^0.26 ^-0.06 ^1.52 run function djzc191:game/lib_combat_muzzle_fx

# 装载注册表参数并填入当前归零仰角（100/200/300/400m 四档，按 Mth.sin 查表台阶实测校准）
data modify storage djzc191:fire_req req set from storage djzc191:reg wpn.qbz191
data modify storage djzc191:fire_req req.wpn set from storage djzc191:reg wpn.qbz191.name
data modify storage djzc191:fire_req req.zero_pitch set value "-0.0851"
execute if score #zero_lvl djzc191.tmp matches 1 run data modify storage djzc191:fire_req req.zero_pitch set value "-0.1015"
execute if score #zero_lvl djzc191.tmp matches 2 run data modify storage djzc191:fire_req req.zero_pitch set value "-0.1456"
execute if score #zero_lvl djzc191.tmp matches 3 run data modify storage djzc191:fire_req req.zero_pitch set value "-0.2005"
function djzc191:game/lib_ballistics_spawn_round with storage djzc191:fire_req req
