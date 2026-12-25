# 统一可扩展弹头发射引擎（由任意枪械通过 storage djzc191:fire_req 调用）
# 参数：wpn, cal, cal_id, vel_bt, sob_y, zero_pitch, drag_k, ref_v2, dmg0, ap_div, ap_cap

# 1. 确保发射者拥有唯一弹道归属 UID
execute unless score @s djzc191.p_uid matches 1.. run scoreboard players add #next_puid djzc191.p_uid 1
execute unless score @s djzc191.p_uid matches 1.. run scoreboard players operation @s djzc191.p_uid = #next_puid djzc191.p_uid

# 2. 在精确枪管轴线起点生成带武器元数据的弹头标记实体
kill @e[tag=djzc191.b_spawn]
kill @e[tag=djzc191.b_vec]
$execute anchored eyes positioned ^0.0 ^$(sob_y) ^0.25 run summon minecraft:marker ~ ~ ~ {Tags:["djzc191.bullet","djzc191.b_spawn"],data:{wpn:"$(wpn)",cal:"$(cal)"}}

# 3. 应用精确归零仰角四元数并沿枪管轴线前推采样初速矢量 (scale=10000)
data modify entity @e[tag=djzc191.b_spawn,limit=1] Rotation set from entity @s Rotation
$execute as @e[tag=djzc191.b_spawn,limit=1] at @s rotated as @s run tp @s ~ ~ ~ ~ ~$(zero_pitch)
$execute at @e[tag=djzc191.b_spawn,limit=1] rotated as @e[tag=djzc191.b_spawn,limit=1] positioned ^ ^ ^$(vel_bt) run summon minecraft:marker ~ ~ ~ {Tags:["djzc191.b_vec"]}

execute store result score #p0x djzc191.tmp run data get entity @e[tag=djzc191.b_spawn,limit=1] Pos[0] 10000
execute store result score #p0y djzc191.tmp run data get entity @e[tag=djzc191.b_spawn,limit=1] Pos[1] 10000
execute store result score #p0z djzc191.tmp run data get entity @e[tag=djzc191.b_spawn,limit=1] Pos[2] 10000
execute store result score #p1x djzc191.tmp run data get entity @e[tag=djzc191.b_vec,limit=1] Pos[0] 10000
execute store result score #p1y djzc191.tmp run data get entity @e[tag=djzc191.b_vec,limit=1] Pos[1] 10000
execute store result score #p1z djzc191.tmp run data get entity @e[tag=djzc191.b_vec,limit=1] Pos[2] 10000
kill @e[tag=djzc191.b_vec]

scoreboard players operation #p1x djzc191.tmp -= #p0x djzc191.tmp
scoreboard players operation #p1y djzc191.tmp -= #p0y djzc191.tmp
scoreboard players operation #p1z djzc191.tmp -= #p0z djzc191.tmp

# 4. 伽利略动量叠加 (v_total = v_muzzle + v_shooter)
scoreboard players operation #p1x djzc191.tmp += @s djzc191.pvx
scoreboard players operation #p1y djzc191.tmp += @s djzc191.pvy
scoreboard players operation #p1z djzc191.tmp += @s djzc191.pvz

# 5. 写入数据驱动弹道与穿甲参数（零硬编码分支）
scoreboard players operation @e[tag=djzc191.b_spawn,limit=1] djzc191.b_vx = #p1x djzc191.tmp
scoreboard players operation @e[tag=djzc191.b_spawn,limit=1] djzc191.b_vy = #p1y djzc191.tmp
scoreboard players operation @e[tag=djzc191.b_spawn,limit=1] djzc191.b_vz = #p1z djzc191.tmp
scoreboard players operation @e[tag=djzc191.b_spawn,limit=1] djzc191.b_owner = @s djzc191.p_uid
scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_age 0
scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_dist 0
scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_water 0
$scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_cal $(cal_id)
$scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_drag_k $(drag_k)
$scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_ref_v2 $(ref_v2)
$scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_dmg0 $(dmg0)
$scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_ap_div $(ap_div)
$scoreboard players set @e[tag=djzc191.b_spawn,limit=1] djzc191.b_ap_cap $(ap_cap)

# 6. 清除出生标记，本 tick 稍后由 ballistics/tick_all 推进首段外弹道（近距瞬时命中，且出生当 tick 只推进一次）
tag @e[tag=djzc191.b_spawn] remove djzc191.b_spawn

# 移动射击进度：牛顿的凝视
execute unless score @s djzc191.pvx matches -600..600 run advancement grant @s only djzc191:newton_approved
execute unless score @s djzc191.pvz matches -600..600 run advancement grant @s only djzc191:newton_approved
