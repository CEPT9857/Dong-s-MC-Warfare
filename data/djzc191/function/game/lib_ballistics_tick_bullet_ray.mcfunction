# 5. 在起点 P_n 生成起点临时锚点，再将弹头推进至 P_{n+1}
kill @e[tag=djzc191.b_start]
summon minecraft:marker ~ ~ ~ {Tags:["djzc191.b_start"]}

scoreboard players operation #dx djzc191.tmp += #c5 djzc191.tmp
scoreboard players operation #dx djzc191.tmp /= #c10 djzc191.tmp
scoreboard players operation #dy djzc191.tmp += #c5 djzc191.tmp
scoreboard players operation #dy djzc191.tmp /= #c10 djzc191.tmp
scoreboard players operation #dz djzc191.tmp += #c5 djzc191.tmp
scoreboard players operation #dz djzc191.tmp /= #c10 djzc191.tmp
execute store result storage djzc191:bal move.dx double 0.001 run scoreboard players get #dx djzc191.tmp
execute store result storage djzc191:bal move.dy double 0.001 run scoreboard players get #dy djzc191.tmp
execute store result storage djzc191:bal move.dz double 0.001 run scoreboard players get #dz djzc191.tmp
function djzc191:game/lib_ballistics_move_marker with storage djzc191:bal move

tag @e[tag=djzc555.seg_end] remove djzc555.seg_end
tag @s add djzc555.seg_end

execute store result storage djzc555:raycast seg.steps int 1 run scoreboard players get #steps djzc191.tmp
data modify storage djzc555:raycast seg.particle set value 1
function djzc555:raycast/particle/bullet_tracer

# 6. 标记开枪者防止自身碰撞，在起点 P_n 发起 djzc555:raycast/segment
scoreboard players operation #owner_uid djzc191.tmp = @s djzc191.b_owner
tag @a[tag=djzc555.ray_caster] remove djzc555.ray_caster
tag @a[tag=djzc191.shooter] remove djzc191.shooter
execute as @a if score @s djzc191.p_uid = #owner_uid djzc191.tmp run tag @s add djzc555.ray_caster
execute as @a if score @s djzc191.p_uid = #owner_uid djzc191.tmp run tag @s add djzc191.shooter

scoreboard players operation #active_cal djzc191.tmp = @s djzc191.b_cal
scoreboard players set #djzc555_pen_count djzc555.ray_uid 0
scoreboard players set #djzc555_pen_ice djzc555.ray_uid 0
execute at @e[tag=djzc191.b_start,limit=1] run function djzc555:raycast/segment
execute if score #djzc555_pen_count djzc555.ray_uid matches 1.. run function djzc191:game/lib_ballistics_apply_pen_loop
# 贯穿冰块（冰/浮冰/蓝冰/霜冰）：给射手发放「薄冰而已」成就
execute if score #djzc555_pen_ice djzc555.ray_uid matches 1.. run advancement grant @a[tag=djzc191.shooter] only djzc191:ice_breaker
kill @e[tag=djzc191.b_start]
tag @s remove djzc555.seg_end

# 6.5 遥测快照：防止 on_hit_entity / on_hit_block 覆盖
scoreboard players operation #tel_sqrt_x djzc191.tmp = #sqrt_x djzc191.tmp
scoreboard players operation #tel_rho djzc191.tmp = #rho djzc191.tmp
scoreboard players operation #tel_p100 djzc191.tmp = #p100 djzc191.tmp
scoreboard players set #tel_killed djzc191.tmp 0
scoreboard players operation #tel_fluid djzc191.tmp = #fluid_type djzc191.tmp
scoreboard players operation #tel_cal djzc191.tmp = @s djzc191.b_cal
scoreboard players operation #tel_ref_v2 djzc191.tmp = @s djzc191.b_ref_v2
scoreboard players operation #tel_dmg0 djzc191.tmp = @s djzc191.b_dmg0
scoreboard players operation #tel_ap_div djzc191.tmp = @s djzc191.b_ap_div
scoreboard players operation #tel_ap_cap djzc191.tmp = @s djzc191.b_ap_cap
data modify storage djzc191:tel wpn set value "QBZ-191"
data modify storage djzc191:tel cal set value "5.8×42mm"
execute if data entity @s data.wpn run data modify storage djzc191:tel wpn set from entity @s data.wpn
execute if data entity @s data.cal run data modify storage djzc191:tel cal set from entity @s data.cal

# 7. 命中判定与结算
scoreboard players set #b_hit djzc191.tmp 0
execute if entity @e[tag=djzc555.ray_target,limit=1] run scoreboard players set #b_hit djzc191.tmp 1
execute if score #b_hit djzc191.tmp matches 1 as @e[tag=djzc555.ray_target,limit=1] at @s run function djzc191:game/lib_combat_on_hit_entity
execute if score #b_hit djzc191.tmp matches 0 if data storage djzc555:raycast result{hit:1b,hit_type:"block"} run scoreboard players set #b_hit djzc191.tmp 2
execute if score #b_hit djzc191.tmp matches 2 run function djzc191:game/lib_combat_on_hit_block with storage djzc555:raycast result

# 命中总射程（0.1m 单位）= 已累计飞行距离 + 本段命中距离
execute if score #b_hit djzc191.tmp matches 1.. store result score #hit_d10 djzc191.tmp run data get storage djzc555:raycast result.distance 10
execute if score #b_hit djzc191.tmp matches 1.. run scoreboard players operation #tot_d10 djzc191.tmp = @s djzc191.b_dist
execute if score #b_hit djzc191.tmp matches 1.. run scoreboard players operation #tot_d10 djzc191.tmp += #hit_d10 djzc191.tmp

# 遥测与进度触发
execute if score #b_hit djzc191.tmp matches 1.. if score @s djzc191.b_age matches 100.. if score @s djzc191.b_vy matches ..-100 run advancement grant @a[tag=djzc191.shooter] only djzc191:sky_no_lie
execute if score #b_hit djzc191.tmp matches 1.. if score #tel_fluid djzc191.tmp matches 0 if score #tel_p100 djzc191.tmp matches 1..84999 run advancement grant @a[tag=djzc191.shooter] only djzc191:thin_air
execute if score #b_hit djzc191.tmp matches 1 if score #tel_cal djzc191.tmp matches 127 if score #tot_d10 djzc191.tmp matches 3000.. run advancement grant @a[tag=djzc191.shooter] only djzc191:qbu201_long_shot
execute if score #b_hit djzc191.tmp matches 1 if score #tot_d10 djzc191.tmp matches 1000.. run advancement grant @a[tag=djzc191.shooter] only djzc191:long_shot
# 额外风味进度：雪线以上(y>=160命中)、大炮打蚊子(12.7mm <=5m击杀)
execute if score #b_hit djzc191.tmp matches 1 if score #alt_y djzc191.tmp matches 160.. run advancement grant @a[tag=djzc191.shooter] only djzc191:high_altitude_snipe
execute if score #b_hit djzc191.tmp matches 1 if score #tel_cal djzc191.tmp matches 127 if score #tel_killed djzc191.tmp matches 1 if score #tot_d10 djzc191.tmp matches ..50 run advancement grant @a[tag=djzc191.shooter] only djzc191:point_blank_127
execute if score #b_hit djzc191.tmp matches 1.. run function djzc191:game/lib_ballistics_report_telemetry

tag @e[tag=djzc555.ray_target] remove djzc555.ray_target
tag @a[tag=djzc555.ray_caster] remove djzc555.ray_caster
execute if score #b_hit djzc191.tmp matches 1.. run tag @a[tag=djzc191.shooter] remove djzc191.shooter
