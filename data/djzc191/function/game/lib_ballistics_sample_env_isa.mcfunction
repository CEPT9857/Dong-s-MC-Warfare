# 1976 ISA 1:1 真实海拔气压-密度模型（dh = y - 63，严格 1 格 = 1 m）：42 段参数表 + 统一分段插值
# 分段：t0 地下(-127..-1m) / t1..t11 每 1000m(0..10999m) / t12..t29 每 500m(11000..19999m) / t30..t41 每 1000m(20000..31999m)，dh>=32000 沿用 t41 外推
scoreboard players operation #dh djzc191.tmp = #alt_y djzc191.tmp
scoreboard players remove #dh djzc191.tmp 63
scoreboard players set #p_isa djzc191.tmp 101325
scoreboard players set #alt_f djzc191.tmp 10000

# 分段 0: dh < 0（y <= 62 地下洞穴，拟合 -127..-1m；y=-64 => 1028.59 hPa / 1012.2‰，上限 p 1250.00 hPa / ρ 1200.0‰）
execute if score #dh djzc191.tmp matches ..-1 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t0
execute if score #dh djzc191.tmp matches ..-1 if score #p_isa djzc191.tmp matches 125001.. run scoreboard players set #p_isa djzc191.tmp 125000
execute if score #dh djzc191.tmp matches ..-1 if score #alt_f djzc191.tmp matches 12001.. run scoreboard players set #alt_f djzc191.tmp 12000
# 分段 1..11: dh 0..10999（y = 63..11062）每 1000m 一段；y=63 => 1012.51 hPa / 999.5‰，dh=257（y=320）=> 983.10 hPa / 975.7‰
execute if score #dh djzc191.tmp matches 0..999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t1
execute if score #dh djzc191.tmp matches 1000..1999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t2
execute if score #dh djzc191.tmp matches 2000..2999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t3
execute if score #dh djzc191.tmp matches 3000..3999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t4
execute if score #dh djzc191.tmp matches 4000..4999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t5
execute if score #dh djzc191.tmp matches 5000..5999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t6
execute if score #dh djzc191.tmp matches 6000..6999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t7
execute if score #dh djzc191.tmp matches 7000..7999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t8
execute if score #dh djzc191.tmp matches 8000..8999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t9
execute if score #dh djzc191.tmp matches 9000..9999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t10
execute if score #dh djzc191.tmp matches 10000..10999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t11
# 分段 12..29: dh 11000..19999（y = 11063..20062）每 500m 一段；dh=11000 => 226.23 hPa / 297.0‰，dh=15000 => 120.40 hPa / 158.0‰，dh=19999 => 54.74 hPa / 71.8‰
execute if score #dh djzc191.tmp matches 11000..11499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t12
execute if score #dh djzc191.tmp matches 11500..11999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t13
execute if score #dh djzc191.tmp matches 12000..12499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t14
execute if score #dh djzc191.tmp matches 12500..12999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t15
execute if score #dh djzc191.tmp matches 13000..13499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t16
execute if score #dh djzc191.tmp matches 13500..13999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t17
execute if score #dh djzc191.tmp matches 14000..14499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t18
execute if score #dh djzc191.tmp matches 14500..14999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t19
execute if score #dh djzc191.tmp matches 15000..15499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t20
execute if score #dh djzc191.tmp matches 15500..15999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t21
execute if score #dh djzc191.tmp matches 16000..16499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t22
execute if score #dh djzc191.tmp matches 16500..16999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t23
execute if score #dh djzc191.tmp matches 17000..17499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t24
execute if score #dh djzc191.tmp matches 17500..17999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t25
execute if score #dh djzc191.tmp matches 18000..18499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t26
execute if score #dh djzc191.tmp matches 18500..18999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t27
execute if score #dh djzc191.tmp matches 19000..19499 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t28
execute if score #dh djzc191.tmp matches 19500..19999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t29
# 分段 30..41: dh 20000..31999（y = 20063..32062）每 1000m 一段（0.1‰ 刻度量化误差随高度增大，20 km 以上仅供外推）；dh>=32000 沿用 t41 外推
execute if score #dh djzc191.tmp matches 20000..20999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t30
execute if score #dh djzc191.tmp matches 21000..21999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t31
execute if score #dh djzc191.tmp matches 22000..22999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t32
execute if score #dh djzc191.tmp matches 23000..23999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t33
execute if score #dh djzc191.tmp matches 24000..24999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t34
execute if score #dh djzc191.tmp matches 25000..25999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t35
execute if score #dh djzc191.tmp matches 26000..26999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t36
execute if score #dh djzc191.tmp matches 27000..27999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t37
execute if score #dh djzc191.tmp matches 28000..28999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t38
execute if score #dh djzc191.tmp matches 29000..29999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t39
execute if score #dh djzc191.tmp matches 30000..30999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t40
execute if score #dh djzc191.tmp matches 31000..31999 run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t41
execute if score #dh djzc191.tmp matches 32000.. run function djzc191:game/lib_ballistics_sample_env_isa_layer with storage djzc191:const isa.t41
execute if score #p_isa djzc191.tmp matches ..-1 run scoreboard players set #p_isa djzc191.tmp 0
execute if score #alt_f djzc191.tmp matches ..-1 run scoreboard players set #alt_f djzc191.tmp 0

# 缩放维度基准气压与密度（避免 int32 溢出：p100 = (p100 / 100) * p_isa / 1013；rho 为 0.1‰ 刻度，/10000）
scoreboard players set #c1013 djzc191.tmp 1013
scoreboard players operation #p100 djzc191.tmp /= #c100 djzc191.tmp
scoreboard players operation #p100 djzc191.tmp *= #p_isa djzc191.tmp
scoreboard players operation #p100 djzc191.tmp /= #c1013 djzc191.tmp
scoreboard players operation #rho djzc191.tmp *= #alt_f djzc191.tmp
scoreboard players operation #rho djzc191.tmp /= #c10000 djzc191.tmp
