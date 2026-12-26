execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute unless entity @s[team=CT] unless entity @s[team=T] run return fail
function djzc444:score/msg_begin
execute if score #msg_chan djzc.score_state matches 1 run function djzc444:score/msg_record with storage djzc:score team.ct
execute if score #msg_chan djzc.score_state matches 2 run function djzc444:score/msg_record with storage djzc:score team.t
#冲锋/撤退/进攻/防守点位：记录指令类型与30秒到期时间，窗口结束或达成时由score/tick结算
scoreboard players operation @s djzc.score_ord = #msg_type djzc.score_state
scoreboard players operation @s djzc.score_ord_time = #clock djzc.score_state
scoreboard players operation @s djzc.score_ord_time += #win_order djzc.option