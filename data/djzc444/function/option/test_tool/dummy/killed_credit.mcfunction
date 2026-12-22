# 玩家击杀测试假人隐藏成就的奖励函数：撤销成就以便重复触发，把击杀者UUID写入临时宏参数并追加到击杀记录队列（不依赖假人实体仍在场）
advancement revoke @s only djzc444:tool/dummy_killed
execute store result storage djzc:test_dummy_kill u0 int 1 run data get entity @s UUID[0]
execute store result storage djzc:test_dummy_kill u1 int 1 run data get entity @s UUID[1]
execute store result storage djzc:test_dummy_kill u2 int 1 run data get entity @s UUID[2]
execute store result storage djzc:test_dummy_kill u3 int 1 run data get entity @s UUID[3]
execute unless data storage djzc:test_dummy_death queue run data modify storage djzc:test_dummy_death queue set value []
function djzc444:option/test_tool/dummy/killed_record with storage djzc:test_dummy_kill
#对局中击杀测试假人也计入击杀得分
function djzc444:score/kill_normal