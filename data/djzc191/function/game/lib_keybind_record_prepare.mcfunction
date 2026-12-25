# 将玩家当前正在录入的按键位图 @s djzc191.kb_rec_mask 格式化为 4 列录入面板参数
scoreboard players operation #rem djzc191.tmp = @s djzc191.kb_rec_mask
scoreboard players set #cnt djzc191.tmp 0
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
execute if score #bit djzc191.tmp matches 1 run scoreboard players add #cnt djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_f_m set value "✓"
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_f_c set value "#34D399"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_f_m set value "·"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_f_c set value "#94A3B8"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
execute if score #bit djzc191.tmp matches 1 run scoreboard players add #cnt djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_b_m set value "✓"
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_b_c set value "#34D399"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_b_m set value "·"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_b_c set value "#94A3B8"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
execute if score #bit djzc191.tmp matches 1 run scoreboard players add #cnt djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_l_m set value "✓"
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_l_c set value "#34D399"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_l_m set value "·"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_l_c set value "#94A3B8"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
execute if score #bit djzc191.tmp matches 1 run scoreboard players add #cnt djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_r_m set value "✓"
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_r_c set value "#34D399"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_r_m set value "·"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_r_c set value "#94A3B8"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
execute if score #bit djzc191.tmp matches 1 run scoreboard players add #cnt djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_j_m set value "✓"
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_j_c set value "#34D399"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_j_m set value "·"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_j_c set value "#94A3B8"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
execute if score #bit djzc191.tmp matches 1 run scoreboard players add #cnt djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_s_m set value "✓"
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_s_c set value "#34D399"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_s_m set value "·"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_s_c set value "#94A3B8"
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
execute if score #bit djzc191.tmp matches 1 run scoreboard players add #cnt djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_c_m set value "✓"
execute if score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_c_c set value "#34D399"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_c_m set value "·"
execute unless score #bit djzc191.tmp matches 1 run data modify storage djzc191:kb_rec k_c_c set value "#94A3B8"
execute store result storage djzc191:kb_rec cnt int 1 run scoreboard players get #cnt djzc191.tmp
