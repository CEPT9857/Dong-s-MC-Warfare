# 假人召唤器左键：按选中假人模板准备生命上限与兵种，再按当前模式摆放假人
execute unless entity @s[gamemode=!spectator] run return 0
execute unless predicate djzc444:select_dummy_spawner run return 0
function djzc444:option/test_tool/dummy/prepare_spawn
function djzc444:option/test_tool/dummy/spawner_dispatch
execute store result score @s djzc.test_dummy_def_type run data get storage djzc:test_dummy spawn_type