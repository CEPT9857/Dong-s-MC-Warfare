# 每 tick 驱动所有飞行中的 QBZ-191 真实外弹道弹头 (20 TPS)
execute as @e[type=minecraft:marker,tag=djzc191.bullet,tag=!djzc191.b_spawn] at @s run function djzc191:game/lib_ballistics_tick_bullet
