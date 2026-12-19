# 按trigger值分发测试假人菜单与控制台操作
execute unless entity @s[gamemode=creative] unless score debug djzc.option matches 1 run scoreboard players reset @s djzc.test_dummy
execute unless entity @s[gamemode=creative] unless score debug djzc.option matches 1 run return 0
execute if score @s djzc.test_dummy matches 1 run function djzc444:option/test_tool/dummy/equip_head
execute if score @s djzc.test_dummy matches 2 run function djzc444:option/test_tool/dummy/equip_chest
execute if score @s djzc.test_dummy matches 3 run function djzc444:option/test_tool/dummy/equip_legs
execute if score @s djzc.test_dummy matches 4 run function djzc444:option/test_tool/dummy/equip_feet
execute if score @s djzc.test_dummy matches 5 run function djzc444:option/test_tool/dummy/equip_mainhand
execute if score @s djzc.test_dummy matches 6 run function djzc444:option/test_tool/dummy/equip_offhand
execute if score @s djzc.test_dummy matches 7 run function djzc444:option/test_tool/dummy/equip_copy
execute if score @s djzc.test_dummy matches 8 run function djzc444:option/test_tool/dummy/equip_give_player
execute if score @s djzc.test_dummy matches 9 run function djzc444:option/test_tool/dummy/equip_clear
execute if score @s djzc.test_dummy matches 10 run function djzc444:option/test_tool/dummy/heal_one
execute if score @s djzc.test_dummy matches 11 run function djzc444:option/test_tool/dummy/team_ct
execute if score @s djzc.test_dummy matches 12 run function djzc444:option/test_tool/dummy/team_t
execute if score @s djzc.test_dummy matches 13 run function djzc444:option/test_tool/dummy/team_none
execute if score @s djzc.test_dummy matches 14 run function djzc444:option/test_tool/dummy/remove_one
execute if score @s djzc.test_dummy matches 15 run function djzc444:option/test_tool/dummy/menu
execute if score @s djzc.test_dummy matches 21 run function djzc444:option/test_tool/dummy/spawn
execute if score @s djzc.test_dummy matches 22 run function djzc444:option/test_tool/dummy/spawn_20
execute if score @s djzc.test_dummy matches 23 run function djzc444:option/test_tool/dummy/heal_all
execute if score @s djzc.test_dummy matches 24 run function djzc444:option/test_tool/dummy/clear
execute if score @s djzc.test_dummy matches 25 run function djzc444:option/test_tool/dummy/spawner_give
execute if score @s djzc.test_dummy matches 40..48 run function djzc444:option/test_tool/dummy/change_type
scoreboard players reset @s djzc.test_dummy