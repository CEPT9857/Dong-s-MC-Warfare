# 防弹护甲配重减速（GA 141-2010 1–6级最高 -15.0%，7级特殊级最高 -17.5%，按 head:chest:legs:feet = 54:87:65:44 分配）
# 每槽一次读取 ballistic_protection 附魔等级（data get equipment.<槽>）后乘以槽位权重累加，替代 7 级重复 items 谓词累加
# 材质兜底仅下界合金重装计入配重：附魔缺失或低于4级的下界合金件按4级计（带 djzc191_wt_native:1b 仍跳过）
scoreboard players set #wt djzc191.tmp 0
scoreboard players set #wt_lv djzc191.tmp 0
execute unless items entity @s armor.head *[minecraft:custom_data~{djzc191_wt_native:1b}] store result score #wt_lv djzc191.tmp run data get entity @s equipment.head.components."minecraft:enchantments"."djzc191:ballistic_protection"
execute unless items entity @s armor.head *[minecraft:custom_data~{djzc191_wt_native:1b}] if items entity @s armor.head minecraft:netherite_helmet if score #wt_lv djzc191.tmp matches ..3 run scoreboard players set #wt_lv djzc191.tmp 4
execute if score #wt_lv djzc191.tmp matches 8.. run scoreboard players set #wt_lv djzc191.tmp 7
scoreboard players operation #wt_add djzc191.tmp = #wt_lv djzc191.tmp
scoreboard players set #wt_w djzc191.tmp 54
scoreboard players operation #wt_add djzc191.tmp *= #wt_w djzc191.tmp
scoreboard players operation #wt djzc191.tmp += #wt_add djzc191.tmp
scoreboard players set #wt_lv djzc191.tmp 0
execute unless items entity @s armor.chest *[minecraft:custom_data~{djzc191_wt_native:1b}] store result score #wt_lv djzc191.tmp run data get entity @s equipment.chest.components."minecraft:enchantments"."djzc191:ballistic_protection"
execute unless items entity @s armor.chest *[minecraft:custom_data~{djzc191_wt_native:1b}] if items entity @s armor.chest minecraft:netherite_chestplate if score #wt_lv djzc191.tmp matches ..3 run scoreboard players set #wt_lv djzc191.tmp 4
execute if score #wt_lv djzc191.tmp matches 8.. run scoreboard players set #wt_lv djzc191.tmp 7
scoreboard players operation #wt_add djzc191.tmp = #wt_lv djzc191.tmp
scoreboard players set #wt_w djzc191.tmp 87
scoreboard players operation #wt_add djzc191.tmp *= #wt_w djzc191.tmp
scoreboard players operation #wt djzc191.tmp += #wt_add djzc191.tmp
scoreboard players set #wt_lv djzc191.tmp 0
execute unless items entity @s armor.legs *[minecraft:custom_data~{djzc191_wt_native:1b}] store result score #wt_lv djzc191.tmp run data get entity @s equipment.legs.components."minecraft:enchantments"."djzc191:ballistic_protection"
execute unless items entity @s armor.legs *[minecraft:custom_data~{djzc191_wt_native:1b}] if items entity @s armor.legs minecraft:netherite_leggings if score #wt_lv djzc191.tmp matches ..3 run scoreboard players set #wt_lv djzc191.tmp 4
execute if score #wt_lv djzc191.tmp matches 8.. run scoreboard players set #wt_lv djzc191.tmp 7
scoreboard players operation #wt_add djzc191.tmp = #wt_lv djzc191.tmp
scoreboard players set #wt_w djzc191.tmp 65
scoreboard players operation #wt_add djzc191.tmp *= #wt_w djzc191.tmp
scoreboard players operation #wt djzc191.tmp += #wt_add djzc191.tmp
scoreboard players set #wt_lv djzc191.tmp 0
execute unless items entity @s armor.feet *[minecraft:custom_data~{djzc191_wt_native:1b}] store result score #wt_lv djzc191.tmp run data get entity @s equipment.feet.components."minecraft:enchantments"."djzc191:ballistic_protection"
execute unless items entity @s armor.feet *[minecraft:custom_data~{djzc191_wt_native:1b}] if items entity @s armor.feet minecraft:netherite_boots if score #wt_lv djzc191.tmp matches ..3 run scoreboard players set #wt_lv djzc191.tmp 4
execute if score #wt_lv djzc191.tmp matches 8.. run scoreboard players set #wt_lv djzc191.tmp 7
scoreboard players operation #wt_add djzc191.tmp = #wt_lv djzc191.tmp
scoreboard players set #wt_w djzc191.tmp 44
scoreboard players operation #wt_add djzc191.tmp *= #wt_w djzc191.tmp
scoreboard players operation #wt djzc191.tmp += #wt_add djzc191.tmp
execute if score #wt djzc191.tmp = @s djzc191.armor_wt run return 0
scoreboard players operation @s djzc191.armor_wt = #wt djzc191.tmp
attribute @s minecraft:movement_speed modifier remove djzc191:armor_weight
execute if score #wt djzc191.tmp matches ..0 run return 0
execute store result storage djzc191:wt val float -0.0001 run scoreboard players get #wt djzc191.tmp
function djzc191:game/lib_combat_apply_weight_macro with storage djzc191:wt
