#指令达成：按对应得分键加分、提示并清除待结算状态
$scoreboard players operation @s djzc.score += $(gain) djzc.option
$scoreboard players operation #gain djzc.score_state = $(gain) djzc.option
function djzc444:score/actionbar with storage djzc:score ab.command
scoreboard players reset @s djzc.score_ord
scoreboard players reset @s djzc.score_ord_time