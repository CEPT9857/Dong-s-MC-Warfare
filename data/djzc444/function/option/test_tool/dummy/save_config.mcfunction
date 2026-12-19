# 宏入口：保存控制台配置——保存召唤器模式；有选中假人时把生命值滑块写回其生命上限并回满、应用队伍选项并刷新盔甲换色；提示后随 exit_action 退出对话框
$scoreboard players set @s djzc.test_dummy_mode $(mode)
$scoreboard players set #team djzc.test_dummy_calc $(team)
$execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run scoreboard players set @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_hp $(hp)
$execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run attribute @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] minecraft:max_health base set $(hp)
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] if score #team djzc.test_dummy_calc matches 1 run team join CT @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1]
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] if score #team djzc.test_dummy_calc matches 2 run team join T @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1]
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] if score #team djzc.test_dummy_calc matches 0 run team leave @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1]
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] as @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] run function djzc444:option/test_tool/dummy/heal_self
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run function djzc444:game/lib_armor_sync
$title @s actionbar [{translate:"djzc.msg.test_dummy.prefix",fallback:"[测试假人] ",color:"gold"},{translate:"djzc.msg.test_dummy.saved_config",fallback:"配置已保存。",color:"green"},{text:"  "},{translate:"djzc.msg.test_dummy.spawner_mode.$(mode)",fallback:"假人召唤器模式%1$s","with":["$(mode)"],color:"yellow"}]