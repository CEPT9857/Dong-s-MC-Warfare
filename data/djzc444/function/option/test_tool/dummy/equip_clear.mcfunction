# 清空选中假人的全部装备
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.head with air
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.chest with air
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.legs with air
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.feet with air
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.mainhand with air
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.offhand with air
function djzc444:option/test_tool/dummy/config_router