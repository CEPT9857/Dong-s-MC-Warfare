# 生成前准备：有选中假人时以其生命上限和兵种作为模板，没有选中假人时用玩家默认假人生命上限（djzc.test_dummy_def_hp，未设置时20HP）和默认假人兵种（djzc.test_dummy_def_type，未设置时0无兵种）
data modify storage djzc:test_dummy spawn_hp set value 20
data modify storage djzc:test_dummy spawn_type set value 0
execute if score @s djzc.test_dummy_def_hp matches 10..200 store result storage djzc:test_dummy spawn_hp int 1 run scoreboard players get @s djzc.test_dummy_def_hp
execute if score @s djzc.test_dummy_def_type matches 0..8 store result storage djzc:test_dummy spawn_type int 1 run scoreboard players get @s djzc.test_dummy_def_type
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] store result storage djzc:test_dummy spawn_hp int 1 run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_hp
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] store result storage djzc:test_dummy spawn_type int 1 run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type