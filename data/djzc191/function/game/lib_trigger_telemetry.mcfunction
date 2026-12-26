# 触发器：玩家无OP切换外弹道遥测输出（对局进行中禁用）
scoreboard players set @s djzc191_telemetry 0
execute if score #djzc_in_game djzc191.tmp matches 1 run return run function djzc191:game/lib_combat_wartime_deny
function djzc191:game/lib_ballistics_toggle_telemetry
