# 防弹护甲配重减速（GA 141-2010 1–6级最高 -15.0%，7级特殊级最高 -17.5%，按 head:chest:legs:feet = 54:87:65:44 分配）
# 每槽一次读取 ballistic_protection 附魔等级（data get equipment.<槽>）后乘以槽位权重累加，替代 7 级重复 items 谓词累加
# 材质兜底仅下界合金重装计入配重：附魔缺失或低于4级的下界合金件按4级计（带 djzc191_wt_native:1b 仍跳过）
scoreboard players set #wt djzc191.tmp 0
function djzc191:game/lib_combat_tick_armor_weight_slot {slot:"head",piece:"helmet",weight:54}
function djzc191:game/lib_combat_tick_armor_weight_slot {slot:"chest",piece:"chestplate",weight:87}
function djzc191:game/lib_combat_tick_armor_weight_slot {slot:"legs",piece:"leggings",weight:65}
function djzc191:game/lib_combat_tick_armor_weight_slot {slot:"feet",piece:"boots",weight:44}
execute if score #wt djzc191.tmp = @s djzc191.armor_wt run return 0
scoreboard players operation @s djzc191.armor_wt = #wt djzc191.tmp
attribute @s minecraft:movement_speed modifier remove djzc191:armor_weight
execute if score #wt djzc191.tmp matches ..0 run return 0
execute store result storage djzc191:wt val float -0.0001 run scoreboard players get #wt djzc191.tmp
function djzc191:game/lib_combat_apply_weight_macro with storage djzc191:wt
