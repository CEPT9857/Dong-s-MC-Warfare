# 生成前准备：有选中假人时以其生命上限和兵种作为模板，没有选中假人时用200HP无兵种
data modify storage djzc:test_dummy spawn_hp set value 200
data modify storage djzc:test_dummy spawn_type set value 0
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] store result storage djzc:test_dummy spawn_hp int 1 run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_hp
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] store result storage djzc:test_dummy spawn_type int 1 run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type