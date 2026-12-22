scoreboard players reset @s djzc.ctmsg
execute if entity @s[team=T] run advancement grant @s only djzc444:fight/infowar
execute as @s run tellraw @a[team=CT] {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.enemy",fallback:"发现敌人！"}]}
playsound entity.piglin.celebrate player @a[team=CT] ~ ~ ~ 100
scoreboard players set #msg_chan djzc.score_state 1
scoreboard players set #msg_type djzc.score_state 5
function djzc444:score/msg_enemy with storage djzc:score