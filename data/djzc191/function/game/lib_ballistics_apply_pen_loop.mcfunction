# 按贯穿格数逐格应用口径减速并同步修正遥测末速（5.8mm保留84%，12.7mm保留94%）
execute if score #djzc555_pen_count djzc555.ray_uid matches ..0 run return 0
scoreboard players set #pen_num djzc191.tmp 84
execute if score @s djzc191.b_cal matches 127 run scoreboard players set #pen_num djzc191.tmp 94
scoreboard players set #pen_den djzc191.tmp 100
scoreboard players operation @s djzc191.b_vx *= #pen_num djzc191.tmp
scoreboard players operation @s djzc191.b_vx /= #pen_den djzc191.tmp
scoreboard players operation @s djzc191.b_vy *= #pen_num djzc191.tmp
scoreboard players operation @s djzc191.b_vy /= #pen_den djzc191.tmp
scoreboard players operation @s djzc191.b_vz *= #pen_num djzc191.tmp
scoreboard players operation @s djzc191.b_vz /= #pen_den djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp *= #pen_num djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp /= #c100 djzc191.tmp
scoreboard players remove #djzc555_pen_count djzc555.ray_uid 1
execute if score #djzc555_pen_count djzc555.ray_uid matches 1.. run function djzc191:game/lib_ballistics_apply_pen_loop
