# 宏入口：保存控制台配置——保存召唤器模式；有选中假人时把生命值滑块写回其生命上限并回满、把兵种同步为玩家默认假人兵种（djzc.test_dummy_def_type）、应用队伍选项并刷新盔甲换色，没有选中假人时把生命值滑块保存为玩家默认假人生命上限（djzc.test_dummy_def_hp）；提示后随 exit_action 退出对话框
$scoreboard players set @s djzc.test_dummy_mode $(mode)
$scoreboard players set #team djzc.test_dummy_calc $(team)
# 有选中假人时把其兵种同步保存为玩家默认假人兵种（djzc.test_dummy_def_type）
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] store result score @s djzc.test_dummy_def_type run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type
$execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run scoreboard players set @s djzc.test_dummy_def_hp $(hp)
$execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run scoreboard players set @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_hp $(hp)
$execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run attribute @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] minecraft:max_health base set $(hp)
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] if score #team djzc.test_dummy_calc matches 1 run team join CT @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1]
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] if score #team djzc.test_dummy_calc matches 2 run team join T @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1]
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] if score #team djzc.test_dummy_calc matches 0 run team leave @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1]
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] as @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] run function djzc444:option/test_tool/dummy/heal_self
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run function djzc444:game/lib_armor_sync
$data modify storage djzc:test_dummy msg_mode set value $(mode)
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] store result storage djzc:test_dummy uid int 1 run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_uid
function djzc444:option/test_tool/dummy/save_config_msg with storage djzc:test_dummy