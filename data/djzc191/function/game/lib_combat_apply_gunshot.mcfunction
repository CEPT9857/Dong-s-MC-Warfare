# 统一终端动能伤害 & GA 141-2010 全七级防弹对抗结算（1–6级 + 特殊级 VII / GJB 4300A Ⅲ级）
scoreboard players set #djzc191_is_living djzc191.tmp 0
scoreboard players set #djzc191_hp_pre djzc191.tmp 0
execute if data entity @s Health run scoreboard players set #djzc191_is_living djzc191.tmp 1
execute if score #djzc191_is_living djzc191.tmp matches 1 store result score #djzc191_hp_pre djzc191.tmp run data get entity @s Health 1000
execute if score #djzc191_is_living djzc191.tmp matches 1 if score #djzc191_hp_pre djzc191.tmp matches ..0 run return 0

# 1. 数据驱动终端动能基础伤害：D_base = dmg0 * (v_final^2 / ref_v2) / 1000
scoreboard players operation #v_imp djzc191.tmp = #tel_sqrt_x djzc191.tmp
scoreboard players operation #v_imp djzc191.tmp /= #c25 djzc191.tmp
execute if score #v_imp djzc191.tmp matches 1200.. run scoreboard players set #v_imp djzc191.tmp 1200
scoreboard players operation #ke_num djzc191.tmp = #v_imp djzc191.tmp
scoreboard players operation #ke_num djzc191.tmp *= #v_imp djzc191.tmp
execute unless score #tel_ref_v2 djzc191.tmp matches 1.. run scoreboard players set #tel_ref_v2 djzc191.tmp 846
execute unless score #tel_dmg0 djzc191.tmp matches 1.. run scoreboard players set #tel_dmg0 djzc191.tmp 1600
execute unless score #tel_ap_div djzc191.tmp matches 1.. run scoreboard players set #tel_ap_div djzc191.tmp 1
execute unless score #tel_ap_cap djzc191.tmp matches 1.. run scoreboard players set #tel_ap_cap djzc191.tmp 100
scoreboard players operation #ke_1000 djzc191.tmp = #ke_num djzc191.tmp
scoreboard players operation #ke_1000 djzc191.tmp /= #tel_ref_v2 djzc191.tmp
scoreboard players operation #dmg_100 djzc191.tmp = #ke_1000 djzc191.tmp
scoreboard players operation #dmg_100 djzc191.tmp *= #tel_dmg0 djzc191.tmp
scoreboard players operation #dmg_100 djzc191.tmp /= #c1000 djzc191.tmp
execute if score #dmg_100 djzc191.tmp matches ..50 run scoreboard players set #dmg_100 djzc191.tmp 50

# 2. 统计4槽位 GA 141-2010 防弹等级 (1–6级 + 7级特殊级)，按 5:8:6:4 材料权重计算综合减伤
scoreboard players set #bp_head djzc191.tmp 0
scoreboard players set #bp_chest djzc191.tmp 0
scoreboard players set #bp_legs djzc191.tmp 0
scoreboard players set #bp_feet djzc191.tmp 0
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] run scoreboard players set #bp_head djzc191.tmp 4
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] run scoreboard players set #bp_head djzc191.tmp 8
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] run scoreboard players set #bp_head djzc191.tmp 12
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] run scoreboard players set #bp_head djzc191.tmp 16
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] run scoreboard players set #bp_head djzc191.tmp 24
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] run scoreboard players set #bp_head djzc191.tmp 76
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] run scoreboard players set #bp_head djzc191.tmp 86
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] run scoreboard players set #bp_chest djzc191.tmp 4
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] run scoreboard players set #bp_chest djzc191.tmp 8
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] run scoreboard players set #bp_chest djzc191.tmp 12
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] run scoreboard players set #bp_chest djzc191.tmp 16
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] run scoreboard players set #bp_chest djzc191.tmp 24
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] run scoreboard players set #bp_chest djzc191.tmp 76
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] run scoreboard players set #bp_chest djzc191.tmp 86
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] run scoreboard players set #bp_legs djzc191.tmp 4
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] run scoreboard players set #bp_legs djzc191.tmp 8
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] run scoreboard players set #bp_legs djzc191.tmp 12
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] run scoreboard players set #bp_legs djzc191.tmp 16
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] run scoreboard players set #bp_legs djzc191.tmp 24
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] run scoreboard players set #bp_legs djzc191.tmp 76
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] run scoreboard players set #bp_legs djzc191.tmp 86
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] run scoreboard players set #bp_feet djzc191.tmp 4
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] run scoreboard players set #bp_feet djzc191.tmp 8
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] run scoreboard players set #bp_feet djzc191.tmp 12
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] run scoreboard players set #bp_feet djzc191.tmp 16
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] run scoreboard players set #bp_feet djzc191.tmp 24
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] run scoreboard players set #bp_feet djzc191.tmp 76
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] run scoreboard players set #bp_feet djzc191.tmp 86

scoreboard players set #c4 djzc191.tmp 4
scoreboard players set #c6 djzc191.tmp 6
scoreboard players set #c8 djzc191.tmp 8
scoreboard players set #c23 djzc191.tmp 23
scoreboard players operation #bp_head djzc191.tmp *= #c5 djzc191.tmp
scoreboard players operation #bp_chest djzc191.tmp *= #c8 djzc191.tmp
scoreboard players operation #bp_legs djzc191.tmp *= #c6 djzc191.tmp
scoreboard players operation #bp_feet djzc191.tmp *= #c4 djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp = #bp_head djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp += #bp_chest djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp += #bp_legs djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp += #bp_feet djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp /= #c23 djzc191.tmp

scoreboard players set #djzc191_bp_lvl djzc191.tmp 0
execute if score #red_pct djzc191.tmp matches 1.. run scoreboard players set #djzc191_bp_lvl djzc191.tmp 1

# 3. 按弹种穿甲参数缩放并封顶减伤（5.8mm: /1 cap 100%; 12.7mm 反器材: /3 cap 38%）
scoreboard players operation #red_pct djzc191.tmp /= #tel_ap_div djzc191.tmp
execute if score #red_pct djzc191.tmp > #tel_ap_cap djzc191.tmp run scoreboard players operation #red_pct djzc191.tmp = #tel_ap_cap djzc191.tmp
scoreboard players operation #tel_red_pct djzc191.tmp = #red_pct djzc191.tmp

scoreboard players set #mult_pct djzc191.tmp 100
scoreboard players operation #mult_pct djzc191.tmp -= #red_pct djzc191.tmp
scoreboard players operation #dmg_100 djzc191.tmp *= #mult_pct djzc191.tmp
scoreboard players operation #dmg_100 djzc191.tmp /= #c100 djzc191.tmp
execute if score #dmg_100 djzc191.tmp matches ..50 run scoreboard players set #dmg_100 djzc191.tmp 50

execute store result storage djzc191:dmg val float 0.01 run scoreboard players get #dmg_100 djzc191.tmp
scoreboard players set #djzc191_has_shooter djzc191.tmp 0
execute if entity @a[tag=djzc191.shooter] run scoreboard players set #djzc191_has_shooter djzc191.tmp 1
scoreboard players set #djzc191_hit_ok djzc191.tmp 0
execute if score #djzc191_has_shooter djzc191.tmp matches 1 store success score #djzc191_hit_ok djzc191.tmp run function djzc191:game/lib_combat_deal_dmg_by with storage djzc191:dmg
execute if score #djzc191_has_shooter djzc191.tmp matches 0 store success score #djzc191_hit_ok djzc191.tmp run function djzc191:game/lib_combat_deal_dmg_raw with storage djzc191:dmg
execute unless score #djzc191_hit_ok djzc191.tmp matches 1 run return 0

# 4. 差异化受击视听反馈
execute if score #djzc191_bp_lvl djzc191.tmp matches 0 as @a[tag=djzc191.shooter,limit=1] at @s run playsound djzc191:weapon.qbz191.hit_flesh player @s ~ ~ ~ 0.85 1.0
execute if score #djzc191_bp_lvl djzc191.tmp matches 0 at @s run particle minecraft:dust{color:[0.85,0.08,0.08],scale:0.85} ~ ~1.1 ~ 0.18 0.25 0.18 0.02 6
execute if score #djzc191_bp_lvl djzc191.tmp matches 0 at @s run particle minecraft:damage_indicator ~ ~1.1 ~ 0.15 0.2 0.15 0.05 2
execute if score #djzc191_bp_lvl djzc191.tmp matches 1.. as @a[tag=djzc191.shooter,limit=1] at @s run playsound djzc191:weapon.qbz191.hit_armor player @s ~ ~ ~ 0.88 1.0
execute if score #djzc191_bp_lvl djzc191.tmp matches 1.. at @s run playsound djzc191:weapon.qbz191.hit_armor player @a[distance=..24,tag=!djzc191.shooter] ~ ~1.0 ~ 0.80 1.0
execute if score #djzc191_bp_lvl djzc191.tmp matches 1.. at @s run particle minecraft:crit ~ ~1.1 ~ 0.25 0.32 0.25 0.22 8

# 5. 击杀确认判定（同步导出 #tel_killed 供遥测标记「消灭」，并检测 QBU-201 未一击必杀成就）
scoreboard players set #djzc191_hp_post djzc191.tmp 0
scoreboard players set #tel_killed djzc191.tmp 0
execute if score #djzc191_is_living djzc191.tmp matches 1 if entity @s if data entity @s Health store result score #djzc191_hp_post djzc191.tmp run data get entity @s Health 1000
execute if score #djzc191_is_living djzc191.tmp matches 1 if score #djzc191_hp_pre djzc191.tmp matches 1.. if score #djzc191_hp_post djzc191.tmp matches ..0 run scoreboard players set #tel_killed djzc191.tmp 1
execute if score #djzc191_is_living djzc191.tmp matches 1 if score #djzc191_hp_pre djzc191.tmp matches 1.. unless entity @s run scoreboard players set #tel_killed djzc191.tmp 1
execute if score #tel_killed djzc191.tmp matches 1 as @a[tag=djzc191.shooter,limit=1] at @s run playsound djzc191:weapon.qbz191.kill player @s ~ ~ ~ 0.90 1.0
execute if score #djzc191_is_living djzc191.tmp matches 1 if score #tel_killed djzc191.tmp matches 0 if score #tel_cal djzc191.tmp matches 127 run advancement grant @a[tag=djzc191.shooter] only djzc191:one_shot_fail
return 1
