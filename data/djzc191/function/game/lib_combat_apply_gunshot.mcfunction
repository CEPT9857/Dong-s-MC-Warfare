# 统一终端动能伤害 & GA 141-2010 全七级防弹对抗结算（1–6级 + 特殊级 VII / GJB 4300A Ⅲ级；含原版盔甲材质固有等级兜底）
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

# 1.5 部位伤害倍率：djzc555 部位检测写入 result.part（头200%、躯干100%、腿50%，未分类实体按100%）
scoreboard players set #part_mult djzc191.tmp 100
execute if data storage djzc555:raycast result{part:"head"} run scoreboard players set #part_mult djzc191.tmp 200
execute if data storage djzc555:raycast result{part:"legs"} run scoreboard players set #part_mult djzc191.tmp 50
scoreboard players operation #dmg_100 djzc191.tmp *= #part_mult djzc191.tmp
scoreboard players operation #dmg_100 djzc191.tmp /= #c100 djzc191.tmp

# 2. 统计4槽位 GA 141-2010 防弹等级 (1–6级 + 7级特殊级)，分部位命中按部位取甲，未分类实体按 5:8:6:4 材料权重综合减伤；材质固有等级与防弹附魔取较高者
# 材质固有防弹等级兜底：锁链1级、铁2级、钻石3级、下界合金4级（皮革/金/纸/其他0级）
# 冬战原版盔甲细分：默认套6级、轻型铁甲5级、纯铁甲2级、防化服铁件1级、纸防毒面具0级、下界合金重装7级
# 防弹保护附魔1~7级仍按4/8/12/16/24/76/86折算，与材质固有等级取较高者
scoreboard players set #bp_head djzc191.tmp 0
scoreboard players set #bp_chest djzc191.tmp 0
scoreboard players set #bp_legs djzc191.tmp 0
scoreboard players set #bp_feet djzc191.tmp 0
execute if items entity @s armor.head minecraft:chainmail_helmet run scoreboard players set #bp_head djzc191.tmp 4
execute if items entity @s armor.head minecraft:iron_helmet run scoreboard players set #bp_head djzc191.tmp 8
execute if items entity @s armor.head minecraft:iron_helmet if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"minecraft:protection",levels:{min:1}}]] run scoreboard players set #bp_head djzc191.tmp 12
scoreboard players set #bp_chem djzc191.tmp 0
execute if items entity @s armor.head minecraft:iron_helmet store result score #bp_chem djzc191.tmp run data get entity @s equipment.head.components."minecraft:enchantments"."djzc444:chemical_protection" 1
execute if items entity @s armor.head minecraft:iron_helmet if score #bp_chem djzc191.tmp matches 1.. run scoreboard players set #bp_head djzc191.tmp 4
execute if items entity @s armor.head minecraft:diamond_helmet run scoreboard players set #bp_head djzc191.tmp 12
execute if items entity @s armor.head minecraft:netherite_helmet run scoreboard players set #bp_head djzc191.tmp 16
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] if score #bp_head djzc191.tmp matches ..3 run scoreboard players set #bp_head djzc191.tmp 4
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] if score #bp_head djzc191.tmp matches ..7 run scoreboard players set #bp_head djzc191.tmp 8
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] if score #bp_head djzc191.tmp matches ..11 run scoreboard players set #bp_head djzc191.tmp 12
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] if score #bp_head djzc191.tmp matches ..15 run scoreboard players set #bp_head djzc191.tmp 16
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] if score #bp_head djzc191.tmp matches ..23 run scoreboard players set #bp_head djzc191.tmp 24
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] if score #bp_head djzc191.tmp matches ..75 run scoreboard players set #bp_head djzc191.tmp 76
execute if items entity @s armor.head *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] if score #bp_head djzc191.tmp matches ..85 run scoreboard players set #bp_head djzc191.tmp 86
execute if items entity @s armor.chest minecraft:chainmail_chestplate run scoreboard players set #bp_chest djzc191.tmp 4
execute if items entity @s armor.chest minecraft:iron_chestplate run scoreboard players set #bp_chest djzc191.tmp 8
execute if items entity @s armor.chest minecraft:iron_chestplate if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"minecraft:protection",levels:{min:1}}]] run scoreboard players set #bp_chest djzc191.tmp 12
scoreboard players set #bp_chem djzc191.tmp 0
execute if items entity @s armor.chest minecraft:iron_chestplate store result score #bp_chem djzc191.tmp run data get entity @s equipment.chest.components."minecraft:enchantments"."djzc444:chemical_protection" 1
execute if items entity @s armor.chest minecraft:iron_chestplate if score #bp_chem djzc191.tmp matches 1.. run scoreboard players set #bp_chest djzc191.tmp 4
execute if items entity @s armor.chest minecraft:diamond_chestplate run scoreboard players set #bp_chest djzc191.tmp 12
execute if items entity @s armor.chest minecraft:netherite_chestplate run scoreboard players set #bp_chest djzc191.tmp 16
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] if score #bp_chest djzc191.tmp matches ..3 run scoreboard players set #bp_chest djzc191.tmp 4
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] if score #bp_chest djzc191.tmp matches ..7 run scoreboard players set #bp_chest djzc191.tmp 8
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] if score #bp_chest djzc191.tmp matches ..11 run scoreboard players set #bp_chest djzc191.tmp 12
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] if score #bp_chest djzc191.tmp matches ..15 run scoreboard players set #bp_chest djzc191.tmp 16
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] if score #bp_chest djzc191.tmp matches ..23 run scoreboard players set #bp_chest djzc191.tmp 24
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] if score #bp_chest djzc191.tmp matches ..75 run scoreboard players set #bp_chest djzc191.tmp 76
execute if items entity @s armor.chest *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] if score #bp_chest djzc191.tmp matches ..85 run scoreboard players set #bp_chest djzc191.tmp 86
execute if items entity @s armor.legs minecraft:chainmail_leggings run scoreboard players set #bp_legs djzc191.tmp 4
execute if items entity @s armor.legs minecraft:iron_leggings run scoreboard players set #bp_legs djzc191.tmp 8
execute if items entity @s armor.legs minecraft:iron_leggings if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"minecraft:protection",levels:{min:1}}]] run scoreboard players set #bp_legs djzc191.tmp 12
scoreboard players set #bp_chem djzc191.tmp 0
execute if items entity @s armor.legs minecraft:iron_leggings store result score #bp_chem djzc191.tmp run data get entity @s equipment.legs.components."minecraft:enchantments"."djzc444:chemical_protection" 1
execute if items entity @s armor.legs minecraft:iron_leggings if score #bp_chem djzc191.tmp matches 1.. run scoreboard players set #bp_legs djzc191.tmp 4
execute if items entity @s armor.legs minecraft:diamond_leggings run scoreboard players set #bp_legs djzc191.tmp 12
execute if items entity @s armor.legs minecraft:netherite_leggings run scoreboard players set #bp_legs djzc191.tmp 16
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] if score #bp_legs djzc191.tmp matches ..3 run scoreboard players set #bp_legs djzc191.tmp 4
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] if score #bp_legs djzc191.tmp matches ..7 run scoreboard players set #bp_legs djzc191.tmp 8
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] if score #bp_legs djzc191.tmp matches ..11 run scoreboard players set #bp_legs djzc191.tmp 12
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] if score #bp_legs djzc191.tmp matches ..15 run scoreboard players set #bp_legs djzc191.tmp 16
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] if score #bp_legs djzc191.tmp matches ..23 run scoreboard players set #bp_legs djzc191.tmp 24
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] if score #bp_legs djzc191.tmp matches ..75 run scoreboard players set #bp_legs djzc191.tmp 76
execute if items entity @s armor.legs *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] if score #bp_legs djzc191.tmp matches ..85 run scoreboard players set #bp_legs djzc191.tmp 86
execute if items entity @s armor.feet minecraft:chainmail_boots run scoreboard players set #bp_feet djzc191.tmp 4
execute if items entity @s armor.feet minecraft:iron_boots run scoreboard players set #bp_feet djzc191.tmp 8
execute if items entity @s armor.feet minecraft:iron_boots if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"minecraft:protection",levels:{min:1}}]] run scoreboard players set #bp_feet djzc191.tmp 12
scoreboard players set #bp_chem djzc191.tmp 0
execute if items entity @s armor.feet minecraft:iron_boots store result score #bp_chem djzc191.tmp run data get entity @s equipment.feet.components."minecraft:enchantments"."djzc444:chemical_protection" 1
execute if items entity @s armor.feet minecraft:iron_boots if score #bp_chem djzc191.tmp matches 1.. run scoreboard players set #bp_feet djzc191.tmp 4
execute if items entity @s armor.feet minecraft:diamond_boots run scoreboard players set #bp_feet djzc191.tmp 12
execute if items entity @s armor.feet minecraft:netherite_boots run scoreboard players set #bp_feet djzc191.tmp 16
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] if score #bp_feet djzc191.tmp matches ..3 run scoreboard players set #bp_feet djzc191.tmp 4
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] if score #bp_feet djzc191.tmp matches ..7 run scoreboard players set #bp_feet djzc191.tmp 8
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] if score #bp_feet djzc191.tmp matches ..11 run scoreboard players set #bp_feet djzc191.tmp 12
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] if score #bp_feet djzc191.tmp matches ..15 run scoreboard players set #bp_feet djzc191.tmp 16
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] if score #bp_feet djzc191.tmp matches ..23 run scoreboard players set #bp_feet djzc191.tmp 24
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] if score #bp_feet djzc191.tmp matches ..75 run scoreboard players set #bp_feet djzc191.tmp 76
execute if items entity @s armor.feet *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] if score #bp_feet djzc191.tmp matches ..85 run scoreboard players set #bp_feet djzc191.tmp 86

scoreboard players set #c4 djzc191.tmp 4
scoreboard players set #c6 djzc191.tmp 6
scoreboard players set #c8 djzc191.tmp 8
scoreboard players set #c10 djzc191.tmp 10
scoreboard players set #c23 djzc191.tmp 23
scoreboard players operation #w_head djzc191.tmp = #bp_head djzc191.tmp
scoreboard players operation #w_head djzc191.tmp *= #c5 djzc191.tmp
scoreboard players operation #w_chest djzc191.tmp = #bp_chest djzc191.tmp
scoreboard players operation #w_chest djzc191.tmp *= #c8 djzc191.tmp
scoreboard players operation #w_legs djzc191.tmp = #bp_legs djzc191.tmp
scoreboard players operation #w_legs djzc191.tmp *= #c6 djzc191.tmp
scoreboard players operation #w_feet djzc191.tmp = #bp_feet djzc191.tmp
scoreboard players operation #w_feet djzc191.tmp *= #c4 djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp = #w_head djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp += #w_chest djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp += #w_legs djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp += #w_feet djzc191.tmp
scoreboard players operation #red_pct djzc191.tmp /= #c23 djzc191.tmp

# 分部位命中（result.part）：头→仅头盔，躯干→仅胸甲，腿→护腿6:靴子4加权；其余沿用上方全身加权
execute if data storage djzc555:raycast result{part:"head"} run scoreboard players operation #red_pct djzc191.tmp = #bp_head djzc191.tmp
execute if data storage djzc555:raycast result{part:"body"} run scoreboard players operation #red_pct djzc191.tmp = #bp_chest djzc191.tmp
execute if data storage djzc555:raycast result{part:"legs"} run scoreboard players operation #red_pct djzc191.tmp = #w_legs djzc191.tmp
execute if data storage djzc555:raycast result{part:"legs"} run scoreboard players operation #red_pct djzc191.tmp += #w_feet djzc191.tmp
execute if data storage djzc555:raycast result{part:"legs"} run scoreboard players operation #red_pct djzc191.tmp /= #c10 djzc191.tmp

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
