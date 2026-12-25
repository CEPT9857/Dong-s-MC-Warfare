# 安全销毁卧姿压顶载体与潜影贝（先传至虚空再清除，零掉落、零粒子、零音效）
tp @s ~ -2112 ~
execute on passengers run data merge entity @s {DeathLootTable:"minecraft:empty",Silent:1b}
execute on passengers run kill @s
kill @s
