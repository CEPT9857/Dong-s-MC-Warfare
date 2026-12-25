# 8. 未命中：更新飞行时间与累计飞行距离
scoreboard players add @s djzc191.b_age 1
scoreboard players operation #dist_add djzc191.tmp = #sqrt_x djzc191.tmp
scoreboard players operation #dist_add djzc191.tmp /= #c50 djzc191.tmp
scoreboard players operation @s djzc191.b_dist += #dist_add djzc191.tmp

# 寿命上限 #bullet_max_age（1600 tick = 80s，支持垂直朝天射击完整落回）或液体中失速自动销毁
execute if score @s djzc191.b_age >= #bullet_max_age djzc191.const run return run kill @s
execute if score #fluid_type djzc191.tmp matches 1.. if score #sqrt_x djzc191.tmp <= #water_stall_spd djzc191.const run advancement grant @a[tag=djzc191.shooter] only djzc191:underwater_drag
execute if score #fluid_type djzc191.tmp matches 1.. if score #sqrt_x djzc191.tmp <= #water_stall_spd djzc191.const run return run kill @s

tag @a[tag=djzc191.shooter] remove djzc191.shooter
