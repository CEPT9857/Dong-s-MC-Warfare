# 按贯穿格数逐格应用口径减速并同步修正遥测末速
execute if score #djzc555_pen_count djzc555.ray_uid matches ..0 run return 0
execute if score @s djzc191.b_cal matches 127 run function djzc191:game/lib_ballistics_pen_atten_127
execute unless score @s djzc191.b_cal matches 127 run function djzc191:game/lib_ballistics_pen_atten_58
scoreboard players set #pen_m djzc191.tmp 84
execute if score @s djzc191.b_cal matches 127 run scoreboard players set #pen_m djzc191.tmp 94
scoreboard players operation #sqrt_x djzc191.tmp *= #pen_m djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp /= #c100 djzc191.tmp
scoreboard players remove #djzc555_pen_count djzc555.ray_uid 1
execute if score #djzc555_pen_count djzc555.ray_uid matches 1.. run function djzc191:game/lib_ballistics_apply_pen_loop
