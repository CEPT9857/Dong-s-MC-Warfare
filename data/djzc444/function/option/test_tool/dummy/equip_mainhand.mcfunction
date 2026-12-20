# 将玩家主手物品放入选中假人的主手槽
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.mainhand from entity @s weapon.mainhand
function djzc444:option/test_tool/dummy/config_router