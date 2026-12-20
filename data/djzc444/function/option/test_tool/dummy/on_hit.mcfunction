#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 计算本次实际掉血并拆分为整数位与小数位（数值均为血量×10）
scoreboard players operation #dmg djzc.test_dummy_calc = @s djzc.test_dummy_prev
scoreboard players operation #dmg djzc.test_dummy_calc -= #hp_now djzc.test_dummy_calc
scoreboard players operation #di djzc.test_dummy_calc = #dmg djzc.test_dummy_calc
scoreboard players operation #di djzc.test_dummy_calc /= #ten djzc.test_dummy_calc
scoreboard players operation #dd djzc.test_dummy_calc = #dmg djzc.test_dummy_calc
scoreboard players operation #dd djzc.test_dummy_calc %= #ten djzc.test_dummy_calc
scoreboard players operation #hi djzc.test_dummy_calc = #hp_now djzc.test_dummy_calc
scoreboard players operation #hi djzc.test_dummy_calc /= #ten djzc.test_dummy_calc
scoreboard players operation #hd djzc.test_dummy_calc = #hp_now djzc.test_dummy_calc
scoreboard players operation #hd djzc.test_dummy_calc %= #ten djzc.test_dummy_calc
execute store result storage djzc:test_dummy_hit di int 1 run scoreboard players get #di djzc.test_dummy_calc
execute store result storage djzc:test_dummy_hit dd int 1 run scoreboard players get #dd djzc.test_dummy_calc
execute store result storage djzc:test_dummy_hit hi int 1 run scoreboard players get #hi djzc.test_dummy_calc
execute store result storage djzc:test_dummy_hit hd int 1 run scoreboard players get #hd djzc.test_dummy_calc
execute store result storage djzc:test_dummy_hit hm int 1 run scoreboard players get @s djzc.test_dummy_hp
execute store result storage djzc:test_dummy_hit uid int 1 run scoreboard players get @s djzc.test_dummy_uid
function djzc444:option/test_tool/dummy/report_hit with storage djzc:test_dummy_hit
# 同步上次生命记录
scoreboard players operation @s djzc.test_dummy_prev = #hp_now djzc.test_dummy_calc