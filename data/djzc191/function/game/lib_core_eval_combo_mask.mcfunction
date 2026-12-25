# 通用多键组合评估器（7 个静态输入谓词 predicate djzc191:input/key_*）
# 输入分数：#mask djzc191.tmp (1..127 按位表示需要同时按下的输入键)
# 输出分数：#combo_hit djzc191.tmp (1=所有已选键同时按下，0=未满足)
scoreboard players set #combo_hit djzc191.tmp 0
execute if score #mask djzc191.tmp matches ..0 run return 0
scoreboard players set #combo_hit djzc191.tmp 1
scoreboard players operation #rem djzc191.tmp = #mask djzc191.tmp
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
scoreboard players set #kb_hit djzc191.tmp 0
execute if score #bit djzc191.tmp matches 1 if score #combo_hit djzc191.tmp matches 1 if predicate djzc191:input/key_forward run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 unless score #kb_hit djzc191.tmp matches 1 run scoreboard players set #combo_hit djzc191.tmp 0
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
scoreboard players set #kb_hit djzc191.tmp 0
execute if score #bit djzc191.tmp matches 1 if score #combo_hit djzc191.tmp matches 1 if predicate djzc191:input/key_backward run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 unless score #kb_hit djzc191.tmp matches 1 run scoreboard players set #combo_hit djzc191.tmp 0
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
scoreboard players set #kb_hit djzc191.tmp 0
execute if score #bit djzc191.tmp matches 1 if score #combo_hit djzc191.tmp matches 1 if predicate djzc191:input/key_left run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 unless score #kb_hit djzc191.tmp matches 1 run scoreboard players set #combo_hit djzc191.tmp 0
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
scoreboard players set #kb_hit djzc191.tmp 0
execute if score #bit djzc191.tmp matches 1 if score #combo_hit djzc191.tmp matches 1 if predicate djzc191:input/key_right run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 unless score #kb_hit djzc191.tmp matches 1 run scoreboard players set #combo_hit djzc191.tmp 0
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
scoreboard players set #kb_hit djzc191.tmp 0
execute if score #bit djzc191.tmp matches 1 if score #combo_hit djzc191.tmp matches 1 if predicate djzc191:input/key_jump run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 unless score #kb_hit djzc191.tmp matches 1 run scoreboard players set #combo_hit djzc191.tmp 0
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
scoreboard players set #kb_hit djzc191.tmp 0
execute if score #bit djzc191.tmp matches 1 if score #combo_hit djzc191.tmp matches 1 if predicate djzc191:input/key_sneak run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 unless score #kb_hit djzc191.tmp matches 1 run scoreboard players set #combo_hit djzc191.tmp 0
scoreboard players operation #bit djzc191.tmp = #rem djzc191.tmp
scoreboard players operation #bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rem djzc191.tmp /= #two djzc191.const
scoreboard players set #kb_hit djzc191.tmp 0
execute if score #bit djzc191.tmp matches 1 if score #combo_hit djzc191.tmp matches 1 if predicate djzc191:input/key_sprint run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #bit djzc191.tmp matches 1 unless score #kb_hit djzc191.tmp matches 1 run scoreboard players set #combo_hit djzc191.tmp 0
