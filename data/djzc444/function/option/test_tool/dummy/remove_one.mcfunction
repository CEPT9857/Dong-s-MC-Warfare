# 移除选中的假人及其配对交互实体
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
execute store result score #uid djzc.test_dummy_calc run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_uid
title @s actionbar [{translate:"djzc.msg.test_dummy.prefix",fallback:"[测试假人] ",color:"gold"},{translate:"djzc.msg.test_dummy.remove_one",fallback:"已移除选中的测试假人。",color:"red"}]
kill @e[type=mannequin,tag=djzc.test_dummy_sel]
execute as @e[type=interaction,tag=djzc.test_dummy_hit] if score @s djzc.test_dummy_uid = #uid djzc.test_dummy_calc run kill @s