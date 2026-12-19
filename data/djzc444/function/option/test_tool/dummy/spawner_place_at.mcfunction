# 宏入口：在射线结果坐标生成假人并面向玩家
$execute positioned $(spawn_x) $(spawn_y) $(spawn_z) run function djzc444:option/test_tool/dummy/summon_pair with storage djzc:test_dummy
execute as @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] at @s run tp @s ~ ~ ~ facing entity @p[distance=..16] eyes
function djzc444:option/test_tool/dummy/spawn_finish