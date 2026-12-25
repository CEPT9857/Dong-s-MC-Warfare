# 水中真实流体高阻分支（ρ = 1000 kg/m³ = 816327‰，超音速 5.8mm 弹头约 2.4m 内耗尽动能）
execute if score @s djzc191.b_water matches 0 run particle minecraft:splash ~ ~ ~ 0.18 0.15 0.18 0.15 14 force @a
execute if score @s djzc191.b_water matches 0 run playsound djzc191:weapon.qbz191.water_splash neutral @a ~ ~ ~ 0.65 1.35
scoreboard players set @s djzc191.b_water 1
particle minecraft:bubble ~ ~ ~ 0.08 0.08 0.08 0.04 6 force @a

# 按解析流体阻力 ∫v dt ≈ 0.052 * v_old（920m/s 入水首 tick 前进 ~2.4m，末速骤降至 ~41m/s）
scoreboard players operation #dx djzc191.tmp = #vx djzc191.tmp
scoreboard players operation #dx djzc191.tmp *= #c52 djzc191.tmp
scoreboard players operation #dx djzc191.tmp /= #c1000 djzc191.tmp

scoreboard players operation #dy djzc191.tmp = #vy djzc191.tmp
scoreboard players operation #dy djzc191.tmp *= #c52 djzc191.tmp
scoreboard players operation #dy djzc191.tmp /= #c1000 djzc191.tmp
scoreboard players remove #dy djzc191.tmp 60

scoreboard players operation #dz djzc191.tmp = #vz djzc191.tmp
scoreboard players operation #dz djzc191.tmp *= #c52 djzc191.tmp
scoreboard players operation #dz djzc191.tmp /= #c1000 djzc191.tmp

# 末速衰减至 4.5%（v_new = 0.045 * v_old），浮力折减重力
scoreboard players operation #vx djzc191.tmp *= #c45 djzc191.tmp
scoreboard players operation #vx djzc191.tmp /= #c1000 djzc191.tmp
scoreboard players operation #vy djzc191.tmp *= #c45 djzc191.tmp
scoreboard players operation #vy djzc191.tmp /= #c1000 djzc191.tmp
scoreboard players remove #vy djzc191.tmp 100
scoreboard players operation #vz djzc191.tmp *= #c45 djzc191.tmp
scoreboard players operation #vz djzc191.tmp /= #c1000 djzc191.tmp
