# 191世界残留静默清理：在飞弹头、卧姿状态与载体/压顶实体、左键交互实体（不播报不发音效）
# 在飞弹头（marker）
execute in minecraft:overworld run kill @e[type=minecraft:marker,tag=djzc191.bullet]
execute in minecraft:the_nether run kill @e[type=minecraft:marker,tag=djzc191.bullet]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=djzc191.bullet]
# 卧姿玩家静默退出
execute as @a[scores={djzc191.prone=1}] at @s run function djzc191:game/lib_api_prone_reset
# 兜底清扫全部卧姿载体与压顶实体（零掉落零音效）
execute in minecraft:overworld as @e[type=minecraft:text_display,tag=djzc191.prone_veh] at @s run function djzc191:game/lib_prone_kill_veh
execute in minecraft:the_nether as @e[type=minecraft:text_display,tag=djzc191.prone_veh] at @s run function djzc191:game/lib_prone_kill_veh
execute in minecraft:the_end as @e[type=minecraft:text_display,tag=djzc191.prone_veh] at @s run function djzc191:game/lib_prone_kill_veh
execute in minecraft:overworld as @e[type=minecraft:shulker,tag=djzc191.prone_cap] run data merge entity @s {DeathLootTable:"minecraft:empty",Silent:1b}
execute in minecraft:the_nether as @e[type=minecraft:shulker,tag=djzc191.prone_cap] run data merge entity @s {DeathLootTable:"minecraft:empty",Silent:1b}
execute in minecraft:the_end as @e[type=minecraft:shulker,tag=djzc191.prone_cap] run data merge entity @s {DeathLootTable:"minecraft:empty",Silent:1b}
execute in minecraft:overworld as @e[type=minecraft:shulker,tag=djzc191.prone_cap] at @s run tp @s ~ -2112 ~
execute in minecraft:the_nether as @e[type=minecraft:shulker,tag=djzc191.prone_cap] at @s run tp @s ~ -2112 ~
execute in minecraft:the_end as @e[type=minecraft:shulker,tag=djzc191.prone_cap] at @s run tp @s ~ -2112 ~
execute in minecraft:overworld as @e[type=minecraft:shulker,tag=djzc191.prone_cap] run kill @s
execute in minecraft:the_nether as @e[type=minecraft:shulker,tag=djzc191.prone_cap] run kill @s
execute in minecraft:the_end as @e[type=minecraft:shulker,tag=djzc191.prone_cap] run kill @s
# 左键交互实体（实验性全自动模式）
execute in minecraft:overworld run kill @e[type=minecraft:interaction,tag=djzc191.ie_lc]
execute in minecraft:the_nether run kill @e[type=minecraft:interaction,tag=djzc191.ie_lc]
execute in minecraft:the_end run kill @e[type=minecraft:interaction,tag=djzc191.ie_lc]
