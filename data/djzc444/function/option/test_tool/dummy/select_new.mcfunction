# 无选中假人时生成新假人后，把刚生成的假人设为选中并刷新控制台
tag @e[type=mannequin,tag=djzc.test_dummy_sel] remove djzc.test_dummy_sel
execute as @e[type=mannequin,tag=djzc.test_dummy] if score @s djzc.test_dummy_uid = #next djzc.test_dummy_uid run tag @s add djzc.test_dummy_sel
function djzc444:option/test_tool/dummy/config_router