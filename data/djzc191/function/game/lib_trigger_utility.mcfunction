# 创造模式枪匠台快捷工具触发器（1=弹匣x4, 2=防弹全甲, 3=对比靶, 4=百米靶场, 5=弹道遥测）
scoreboard players operation #u_cmd djzc191.tmp = @s djzc191_util
scoreboard players set @s djzc191_util 0
scoreboard players enable @s djzc191_util
dialog clear @s
execute if entity @s[gamemode=creative] if score #u_cmd djzc191.tmp matches 1 run function djzc191:weapon/give_mag
execute if entity @s[gamemode=creative] if score #u_cmd djzc191.tmp matches 2 run function djzc191:weapon/give_ballistic_armor
execute if entity @s[gamemode=creative] if score #u_cmd djzc191.tmp matches 3 run function djzc191:game/lib_combat_spawn_test_dummies
execute if entity @s[gamemode=creative] if score #u_cmd djzc191.tmp matches 4 run function djzc191:game/lib_combat_spawn_range_targets
execute if score #u_cmd djzc191.tmp matches 5 run function djzc191:game/lib_ballistics_toggle_telemetry

execute if entity @s[gamemode=creative] if score #u_cmd djzc191.tmp matches 6 run function djzc191:game/lib_combat_clear_bullets

execute if entity @s[gamemode=creative] if score #u_cmd djzc191.tmp matches 7 run function djzc191:weapon/give_ammo
