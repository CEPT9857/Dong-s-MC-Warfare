# 熔岩真实高密高粘流体分支（ρ = 2800 kg/m³ = 2285714‰，密度为水 2.8 倍叠加高粘度，约 1.0m 内骤停）
execute if score @s djzc191.b_water matches 0 run particle minecraft:lava ~ ~ ~ 0.16 0.16 0.16 0.08 8 force @a
execute if score @s djzc191.b_water matches 0 run particle minecraft:large_smoke ~ ~ ~ 0.14 0.14 0.14 0.04 6 force @a
execute if score @s djzc191.b_water matches 0 run playsound djzc191:weapon.bullet.lava_hiss neutral @a ~ ~ ~ 0.65 1.0
scoreboard players set @s djzc191.b_water 2
particle minecraft:flame ~ ~ ~ 0.06 0.06 0.06 0.02 4 force @a

# 熔岩高密度+高粘滞阻力：∫v dt ≈ 0.022 * v_old（920m/s 入熔岩首 tick 仅前进 ~1.0m，末速骤降至 ~14m/s）
scoreboard players operation #dx djzc191.tmp = #vx djzc191.tmp
scoreboard players operation #dx djzc191.tmp *= #c22 djzc191.tmp
scoreboard players operation #dx djzc191.tmp /= #c1000 djzc191.tmp

scoreboard players operation #dy djzc191.tmp = #vy djzc191.tmp
scoreboard players operation #dy djzc191.tmp *= #c22 djzc191.tmp
scoreboard players operation #dy djzc191.tmp /= #c1000 djzc191.tmp
scoreboard players remove #dy djzc191.tmp 35

scoreboard players operation #dz djzc191.tmp = #vz djzc191.tmp
scoreboard players operation #dz djzc191.tmp *= #c22 djzc191.tmp
scoreboard players operation #dz djzc191.tmp /= #c1000 djzc191.tmp

# 末速衰减至 1.5%（v_new = 0.015 * v_old）
scoreboard players operation #vx djzc191.tmp *= #c15 djzc191.tmp
scoreboard players operation #vx djzc191.tmp /= #c1000 djzc191.tmp
scoreboard players operation #vy djzc191.tmp *= #c15 djzc191.tmp
scoreboard players operation #vy djzc191.tmp /= #c1000 djzc191.tmp
scoreboard players remove #vy djzc191.tmp 60
scoreboard players operation #vz djzc191.tmp *= #c15 djzc191.tmp
scoreboard players operation #vz djzc191.tmp /= #c1000 djzc191.tmp
