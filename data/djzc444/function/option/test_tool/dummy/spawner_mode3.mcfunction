# 模式3：方块射线检测（步长0.1格、最大3格），未命中时在3格处的空中生成假人，命中方块时放在命中点
scoreboard players set @s djzc555.ray_type 0
scoreboard players set @s djzc555.ray_step 1
scoreboard players set @s djzc555.ray_max 30
scoreboard players set @s djzc555.ray_particle 0
scoreboard players set @s djzc555.ray_sleep 0
execute at @s run function djzc555:raycast/block
execute if data storage djzc555:raycast result.x run function djzc444:option/test_tool/dummy/spawner_place with storage djzc555:raycast result
data modify storage djzc555:raycast result set value {}