# 将玩家全身装备和主副手复制给选中假人
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.head from entity @s armor.head
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.chest from entity @s armor.chest
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.legs from entity @s armor.legs
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.feet from entity @s armor.feet
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.mainhand from entity @s weapon.mainhand
item replace entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.offhand from entity @s weapon.offhand
function djzc444:option/test_tool/dummy/config_router