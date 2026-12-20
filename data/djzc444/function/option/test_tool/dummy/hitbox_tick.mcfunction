# 配对假人不存在时按阵亡播报并清理孤立的交互实体（假人死亡或被清除后不再残留）
scoreboard players set #uid djzc.test_dummy_calc -1
scoreboard players operation #uid djzc.test_dummy_calc = @s djzc.test_dummy_uid
scoreboard players set #found djzc.test_dummy_calc 0
execute as @e[type=mannequin,tag=djzc.test_dummy] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run scoreboard players set #found djzc.test_dummy_calc 1
execute if score #found djzc.test_dummy_calc matches 0 run return run function djzc444:option/test_tool/dummy/dead_cleanup
# 左键交互实体时提示改按右键打开配置界面
execute if data entity @s attack run function djzc444:option/test_tool/dummy/attack_hint
# 6格内有空手配置者时展开交互框：默认按站立姿态取0.8×2.0（略大于假人0.6×1.8碰撞箱，保证右键优先选中交互实体），再按配对假人当前pose同步为对应姿态略大的碰撞箱
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 run data merge entity @s {width:0.8f,height:2.0f}
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 run tag @s add djzc.test_dummy_hitbox_tmp
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 as @e[type=mannequin,tag=djzc.test_dummy,nbt={pose:"crouching"}] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run data merge entity @e[type=interaction,tag=djzc.test_dummy_hitbox_tmp,limit=1] {width:0.8f,height:1.7f}
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 as @e[type=mannequin,tag=djzc.test_dummy,nbt={pose:"swimming"}] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run data merge entity @e[type=interaction,tag=djzc.test_dummy_hitbox_tmp,limit=1] {width:0.8f,height:0.8f}
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 as @e[type=mannequin,tag=djzc.test_dummy,nbt={pose:"fall_flying"}] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run data merge entity @e[type=interaction,tag=djzc.test_dummy_hitbox_tmp,limit=1] {width:0.8f,height:0.8f}
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 as @e[type=mannequin,tag=djzc.test_dummy,nbt={pose:"sleeping"}] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run data merge entity @e[type=interaction,tag=djzc.test_dummy_hitbox_tmp,limit=1] {width:0.4f,height:0.4f}
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 run tp @s ~ ~ ~
execute if entity @a[tag=djzc.test_dummy_cfg,distance=..6] unless score @s djzc.test_dummy_prev matches 1 run scoreboard players set @s djzc.test_dummy_prev 1
tag @s remove djzc.test_dummy_hitbox_tmp
# 没有空手配置者时收起交互框为0×0，避免拦截左键攻击
execute unless entity @a[tag=djzc.test_dummy_cfg,distance=..6] if score @s djzc.test_dummy_prev matches 1 run data merge entity @s {width:0.0f,height:0.0f}
execute unless entity @a[tag=djzc.test_dummy_cfg,distance=..6] if score @s djzc.test_dummy_prev matches 1 run tp @s ~ ~ ~
execute unless entity @a[tag=djzc.test_dummy_cfg,distance=..6] if score @s djzc.test_dummy_prev matches 1 run scoreboard players set @s djzc.test_dummy_prev 0