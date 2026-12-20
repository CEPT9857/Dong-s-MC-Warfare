# 按trigger值(40-48)修改选中假人的兵种并刷新配置对话框
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
scoreboard players operation #type djzc.test_dummy_calc = @s djzc.test_dummy
scoreboard players operation #type djzc.test_dummy_calc -= #forty djzc.test_dummy_calc
scoreboard players operation @s djzc.test_dummy_def_type = #type djzc.test_dummy_calc
execute as @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] run scoreboard players operation @s djzc.test_dummy_type = #type djzc.test_dummy_calc
execute as @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] at @s run function djzc444:option/test_tool/dummy/type_apply
function djzc444:option/test_tool/dummy/config_router