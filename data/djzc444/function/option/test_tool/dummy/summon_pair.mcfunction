#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 宏函数：在当前执行位置生成mannequin假人与同位置交互实体，绑定编号、生命和兵种编号，并自动加入召唤者相反阵营
# 参数来自storage djzc:test_dummy的spawn_hp和spawn_type；临时标签djzc.test_dummy_new由调用方收尾时清除
scoreboard players add #next djzc.test_dummy_uid 1
$scoreboard players set #prev djzc.test_dummy_calc $(spawn_hp)
scoreboard players operation #prev djzc.test_dummy_calc *= #ten djzc.test_dummy_calc
$summon minecraft:mannequin ~ ~ ~ {Tags:["djzc.test_dummy","djzc.test_dummy_new"],NoGravity:1b,immovable:1b,hide_description:1b,Silent:1b,CustomNameVisible:1b,attributes:[{id:"minecraft:max_health",base:$(spawn_hp).0d},{id:"minecraft:knockback_resistance",base:1.0d},{id:"minecraft:explosion_knockback_resistance",base:1.0d}],Health:$(spawn_hp).0f}
summon minecraft:interaction ~ ~ ~ {Tags:["djzc.test_dummy_hit","djzc.test_dummy_new"],width:0.0f,height:0.0f,response:1b}
$scoreboard players set @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] djzc.test_dummy_hp $(spawn_hp)
scoreboard players operation @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] djzc.test_dummy_prev = #prev djzc.test_dummy_calc
$scoreboard players set @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] djzc.test_dummy_type $(spawn_type)
scoreboard players operation @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] djzc.test_dummy_uid = #next djzc.test_dummy_uid
execute store result storage djzc:test_dummy_hit uid int 1 run scoreboard players get #next djzc.test_dummy_uid
data modify storage djzc:test_dummy_hit hm set from storage djzc:test_dummy spawn_hp
execute as @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] run function djzc444:option/test_tool/dummy/heal_apply with storage djzc:test_dummy_hit
scoreboard players operation @e[type=interaction,tag=djzc.test_dummy_new,limit=1] djzc.test_dummy_uid = #next djzc.test_dummy_uid
# 初始化配对交互实体镜像数据（上次生命×10与生命上限），保证首tick前阵亡也能按镜像播报
scoreboard players operation @e[type=interaction,tag=djzc.test_dummy_new,limit=1] djzc.test_dummy_last = #prev djzc.test_dummy_calc
$scoreboard players set @e[type=interaction,tag=djzc.test_dummy_new,limit=1] djzc.test_dummy_max $(spawn_hp)
execute if entity @s[team=CT] run team join T @e[type=mannequin,tag=djzc.test_dummy_new,limit=1]
execute if entity @s[team=T] run team join CT @e[type=mannequin,tag=djzc.test_dummy_new,limit=1]