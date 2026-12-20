# 假人召唤器右键：重置使用计数并打开测试假人控制台
scoreboard players reset @s djzc.r_click6
execute unless predicate djzc444:select_dummy_spawner run return 0
function djzc444:option/test_tool/dummy/config_router