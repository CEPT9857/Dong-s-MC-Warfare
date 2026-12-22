scoreboard players reset @s djzc.tmsg
execute if entity @s[team=CT] run advancement grant @s only djzc444:fight/infowar
execute as @s run tellraw @a[team=T] {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.retreat",fallback:"撤退！"}]}
playsound entity.piglin.admiring_item player @a[team=T] ~ ~ ~ 100
scoreboard players set #msg_chan djzc.score_state 2
scoreboard players set #msg_type djzc.score_state 4
function djzc444:score/msg_order