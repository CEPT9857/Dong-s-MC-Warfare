# 将 #mask (1..127) 拆解为 7 个原版 keybind 徽章的亮/暗样式写入 storage djzc191:kb_ui
scoreboard players operation #rem djzc191.tmp = #mask djzc191.tmp
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_f_c set value "#FBBF24"
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_f_b set value "true"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_f_c set value "#475569"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_f_b set value "false"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_b_c set value "#FBBF24"
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_b_b set value "true"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_b_c set value "#475569"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_b_b set value "false"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_l_c set value "#FBBF24"
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_l_b set value "true"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_l_c set value "#475569"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_l_b set value "false"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_r_c set value "#FBBF24"
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_r_b set value "true"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_r_c set value "#475569"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_r_b set value "false"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_j_c set value "#FBBF24"
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_j_b set value "true"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_j_c set value "#475569"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_j_b set value "false"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_s_c set value "#FBBF24"
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_s_b set value "true"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_s_c set value "#475569"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_s_b set value "false"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_c_c set value "#FBBF24"
$execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_c_b set value "true"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_c_c set value "#475569"
$execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_ui $(p)_c_b set value "false"
