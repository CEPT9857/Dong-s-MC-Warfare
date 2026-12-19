# 配对假人不存在时清理孤立的交互实体（假人死亡或被清除后不再残留）
scoreboard players set #uid djzc.test_dummy_calc -1
scoreboard players operation #uid djzc.test_dummy_calc = @s djzc.test_dummy_uid
scoreboard players set #found djzc.test_dummy_calc 0
execute as @e[type=mannequin,tag=djzc.test_dummy] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run scoreboard players set #found djzc.test_dummy_calc 1
execute if score #found djzc.test_dummy_calc matches 0 run return run kill @s
# 6格内有空手配置者时展开交互框为0.8×2.0（略大于假人0.6×1.8碰撞箱，保证右键优先选中交互实体）
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 run data merge entity @s {width:0.8f,height:2.0f}
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 run tp @s ~ ~ ~
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 run scoreboard players set @s djzc.test_dummy_prev 1
# 没有空手配置者时收起交互框为0×0，避免拦截左键攻击
execute unless entity @a[tag=djzc.test_dummy_cfg,distance=..6] if score @s djzc.test_dummy_prev matches 1 run data merge entity @s {width:0.0f,height:0.0f}
execute unless entity @a[tag=djzc.test_dummy_cfg,distance=..6] if score @s djzc.test_dummy_prev matches 1 run tp @s ~ ~ ~
execute unless entity @a[tag=djzc.test_dummy_cfg,distance=..6] if score @s djzc.test_dummy_prev matches 1 run scoreboard players set @s djzc.test_dummy_prev 0