#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 每tick读取假人生命（×10）并与上次记录比较；生命归零（阵亡）时不按受击播报，留给交互实体孤立清理按阵亡播报致命伤害
execute store result score #hp_now djzc.test_dummy_calc run data get entity @s Health 10
execute if score #hp_now djzc.test_dummy_calc < @s djzc.test_dummy_prev if score #hp_now djzc.test_dummy_calc matches 1.. run function djzc444:option/test_tool/dummy/on_hit
execute if score #hp_now djzc.test_dummy_calc > @s djzc.test_dummy_prev run scoreboard players operation @s djzc.test_dummy_prev = #hp_now djzc.test_dummy_calc
# 把上次生命（×10）和生命上限镜像到配对交互实体，供假人阵亡后按镜像血量播报致命伤害（交互实体自身用djzc.test_dummy_prev存交互框开合状态，不能复用）
scoreboard players operation #uid djzc.test_dummy_calc = @s djzc.test_dummy_uid
scoreboard players operation #prev djzc.test_dummy_calc = @s djzc.test_dummy_prev
scoreboard players operation #max djzc.test_dummy_calc = @s djzc.test_dummy_hp
execute as @e[type=interaction,tag=djzc.test_dummy_hit,distance=..2] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run scoreboard players operation @s djzc.test_dummy_last = #prev djzc.test_dummy_calc
execute as @e[type=interaction,tag=djzc.test_dummy_hit,distance=..2] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run scoreboard players operation @s djzc.test_dummy_max = #max djzc.test_dummy_calc