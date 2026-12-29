#射线检测 - 分部位判定（与check_large同目录，供枪械弹头命中后调用）
#@s = 命中实体，storage djzc555:raycast result 已写入命中点x/y/z
#把命中点相对实体脚底的高度写入result.part："head"/"body"/"legs"
#仅对#djzc555:humanoid与#djzc555:big_target判定，其余实体不写part（按躯干100%，护甲沿用全身加权）
#阈值单位0.001格：命中高度dy >= 头阈值判头，dy < 腿阈值判腿，其余为躯干
#玩家与假人的睡觉/滑翔/爬行姿态由check_part_lying按身体长轴判定，命中后不再走下方垂直阈值

execute store result score #part_dy djzc555.ray_uid run data get storage djzc555:raycast result.y 1000
execute store result score #part_feet djzc555.ray_uid run data get entity @s Pos[1] 1000
scoreboard players operation #part_dy djzc555.ray_uid -= #part_feet djzc555.ray_uid

scoreboard players set #part_ok djzc555.ray_uid 0
execute if entity @s[type=#djzc555:humanoid] run scoreboard players set #part_ok djzc555.ray_uid 1
execute if entity @s[type=#djzc555:big_target] run scoreboard players set #part_ok djzc555.ray_uid 1
execute if score #part_ok djzc555.ray_uid matches 0 run return 0

#玩家/假人躺平姿态（睡觉/滑翔/爬行）：由check_part_lying按身体长轴判部位并写好result.part，不再走下方垂直阈值
scoreboard players set #part_lying djzc555.ray_uid 0
execute if entity @s[type=minecraft:player] run function djzc555:raycast/internal/check_part_lying
execute if entity @s[type=minecraft:mannequin] run function djzc555:raycast/internal/check_part_lying
execute if score #part_lying djzc555.ray_uid matches 1 run return 0

#标准人形阈值：头≥1.45格、腿<0.75格
scoreboard players set #part_head djzc555.ray_uid 1450
scoreboard players set #part_legs djzc555.ray_uid 750

#人形异形体阈值（按各自碰撞箱高度换算：苦力怕1.7、凋灵骷髅2.4、末影人2.9）
execute if entity @s[type=minecraft:creeper] run scoreboard players set #part_head djzc555.ray_uid 1200
execute if entity @s[type=minecraft:creeper] run scoreboard players set #part_legs djzc555.ray_uid 600
execute if entity @s[type=minecraft:wither_skeleton] run scoreboard players set #part_head djzc555.ray_uid 1800
execute if entity @s[type=minecraft:wither_skeleton] run scoreboard players set #part_legs djzc555.ray_uid 1000
execute if entity @s[type=minecraft:enderman] run scoreboard players set #part_head djzc555.ray_uid 2175
execute if entity @s[type=minecraft:enderman] run scoreboard players set #part_legs djzc555.ray_uid 1218

#大型生物（复用#djzc555:big_target三类标签）：按碰撞箱头顶25%为头、脚底42%为腿换算，新增大型生物需在此补阈值行
execute if entity @s[type=minecraft:camel] run scoreboard players set #part_head djzc555.ray_uid 1781
execute if entity @s[type=minecraft:camel] run scoreboard players set #part_legs djzc555.ray_uid 998
execute if entity @s[type=minecraft:elder_guardian] run scoreboard players set #part_head djzc555.ray_uid 749
execute if entity @s[type=minecraft:elder_guardian] run scoreboard players set #part_legs djzc555.ray_uid 419
execute if entity @s[type=minecraft:iron_golem] run scoreboard players set #part_head djzc555.ray_uid 2025
execute if entity @s[type=minecraft:iron_golem] run scoreboard players set #part_legs djzc555.ray_uid 1134
execute if entity @s[type=minecraft:ravager] run scoreboard players set #part_head djzc555.ray_uid 1650
execute if entity @s[type=minecraft:ravager] run scoreboard players set #part_legs djzc555.ray_uid 924
execute if entity @s[type=minecraft:warden] run scoreboard players set #part_head djzc555.ray_uid 2175
execute if entity @s[type=minecraft:warden] run scoreboard players set #part_legs djzc555.ray_uid 1218
execute if entity @s[type=minecraft:wither] run scoreboard players set #part_head djzc555.ray_uid 2625
execute if entity @s[type=minecraft:wither] run scoreboard players set #part_legs djzc555.ray_uid 1470
execute if entity @s[type=minecraft:ghast] run scoreboard players set #part_head djzc555.ray_uid 3000
execute if entity @s[type=minecraft:ghast] run scoreboard players set #part_legs djzc555.ray_uid 1680
execute if entity @s[type=minecraft:happy_ghast] run scoreboard players set #part_head djzc555.ray_uid 3000
execute if entity @s[type=minecraft:happy_ghast] run scoreboard players set #part_legs djzc555.ray_uid 1680
execute if entity @s[type=minecraft:giant] run scoreboard players set #part_head djzc555.ray_uid 9000
execute if entity @s[type=minecraft:giant] run scoreboard players set #part_legs djzc555.ray_uid 5040
execute if entity @s[type=minecraft:ender_dragon] run scoreboard players set #part_head djzc555.ray_uid 6000
execute if entity @s[type=minecraft:ender_dragon] run scoreboard players set #part_legs djzc555.ray_uid 3360

#三段判定：默认躯干，命中高度达到头阈值判头、低于腿阈值判腿
data modify storage djzc555:raycast result.part set value "body"
execute if score #part_dy djzc555.ray_uid >= #part_head djzc555.ray_uid run data modify storage djzc555:raycast result.part set value "head"
execute if score #part_dy djzc555.ray_uid < #part_legs djzc555.ray_uid run data modify storage djzc555:raycast result.part set value "legs"
