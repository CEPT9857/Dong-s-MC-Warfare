# 全武器通用外弹道遥测报告（动态读取武器名、口径、0.1m射程、ms耗时、末速、hPa大气压与消灭状态；对局进行中停止播报）
execute if score #djzc_in_game djzc191.tmp matches 1 run return 0
execute unless entity @a[tag=djzc191.shooter,scores={djzc191.telemetry=1}] run return 0

execute store result score #hit_d10 djzc191.tmp run data get storage djzc555:raycast result.distance 10
scoreboard players operation #tot_d10 djzc191.tmp = @s djzc191.b_dist
scoreboard players operation #tot_d10 djzc191.tmp += #hit_d10 djzc191.tmp
scoreboard players operation #tot_m djzc191.tmp = #tot_d10 djzc191.tmp
scoreboard players operation #tot_m djzc191.tmp /= #c10 djzc191.tmp
scoreboard players operation #tot_d djzc191.tmp = #tot_d10 djzc191.tmp
scoreboard players operation #tot_d djzc191.tmp %= #c10 djzc191.tmp

scoreboard players operation #vel_ms djzc191.tmp = #tel_sqrt_x djzc191.tmp
scoreboard players operation #vel_ms djzc191.tmp /= #c25 djzc191.tmp
execute if score #vel_ms djzc191.tmp matches ..0 run scoreboard players set #vel_ms djzc191.tmp 1

scoreboard players operation #tof_ms djzc191.tmp = @s djzc191.b_age
scoreboard players operation #tof_ms djzc191.tmp *= #c50 djzc191.tmp
scoreboard players operation #sub_ms djzc191.tmp = #hit_d10 djzc191.tmp
scoreboard players operation #sub_ms djzc191.tmp *= #c100 djzc191.tmp
scoreboard players operation #sub_ms djzc191.tmp /= #vel_ms djzc191.tmp
scoreboard players operation #tof_ms djzc191.tmp += #sub_ms djzc191.tmp

# 气压换算：#tel_p100 (hPa*100) 四舍五入为 0.1 hPa (#tel_p_int . #tel_p_dec)
scoreboard players operation #tel_p10 djzc191.tmp = #tel_p100 djzc191.tmp
scoreboard players add #tel_p10 djzc191.tmp 5
scoreboard players operation #tel_p10 djzc191.tmp /= #c10 djzc191.tmp
scoreboard players operation #tel_p_int djzc191.tmp = #tel_p10 djzc191.tmp
scoreboard players operation #tel_p_int djzc191.tmp /= #c10 djzc191.tmp
scoreboard players operation #tel_p_dec djzc191.tmp = #tel_p10 djzc191.tmp
scoreboard players operation #tel_p_dec djzc191.tmp %= #c10 djzc191.tmp

function djzc191:game/lib_ballistics_report_telemetry_macro with storage djzc191:tel
