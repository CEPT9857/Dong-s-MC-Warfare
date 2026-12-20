# 从玩家击杀记录队列取队首击杀者UUID写入宏参数、移除该条记录，再按UUID播报原版玩家击杀死亡消息
execute store result storage djzc:test_dummy_hit u0 int 1 run data get storage djzc:test_dummy_death queue[0].u0
execute store result storage djzc:test_dummy_hit u1 int 1 run data get storage djzc:test_dummy_death queue[0].u1
execute store result storage djzc:test_dummy_hit u2 int 1 run data get storage djzc:test_dummy_death queue[0].u2
execute store result storage djzc:test_dummy_hit u3 int 1 run data get storage djzc:test_dummy_death queue[0].u3
data remove storage djzc:test_dummy_death queue[0]
function djzc444:option/test_tool/dummy/death_player_tellraw with storage djzc:test_dummy_hit