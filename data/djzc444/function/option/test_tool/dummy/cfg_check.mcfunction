# 创造模式玩家或debug模式玩家可配置测试假人
execute if entity @s[gamemode=creative] run tag @s add djzc.test_dummy_cfg
execute if score debug djzc.option matches 1 unless entity @s[gamemode=spectator] run tag @s add djzc.test_dummy_cfg