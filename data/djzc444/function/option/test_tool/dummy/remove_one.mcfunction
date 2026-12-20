# 移除选中的假人及其配对交互实体
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
execute store result score #uid djzc.test_dummy_calc run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_uid
execute store result storage djzc:test_dummy_hit uid int 1 run scoreboard players get #uid djzc.test_dummy_calc
function djzc444:option/test_tool/dummy/remove_one_msg with storage djzc:test_dummy_hit
kill @e[type=mannequin,tag=djzc.test_dummy_sel]
execute as @e[type=interaction,tag=djzc.test_dummy_hit] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run kill @s