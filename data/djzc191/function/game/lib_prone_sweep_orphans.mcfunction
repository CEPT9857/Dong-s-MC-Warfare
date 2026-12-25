# 清理无主卧姿压顶实体（防止玩家离线、死亡或跨维度残留）
execute as @e[type=minecraft:text_display,tag=djzc191.prone_veh] at @s unless entity @a[scores={djzc191.prone=1},distance=..10] run function djzc191:game/lib_prone_kill_veh
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] at @s unless entity @a[scores={djzc191.prone=1},distance=..10] run data merge entity @s {DeathLootTable:"minecraft:empty",Silent:1b}
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] at @s unless entity @a[scores={djzc191.prone=1},distance=..10] run tp @s ~ -2112 ~
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] at @s unless entity @a[scores={djzc191.prone=1},distance=..10] run kill @s
