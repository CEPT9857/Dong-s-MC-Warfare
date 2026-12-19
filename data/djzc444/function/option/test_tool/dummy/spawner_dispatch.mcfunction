# 按玩家当前假人召唤器模式分发摆放假人（调用前需已写入spawn_hp和spawn_type）
execute if score @s djzc.test_dummy_mode matches 2 run return run function djzc444:option/test_tool/dummy/spawner_mode2
execute if score @s djzc.test_dummy_mode matches 3 run return run function djzc444:option/test_tool/dummy/spawner_mode3
function djzc444:option/test_tool/dummy/spawner_mode1