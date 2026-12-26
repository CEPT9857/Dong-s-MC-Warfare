execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute unless entity @s[team=CT] unless entity @s[team=T] run return fail
function djzc444:score/msg_begin
#频道最近一条指令需在5秒内、由其他玩家发出，且本人未对该消息响应过，响应者+10
$execute unless score $(team).type djzc.score_state matches 3..16 run return fail
scoreboard players operation #diff djzc.score_state = #clock djzc.score_state
$scoreboard players operation #diff djzc.score_state -= $(team).time djzc.score_state
execute if score #diff djzc.score_state > #win_respond djzc.option run return fail
$execute if score @s djzc.score_uid = $(team).uid djzc.score_state run return fail
$execute if score @s djzc.score_resp = $(team).id djzc.score_state run return fail
scoreboard players operation @s djzc.score += #respond djzc.option
$scoreboard players operation @s djzc.score_resp = $(team).id djzc.score_state
scoreboard players operation #gain djzc.score_state = #respond djzc.option
function djzc444:score/actionbar with storage djzc:score ab.command