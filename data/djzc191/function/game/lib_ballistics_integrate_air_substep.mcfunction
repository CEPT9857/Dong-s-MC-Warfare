# RK2 中点法单子步积分（dt=0.5 tick，主要除法用 floorDiv(x+d/2,d) 对称取整，降低负向取整偏置；仍存在定点量化误差）
# 输入/更新：#vx, #vy, #vz (scale=10000), #rho (0.1‰ 刻度，10000 = 1.225 kg/m³), #g_sub（每 tick 两步：djzc191.const 的 #g_air_a=122 与 #g_air_b=123，合计 245 = 0.0245）

# --- Stage 1: 计算起点速率 |v| (scale=500 -> rdiv(v,20)) ---
scoreboard players operation #vxs djzc191.tmp = #vx djzc191.tmp
scoreboard players operation #vxs djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #vxs djzc191.tmp /= #c20 djzc191.tmp
scoreboard players operation #vys djzc191.tmp = #vy djzc191.tmp
scoreboard players operation #vys djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #vys djzc191.tmp /= #c20 djzc191.tmp
scoreboard players operation #vzs djzc191.tmp = #vz djzc191.tmp
scoreboard players operation #vzs djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #vzs djzc191.tmp /= #c20 djzc191.tmp

scoreboard players operation #s1 djzc191.tmp = #vxs djzc191.tmp
scoreboard players operation #s1 djzc191.tmp *= #vxs djzc191.tmp
scoreboard players operation #s2 djzc191.tmp = #vys djzc191.tmp
scoreboard players operation #s2 djzc191.tmp *= #vys djzc191.tmp
scoreboard players operation #s3 djzc191.tmp = #vzs djzc191.tmp
scoreboard players operation #s3 djzc191.tmp *= #vzs djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp = #s1 djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp += #s2 djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp += #s3 djzc191.tmp

scoreboard players operation #ax djzc191.tmp = #vxs djzc191.tmp
execute if score #ax djzc191.tmp matches ..-1 run scoreboard players operation #ax djzc191.tmp *= #cm1 djzc191.tmp
scoreboard players operation #ay djzc191.tmp = #vys djzc191.tmp
execute if score #ay djzc191.tmp matches ..-1 run scoreboard players operation #ay djzc191.tmp *= #cm1 djzc191.tmp
scoreboard players operation #az djzc191.tmp = #vzs djzc191.tmp
execute if score #az djzc191.tmp matches ..-1 run scoreboard players operation #az djzc191.tmp *= #cm1 djzc191.tmp
scoreboard players operation #sqrt_x djzc191.tmp = #ax djzc191.tmp
execute if score #ay djzc191.tmp > #sqrt_x djzc191.tmp run scoreboard players operation #sqrt_x djzc191.tmp = #ay djzc191.tmp
execute if score #az djzc191.tmp > #sqrt_x djzc191.tmp run scoreboard players operation #sqrt_x djzc191.tmp = #az djzc191.tmp
scoreboard players add #sqrt_x djzc191.tmp 1
function djzc191:game/lib_ballistics_isqrt

scoreboard players operation #krho djzc191.tmp = @s djzc191.b_drag_k
execute unless score #krho djzc191.tmp matches 1.. run scoreboard players operation #krho djzc191.tmp = #c117 djzc191.tmp
scoreboard players operation #krho djzc191.tmp *= #rho djzc191.tmp
scoreboard players operation #krho djzc191.tmp += #c50 djzc191.tmp
scoreboard players operation #krho djzc191.tmp /= #c1000 djzc191.tmp
scoreboard players operation #fppm djzc191.tmp = #krho djzc191.tmp
scoreboard players operation #fppm djzc191.tmp *= #sqrt_x djzc191.tmp
scoreboard players operation #fppm djzc191.tmp += #c500 djzc191.tmp
scoreboard players operation #fppm djzc191.tmp /= #c1000 djzc191.tmp

# 中点速度 v_mid = v + 0.5 * dv1
scoreboard players operation #dvx djzc191.tmp = #vx djzc191.tmp
scoreboard players operation #dvx djzc191.tmp += #c50 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp /= #c100 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp *= #fppm djzc191.tmp
scoreboard players operation #dvx djzc191.tmp += #c5000 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp /= #c10000 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp += #c1 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #vxm djzc191.tmp = #vx djzc191.tmp
scoreboard players operation #vxm djzc191.tmp -= #dvx djzc191.tmp

scoreboard players operation #dvy djzc191.tmp = #vy djzc191.tmp
scoreboard players operation #dvy djzc191.tmp += #c50 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp /= #c100 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp *= #fppm djzc191.tmp
scoreboard players operation #dvy djzc191.tmp += #c5000 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp /= #c10000 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp += #g_sub djzc191.tmp
scoreboard players operation #dvy djzc191.tmp += #c1 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #vym djzc191.tmp = #vy djzc191.tmp
scoreboard players operation #vym djzc191.tmp -= #dvy djzc191.tmp

scoreboard players operation #dvz djzc191.tmp = #vz djzc191.tmp
scoreboard players operation #dvz djzc191.tmp += #c50 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp /= #c100 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp *= #fppm djzc191.tmp
scoreboard players operation #dvz djzc191.tmp += #c5000 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp /= #c10000 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp += #c1 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #vzm djzc191.tmp = #vz djzc191.tmp
scoreboard players operation #vzm djzc191.tmp -= #dvz djzc191.tmp

# --- Stage 2: 中点速率 |v_mid| 并完成完整子步更新 ---
scoreboard players operation #vxs djzc191.tmp = #vxm djzc191.tmp
scoreboard players operation #vxs djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #vxs djzc191.tmp /= #c20 djzc191.tmp
scoreboard players operation #vys djzc191.tmp = #vym djzc191.tmp
scoreboard players operation #vys djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #vys djzc191.tmp /= #c20 djzc191.tmp
scoreboard players operation #vzs djzc191.tmp = #vzm djzc191.tmp
scoreboard players operation #vzs djzc191.tmp += #c10 djzc191.tmp
scoreboard players operation #vzs djzc191.tmp /= #c20 djzc191.tmp

scoreboard players operation #s1 djzc191.tmp = #vxs djzc191.tmp
scoreboard players operation #s1 djzc191.tmp *= #vxs djzc191.tmp
scoreboard players operation #s2 djzc191.tmp = #vys djzc191.tmp
scoreboard players operation #s2 djzc191.tmp *= #vys djzc191.tmp
scoreboard players operation #s3 djzc191.tmp = #vzs djzc191.tmp
scoreboard players operation #s3 djzc191.tmp *= #vzs djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp = #s1 djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp += #s2 djzc191.tmp
scoreboard players operation #sqrt_in djzc191.tmp += #s3 djzc191.tmp
function djzc191:game/lib_ballistics_isqrt

scoreboard players operation #fppm djzc191.tmp = #krho djzc191.tmp
scoreboard players operation #fppm djzc191.tmp *= #sqrt_x djzc191.tmp
scoreboard players operation #fppm djzc191.tmp += #c500 djzc191.tmp
scoreboard players operation #fppm djzc191.tmp /= #c1000 djzc191.tmp

# 累加本子步位移: dpos += rdiv(v_mid, 2)
scoreboard players operation #step_x djzc191.tmp = #vxm djzc191.tmp
scoreboard players operation #step_x djzc191.tmp += #c1 djzc191.tmp
scoreboard players operation #step_x djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #dx djzc191.tmp += #step_x djzc191.tmp

scoreboard players operation #step_y djzc191.tmp = #vym djzc191.tmp
scoreboard players operation #step_y djzc191.tmp += #c1 djzc191.tmp
scoreboard players operation #step_y djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #dy djzc191.tmp += #step_y djzc191.tmp

scoreboard players operation #step_z djzc191.tmp = #vzm djzc191.tmp
scoreboard players operation #step_z djzc191.tmp += #c1 djzc191.tmp
scoreboard players operation #step_z djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #dz djzc191.tmp += #step_z djzc191.tmp

# 更新速度: v += dv_mid
scoreboard players operation #dvx djzc191.tmp = #vxm djzc191.tmp
scoreboard players operation #dvx djzc191.tmp += #c50 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp /= #c100 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp *= #fppm djzc191.tmp
scoreboard players operation #dvx djzc191.tmp += #c5000 djzc191.tmp
scoreboard players operation #dvx djzc191.tmp /= #c10000 djzc191.tmp
scoreboard players operation #vx djzc191.tmp -= #dvx djzc191.tmp

scoreboard players operation #dvy djzc191.tmp = #vym djzc191.tmp
scoreboard players operation #dvy djzc191.tmp += #c50 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp /= #c100 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp *= #fppm djzc191.tmp
scoreboard players operation #dvy djzc191.tmp += #c5000 djzc191.tmp
scoreboard players operation #dvy djzc191.tmp /= #c10000 djzc191.tmp
scoreboard players operation #vy djzc191.tmp -= #dvy djzc191.tmp
scoreboard players operation #vy djzc191.tmp -= #g_sub djzc191.tmp

scoreboard players operation #dvz djzc191.tmp = #vzm djzc191.tmp
scoreboard players operation #dvz djzc191.tmp += #c50 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp /= #c100 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp *= #fppm djzc191.tmp
scoreboard players operation #dvz djzc191.tmp += #c5000 djzc191.tmp
scoreboard players operation #dvz djzc191.tmp /= #c10000 djzc191.tmp
scoreboard players operation #vz djzc191.tmp -= #dvz djzc191.tmp
