# 单发 QBZ-191 弹头每 tick 物理步进与 djzc555 零漂移 64-bit facing 分段射线碰撞检测（主调度）
# @s = djzc191.bullet 标记实体，位于当前物理位置 P_n

# 0. 未加载区块保护
execute unless loaded ~ ~ ~ run return run kill @s

# 1. 采样当前位置介质类型与真实密度
scoreboard players set #in_water djzc191.tmp 0
scoreboard players set #fluid_type djzc191.tmp 0
scoreboard players set #rho djzc191.tmp 10000
function djzc191:game/lib_ballistics_sample_env

# 2. 读入当前速度 (scale=10000) 并清零本 tick 位移累计
scoreboard players operation #vx djzc191.tmp = @s djzc191.b_vx
scoreboard players operation #vy djzc191.tmp = @s djzc191.b_vy
scoreboard players operation #vz djzc191.tmp = @s djzc191.b_vz
scoreboard players set #dx djzc191.tmp 0
scoreboard players set #dy djzc191.tmp 0
scoreboard players set #dz djzc191.tmp 0

# 3. 按介质执行独立物理积分：0=空气 RK2 两步（#g_air_a + #g_air_b），1=水 (1000 kg/m³)，2=熔岩 (2800 kg/m³)
execute if score #fluid_type djzc191.tmp matches 0 run scoreboard players operation #g_sub djzc191.tmp = #g_air_a djzc191.const
execute if score #fluid_type djzc191.tmp matches 0 run function djzc191:game/lib_ballistics_integrate_air_substep
execute if score #fluid_type djzc191.tmp matches 0 run scoreboard players operation #g_sub djzc191.tmp = #g_air_b djzc191.const
execute if score #fluid_type djzc191.tmp matches 0 run function djzc191:game/lib_ballistics_integrate_air_substep
execute if score #fluid_type djzc191.tmp matches 1 run function djzc191:game/lib_ballistics_integrate_water
execute if score #fluid_type djzc191.tmp matches 2 run function djzc191:game/lib_ballistics_integrate_lava

# 写回更新后的速度
scoreboard players operation @s djzc191.b_vx = #vx djzc191.tmp
scoreboard players operation @s djzc191.b_vy = #vy djzc191.tmp
scoreboard players operation @s djzc191.b_vz = #vz djzc191.tmp

# 4. 线段长度与 0.4m 步进采样步数（#ray_step_500 / #ray_max_steps）
function djzc191:game/lib_ballistics_tick_bullet_steps

# 5-7. 位移推进、64 位分段射线、贯穿、遥测与命中结算
function djzc191:game/lib_ballistics_tick_bullet_ray
execute if score #b_hit djzc191.tmp matches 1.. run return run kill @s

# 8. 未命中：更新飞行时间、累计射程、寿命与水中失速
function djzc191:game/lib_ballistics_tick_bullet_fly
