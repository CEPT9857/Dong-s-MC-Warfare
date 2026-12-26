execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute unless entity @s[team=CT] unless entity @s[team=T] run return fail
function djzc444:score/msg_begin
#请求支援不计分，只记录为频道最近指令
execute if score #msg_chan djzc.score_state matches 1 run function djzc444:score/msg_record with storage djzc:score team.ct
execute if score #msg_chan djzc.score_state matches 2 run function djzc444:score/msg_record with storage djzc:score team.t