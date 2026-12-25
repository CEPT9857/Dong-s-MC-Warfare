# 5次牛顿迭代精确整数开方：输入 #sqrt_in 与初值 #sqrt_x (均在 djzc191.tmp)，输出 #sqrt_x
execute if score #sqrt_in djzc191.tmp matches ..0 run scoreboard players set #sqrt_x djzc191.tmp 0
execute if score #sqrt_in djzc191.tmp matches ..0 run return 0
execute if score #sqrt_x djzc191.tmp matches ..0 run scoreboard players set #sqrt_x djzc191.tmp 1
# Iter 1
scoreboard players operation #sqrt_q djzc191.tmp = #sqrt_in djzc191.tmp
scoreboard players operation #sqrt_q djzc191.tmp /= #sqrt_x djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp += #sqrt_q djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp /= #c2 djzc191.tmp
# Iter 2
scoreboard players operation #sqrt_q djzc191.tmp = #sqrt_in djzc191.tmp
scoreboard players operation #sqrt_q djzc191.tmp /= #sqrt_x djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp += #sqrt_q djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp /= #c2 djzc191.tmp
# Iter 3
scoreboard players operation #sqrt_q djzc191.tmp = #sqrt_in djzc191.tmp
scoreboard players operation #sqrt_q djzc191.tmp /= #sqrt_x djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp += #sqrt_q djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp /= #c2 djzc191.tmp
# Iter 4
scoreboard players operation #sqrt_q djzc191.tmp = #sqrt_in djzc191.tmp
scoreboard players operation #sqrt_q djzc191.tmp /= #sqrt_x djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp += #sqrt_q djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp /= #c2 djzc191.tmp
# Iter 5
scoreboard players operation #sqrt_q djzc191.tmp = #sqrt_in djzc191.tmp
scoreboard players operation #sqrt_q djzc191.tmp /= #sqrt_x djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp += #sqrt_q djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp /= #c2 djzc191.tmp
