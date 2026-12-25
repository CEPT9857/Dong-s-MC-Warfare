# 4. 计算本 tick 线段长度 seg_len_500 与步数 steps = round(seg_len / 0.4m)（0.4m = #ray_step_500 = 200 单位，下限 1 上限 #ray_max_steps = 160）
scoreboard players operation #dxs djzc191.tmp = #dx djzc191.tmp
scoreboard players operation #dxs djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #dxs djzc191.tmp /= #c20 djzc191.tmp
scoreboard players operation #dys djzc191.tmp = #dy djzc191.tmp
scoreboard players operation #dys djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #dys djzc191.tmp /= #c20 djzc191.tmp
scoreboard players operation #dzs djzc191.tmp = #dz djzc191.tmp
scoreboard players operation #dzs djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #dzs djzc191.tmp /= #c20 djzc191.tmp

scoreboard players operation #s1 djzc191.tmp = #dxs djzc191.tmp
scoreboard players operation #s1 djzc191.tmp *= #dxs djzc191.tmp
scoreboard players operation #s2 djzc191.tmp = #dys djzc191.tmp
scoreboard players operation #s2 djzc191.tmp *= #dys djzc191.tmp
scoreboard players operation #s3 djzc191.tmp = #dzs djzc191.tmp
scoreboard players operation #s3 djzc191.tmp *= #dzs djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp = #s1 djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp += #s2 djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp += #s3 djzc191.tmp
scoreboard players operation #ax djzc191.tmp = #dxs djzc191.tmp
execute if score #ax djzc191.tmp matches ..-1 run scoreboard players operation #ax djzc191.tmp *= #cm1 djzc191.tmp
scoreboard players operation #ay djzc191.tmp = #dys djzc191.tmp
execute if score #ay djzc191.tmp matches ..-1 run scoreboard players operation #ay djzc191.tmp *= #cm1 djzc191.tmp
scoreboard players operation #az djzc191.tmp = #dzs djzc191.tmp
execute if score #az djzc191.tmp matches ..-1 run scoreboard players operation #az djzc191.tmp *= #cm1 djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp = #ax djzc191.tmp
execute if score #ay djzc191.tmp > #sqrt_x djzc191.tmp run scoreboard players operation #sqrt_x djzc191.tmp = #ay djzc191.tmp
execute if score #az djzc191.tmp > #sqrt_x djzc191.tmp run scoreboard players operation #sqrt_x djzc191.tmp = #az djzc191.tmp
scoreboard players add #sqrt_x djzc191.tmp 1
function djzc191:game/lib_ballistics_isqrt

# 每步 0.4m = 200 单位 => steps = round(seg_len_500 / 200)，下限1上限160
scoreboard players operation #steps djzc191.tmp = #sqrt_x djzc191.tmp
scoreboard players operation #steps djzc191.tmp += #c100 djzc191.tmp
scoreboard players operation #steps djzc191.tmp /= #ray_step_500 djzc191.const
execute if score #steps djzc191.tmp matches ..0 run scoreboard players set #steps djzc191.tmp 1
execute if score #steps djzc191.tmp > #ray_max_steps djzc191.const run scoreboard players operation #steps djzc191.tmp = #ray_max_steps djzc191.const
