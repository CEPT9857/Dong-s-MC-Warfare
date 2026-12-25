# 初始化卧姿载体（text_display）并挂载隐形微缩潜影贝（禁用掉落 + 免疫弹道射线）
tag @s add djzc191.prone_veh
tag @s add djzc191.prone_this
execute summon minecraft:shulker run ride @s mount @e[type=minecraft:text_display,tag=djzc191.prone_this,limit=1]
tag @s remove djzc191.prone_this
execute on passengers run data merge entity @s {Tags:["djzc191.prone_cap","djzc555.ray_marker"],Silent:1b,Invulnerable:1b,DeathLootTable:"minecraft:empty",PersistenceRequired:1b,NoAI:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:invisibility",amplifier:0b,duration:-1,show_particles:0b}],attributes:[{id:"minecraft:scale",base:0.40d}]}
scoreboard players operation @s djzc191.p_uid = #cur_pid djzc191.tmp
execute on passengers run scoreboard players operation @s djzc191.p_uid = #cur_pid djzc191.tmp
execute on passengers run team join djzc191_prone @s
