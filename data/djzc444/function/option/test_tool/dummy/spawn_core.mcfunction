#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 在玩家水平前方4格生成测试假人，并面向玩家
execute at @s rotated ~ 0 positioned ^ ^ ^4 run function djzc444:option/test_tool/dummy/summon_pair with storage djzc:test_dummy
execute as @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] at @s run tp @s ~ ~ ~ facing entity @p[distance=..16] eyes
function djzc444:option/test_tool/dummy/spawn_finish