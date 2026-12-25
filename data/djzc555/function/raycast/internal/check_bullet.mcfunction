# 0. 未加载区块保护
execute unless loaded ~ ~ ~ run return run function djzc555:raycast/internal/miss

# 1. 超出维度建筑高度空域一律视为空气放行，防止朝天射击在建筑高度上限误判击中方块
scoreboard players set #djzc555_pass djzc555.ray_uid 0
execute store result score #djzc555_y10 djzc555.ray_uid run data get entity @s Pos[1] 10
execute if predicate djzc191:env/in_overworld if score #djzc555_y10 djzc555.ray_uid matches 3200.. run scoreboard players set #djzc555_pass djzc555.ray_uid 1
execute if predicate djzc191:env/in_overworld if score #djzc555_y10 djzc555.ray_uid matches ..-641 run scoreboard players set #djzc555_pass djzc555.ray_uid 1
execute unless predicate djzc191:env/in_overworld if score #djzc555_y10 djzc555.ray_uid matches 2560.. run scoreboard players set #djzc555_pass djzc555.ray_uid 1
execute unless predicate djzc191:env/in_overworld if score #djzc555_y10 djzc555.ray_uid matches ..-1 run scoreboard players set #djzc555_pass djzc555.ray_uid 1

# 2. 可直接穿透方块（含树叶）与已开启的门、活板门、栅栏门
execute if score #djzc555_pass djzc555.ray_uid matches 0 if block ~ ~ ~ #djzc555:bullet_passable run scoreboard players set #djzc555_pass djzc555.ray_uid 1
execute if score #djzc555_pass djzc555.ray_uid matches 0 if block ~ ~ ~ #minecraft:doors[open=true] run scoreboard players set #djzc555_pass djzc555.ray_uid 1
execute if score #djzc555_pass djzc555.ray_uid matches 0 if block ~ ~ ~ #minecraft:trapdoors[open=true] run scoreboard players set #djzc555_pass djzc555.ray_uid 1
execute if score #djzc555_pass djzc555.ray_uid matches 0 if block ~ ~ ~ #minecraft:fence_gates[open=true] run scoreboard players set #djzc555_pass djzc555.ray_uid 1

# 3. 轻质掩体贯穿：闭合木活板门、木门、栅栏门、玻璃、羊毛、冰；12.7mm 额外贯穿铁/铜活板门与铁/铜门（单格去重）
execute if score #djzc555_pass djzc555.ray_uid matches 0 if block ~ ~ ~ #djzc555:bullet_penetrable_soft run scoreboard players set #djzc555_pass djzc555.ray_uid 2
execute if score #djzc555_pass djzc555.ray_uid matches 0 if score #active_cal djzc191.tmp matches 127 if block ~ ~ ~ #djzc555:bullet_penetrable_metal run scoreboard players set #djzc555_pass djzc555.ray_uid 2
execute if score #djzc555_pass djzc555.ray_uid matches 2 run function djzc555:raycast/internal/pen_dedup
execute if score #djzc555_pass djzc555.ray_uid matches 0 run return run function djzc555:raycast/internal/hit

# 4. 曳光粒子（每 1.2 格生成一点，穿透门/活板门/掩体后持续可见）
execute if score @s djzc555.ray_type matches 3 if score @s djzc555.ray_particle matches 1.. if score @s djzc555.ray_dist matches 2.. run function djzc555:raycast/internal/particle_bullet
execute if score @s djzc555.ray_type matches 4 if score @s djzc555.ray_particle matches 1.. if score @s djzc555.ray_dist matches 2.. run function djzc555:raycast/internal/particle_segment

# 5. 快速粗筛 + 精确 AABB 实体命中检测
execute if entity @e[type=!#djzc555:non_living,tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,distance=..16,limit=1] run function djzc555:raycast/internal/check_bullet_entity
execute if data entity @s data.hit_entity run return run function djzc555:raycast/internal/hit

# 6. 未命中：递增步数并判断是否达到最大步数
scoreboard players add @s djzc555.ray_dist 1
execute if score @s djzc555.ray_dist >= @s djzc555.ray_max run return run function djzc555:raycast/internal/miss

execute if score @s djzc555.ray_sleep matches 1.. run return 0
execute if score @s djzc555.ray_type matches 4 if entity @s run return run function djzc555:raycast/internal/step_segment
execute if entity @s run function djzc555:raycast/internal/step with entity @s data
