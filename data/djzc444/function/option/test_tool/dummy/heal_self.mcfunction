#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 以假人为执行者读取自身生命上限并回满
execute store result storage djzc:test_dummy_hit hm int 1 run scoreboard players get @s djzc.test_dummy_hp
execute store result storage djzc:test_dummy_hit uid int 1 run scoreboard players get @s djzc.test_dummy_uid
function djzc444:option/test_tool/dummy/heal_apply with storage djzc:test_dummy_hit