# 用交互实体镜像的假人上次生命算出阵亡时的致命伤害（剩余HP为0），写入宏参数后调report_death播报阵亡并清理交互实体
scoreboard players operation #dmg djzc.test_dummy_calc = @s djzc.test_dummy_last
scoreboard players operation #di djzc.test_dummy_calc = #dmg djzc.test_dummy_calc
scoreboard players operation #di djzc.test_dummy_calc /= #ten djzc.test_dummy_calc
scoreboard players operation #dd djzc.test_dummy_calc = #dmg djzc.test_dummy_calc
scoreboard players operation #dd djzc.test_dummy_calc %= #ten djzc.test_dummy_calc
execute store result storage djzc:test_dummy_hit di int 1 run scoreboard players get #di djzc.test_dummy_calc
execute store result storage djzc:test_dummy_hit dd int 1 run scoreboard players get #dd djzc.test_dummy_calc
data modify storage djzc:test_dummy_hit hi set value 0
data modify storage djzc:test_dummy_hit hd set value 0
execute store result storage djzc:test_dummy_hit hm int 1 run scoreboard players get @s djzc.test_dummy_max
execute store result storage djzc:test_dummy_hit uid int 1 run scoreboard players get @s djzc.test_dummy_uid
function djzc444:option/test_tool/dummy/report_death with storage djzc:test_dummy_hit
kill @s