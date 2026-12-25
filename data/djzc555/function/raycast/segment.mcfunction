# 通用3D分段射线检测超级升级接口 (djzc555 v33：64位双精度 facing 零漂移步进 + 单格贯穿去重)
# 复用 djzc555:raycast/internal/check_bullet、check_bullet_entity(双dx=0真实AABB)与 #djzc555:bullet_passable
# 调用约定：在分段起点 P_n 执行，终点实体带标签 djzc555.seg_end，storage djzc555:raycast seg 提供 {steps, particle}

data modify storage djzc555:raycast result set value {hit:0b,hit_type:"miss"}
tag @e[tag=djzc555.ray_target] remove djzc555.ray_target
kill @e[tag=djzc555.ray_live]

# 终点实体校验（防止空分段）
execute unless entity @e[tag=djzc555.seg_end,limit=1] run return 0

scoreboard players add #uid djzc555.ray_uid 1
scoreboard players set #pen_has_last djzc555.ray_uid 0
scoreboard players set #djzc555_pen_count djzc555.ray_uid 0

summon minecraft:marker ~ ~ ~ {Tags:["djzc555.ray_marker","djzc555.ray_live"],data:{id:"minecraft:dust{color:[1.0,0.90,0.52],scale:0.35}",delta:"0 0 0",speed:"0",count:"1",mode:"force",viewers:"@a"}}

scoreboard players set @e[tag=djzc555.ray_live,limit=1] djzc555.ray_type 4
scoreboard players set @e[tag=djzc555.ray_live,limit=1] djzc555.ray_step 4
scoreboard players set @e[tag=djzc555.ray_live,limit=1] djzc555.ray_sleep 0
scoreboard players set @e[tag=djzc555.ray_live,limit=1] djzc555.ray_keep 0
scoreboard players set @e[tag=djzc555.ray_live,limit=1] djzc555.ray_dist 0
scoreboard players set @e[tag=djzc555.ray_live,limit=1] djzc555.ray_timer 0
scoreboard players operation @e[tag=djzc555.ray_live,limit=1] djzc555.ray_uid = #uid djzc555.ray_uid

execute store result score @e[tag=djzc555.ray_live,limit=1] djzc555.ray_max run data get storage djzc555:raycast seg.steps
execute store result score @e[tag=djzc555.ray_live,limit=1] djzc555.ray_particle run data get storage djzc555:raycast seg.particle
execute if data storage djzc555:raycast particle.id run data modify entity @e[tag=djzc555.ray_live,limit=1] data.id set from storage djzc555:raycast particle.id
execute if data storage djzc555:raycast particle.delta run data modify entity @e[tag=djzc555.ray_live,limit=1] data.delta set from storage djzc555:raycast particle.delta
execute if data storage djzc555:raycast particle.speed run data modify entity @e[tag=djzc555.ray_live,limit=1] data.speed set from storage djzc555:raycast particle.speed
execute if data storage djzc555:raycast particle.count run data modify entity @e[tag=djzc555.ray_live,limit=1] data.count set from storage djzc555:raycast particle.count
execute if data storage djzc555:raycast particle.mode run data modify entity @e[tag=djzc555.ray_live,limit=1] data.mode set from storage djzc555:raycast particle.mode
execute if data storage djzc555:raycast particle.viewers run data modify entity @e[tag=djzc555.ray_live,limit=1] data.viewers set from storage djzc555:raycast particle.viewers

# 以64位双精度直接朝向分段终点 P_{n+1}，零量化误差、零宏步进开销
execute as @e[tag=djzc555.ray_live,limit=1] at @s facing entity @e[tag=djzc555.seg_end,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute as @e[tag=djzc555.ray_live,limit=1] at @s run function djzc555:raycast/internal/step_segment

kill @e[tag=djzc555.ray_live]
