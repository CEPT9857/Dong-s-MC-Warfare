# 12.7x108mm 贯穿薄掩体速度衰减：保留 94%
scoreboard players set #pen_num djzc191.tmp 94
scoreboard players set #pen_den djzc191.tmp 100
scoreboard players operation @s djzc191.b_vx *= #pen_num djzc191.tmp
scoreboard players operation @s djzc191.b_vx /= #pen_den djzc191.tmp
scoreboard players operation @s djzc191.b_vy *= #pen_num djzc191.tmp
scoreboard players operation @s djzc191.b_vy /= #pen_den djzc191.tmp
scoreboard players operation @s djzc191.b_vz *= #pen_num djzc191.tmp
scoreboard players operation @s djzc191.b_vz /= #pen_den djzc191.tmp
