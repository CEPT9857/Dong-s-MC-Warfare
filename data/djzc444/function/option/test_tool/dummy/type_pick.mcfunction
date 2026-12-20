# 宏入口：有选中假人时将其兵种改为type并刷新控制台；没有选中假人时按控制台当前模式和生命值，以召唤器模式放置该兵种的假人并自动选中；无论是否选中都把选择的兵种记为玩家默认假人兵种
$scoreboard players set @s djzc.test_dummy_def_type $(type)
$execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run scoreboard players set @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type $(type)
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] as @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] at @s run function djzc444:option/test_tool/dummy/type_apply
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run function djzc444:option/test_tool/dummy/config_router
$execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run scoreboard players set @s djzc.test_dummy_mode $(mode)
$execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run data modify storage djzc:test_dummy spawn_hp set value $(hp)
$execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run data modify storage djzc:test_dummy spawn_type set value $(type)
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run function djzc444:option/test_tool/dummy/spawner_dispatch
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run function djzc444:option/test_tool/dummy/select_new