# 实时采样介质状态、国际标准大气气压 P (#p100 = hPa*100) 与空气密度 #rho (0.1‰ 刻度：10000 = 1.225 kg/m³)
# 基准：海平面 y = 63 => P = 1013.25 hPa (101325)，ρ = 10000 (1000.0‰)；严格 1:1 比例（1 格 = 1 m 海拔差）
# 介质码 #fluid_type: 0=空气, 1=水 (8163270), 2=熔岩 (22857140)
execute store result score #alt_y djzc191.tmp run data get entity @s Pos[1] 1

# 1. 原生流体谓词检测（熔岩优先于水）
scoreboard players set #in_water djzc191.tmp 0
scoreboard players set #fluid_type djzc191.tmp 0
scoreboard players set #p100 djzc191.tmp 101325
execute if predicate djzc191:env/in_lava run scoreboard players set #fluid_type djzc191.tmp 2
execute if score #fluid_type djzc191.tmp matches 2 run scoreboard players set #rho djzc191.tmp 22857140
execute if score #fluid_type djzc191.tmp matches 2 run scoreboard players set #p100 djzc191.tmp 101325
execute if score #fluid_type djzc191.tmp matches 2 run return 0

execute if predicate djzc191:env/in_water run scoreboard players set #fluid_type djzc191.tmp 1
execute if score #fluid_type djzc191.tmp matches 1 run scoreboard players set #in_water djzc191.tmp 1
execute if score #fluid_type djzc191.tmp matches 1 run scoreboard players set #rho djzc191.tmp 8163270
execute if score #fluid_type djzc191.tmp matches 1 run scoreboard players set #p100 djzc191.tmp 101325
execute if score #fluid_type djzc191.tmp matches 1 run return 0

# 2. 维度基准大气气压 (P100) 与密度 (rho)
scoreboard players set #rho djzc191.tmp 10000
scoreboard players set #p100 djzc191.tmp 101325
execute if predicate djzc191:env/in_nether run scoreboard players set #rho djzc191.tmp 12500
execute if predicate djzc191:env/in_nether run scoreboard players set #p100 djzc191.tmp 126656
execute if predicate djzc191:env/in_end run scoreboard players set #rho djzc191.tmp 7800
execute if predicate djzc191:env/in_end run scoreboard players set #p100 djzc191.tmp 79034

# 3. 群系标签修正（寒冷雪原空气更致密 1.05 / 湿热雨林沼泽 1.15 / 干旱沙漠 0.95 / 太空真空 0）
execute if predicate djzc191:env/in_overworld if biome ~ ~ ~ #djzc191:snowy_air run scoreboard players set #rho djzc191.tmp 10500
execute if predicate djzc191:env/in_overworld if biome ~ ~ ~ #djzc191:humid_air run scoreboard players set #rho djzc191.tmp 11500
execute if predicate djzc191:env/in_overworld if biome ~ ~ ~ #djzc191:arid_air run scoreboard players set #rho djzc191.tmp 9500
execute if biome ~ ~ ~ #djzc191:space_biomes run scoreboard players set #rho djzc191.tmp 0
execute if biome ~ ~ ~ #djzc191:space_biomes run scoreboard players set #p100 djzc191.tmp 0

# 4. 天气修正（对流层内：降雨低压 ρ×1.10 P×0.99；雷暴低压 ρ×1.15 P×0.97）
scoreboard players set #c99 djzc191.tmp 99
scoreboard players set #c97 djzc191.tmp 97
execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_raining run scoreboard players operation #rho djzc191.tmp *= #c110 djzc191.tmp
execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_raining run scoreboard players operation #rho djzc191.tmp /= #c100 djzc191.tmp
execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_raining run scoreboard players operation #p100 djzc191.tmp *= #c99 djzc191.tmp
execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_raining run scoreboard players operation #p100 djzc191.tmp /= #c100 djzc191.tmp

execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_thundering run scoreboard players operation #rho djzc191.tmp *= #c115 djzc191.tmp
execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_thundering run scoreboard players operation #rho djzc191.tmp /= #c100 djzc191.tmp
execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_thundering run scoreboard players operation #p100 djzc191.tmp *= #c97 djzc191.tmp
execute if score #alt_y djzc191.tmp matches ..11063 if predicate djzc191:env/in_overworld unless biome ~ ~ ~ #djzc191:arid_air if predicate djzc191:env/is_thundering run scoreboard players operation #p100 djzc191.tmp /= #c100 djzc191.tmp

execute if score #rho djzc191.tmp matches ..0 run return 0

# 5. 1976 ISA 1:1 海拔气压-密度模型（42段线性拟合，参数表 storage djzc191:const isa.t0..t41）
function djzc191:game/lib_ballistics_sample_env_isa
