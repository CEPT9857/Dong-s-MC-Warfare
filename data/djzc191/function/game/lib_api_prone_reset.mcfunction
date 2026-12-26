# 卧姿静默退出：复位卧姿状态、移除移速修饰符并回收本人的卧姿载体与压顶实体（不播音效）
scoreboard players set @s djzc191.prone 0
scoreboard players set @s djzc191.prone_air 0
attribute @s minecraft:movement_speed modifier remove djzc191:prone_speed
scoreboard players operation #cur_pid djzc191.tmp = @s djzc191.p_uid
execute as @e[type=minecraft:text_display,tag=djzc191.prone_veh] if score @s djzc191.p_uid = #cur_pid djzc191.tmp at @s run function djzc191:game/lib_prone_kill_veh
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run data merge entity @s {DeathLootTable:"minecraft:empty",Silent:1b}
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] if score @s djzc191.p_uid = #cur_pid djzc191.tmp at @s run tp @s ~ -2112 ~
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run kill @s
