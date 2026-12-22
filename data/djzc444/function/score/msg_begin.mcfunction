#每条步话机消息先清掉旧的待结算指令（发新指令覆盖旧指令状态）
scoreboard players reset @s djzc.score_ord
scoreboard players reset @s djzc.score_ord_time
scoreboard players add @s djzc.score 0
execute unless score @s djzc.score_uid matches 1.. run function djzc444:score/uid
scoreboard players add #msg_id djzc.score_state 1