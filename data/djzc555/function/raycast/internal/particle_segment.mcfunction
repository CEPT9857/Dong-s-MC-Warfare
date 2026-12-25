# 外弹道分段曳光粒子：每2步(0.8格)生成一个清晰亮金曳光点，穿透障碍前后全程连续可见
scoreboard players operation #mod djzc555.ray_dist = @s djzc555.ray_dist
scoreboard players set #2 djzc555.ray_dist 2
scoreboard players operation #mod djzc555.ray_dist %= #2 djzc555.ray_dist
execute if score #mod djzc555.ray_dist matches 0 at @s run function djzc555:raycast/internal/particle with entity @s data
