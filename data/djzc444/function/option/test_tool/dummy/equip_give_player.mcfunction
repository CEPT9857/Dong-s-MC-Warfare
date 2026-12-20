# 用选中假人的装备覆盖玩家对应装备槽
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
item replace entity @s armor.head from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.head
item replace entity @s armor.chest from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.chest
item replace entity @s armor.legs from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.legs
item replace entity @s armor.feet from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.feet
item replace entity @s weapon.mainhand from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.mainhand
item replace entity @s weapon.offhand from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.offhand
function djzc444:option/test_tool/dummy/config_router