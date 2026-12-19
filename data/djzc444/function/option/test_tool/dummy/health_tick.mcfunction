#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 每tick读取假人生命（×10）并与上次记录比较
execute store result score #hp_now djzc.test_dummy_calc run data get entity @s Health 10
execute if score #hp_now djzc.test_dummy_calc < @s djzc.test_dummy_prev run function djzc444:option/test_tool/dummy/on_hit
execute if score #hp_now djzc.test_dummy_calc > @s djzc.test_dummy_prev run scoreboard players operation @s djzc.test_dummy_prev = #hp_now djzc.test_dummy_calc