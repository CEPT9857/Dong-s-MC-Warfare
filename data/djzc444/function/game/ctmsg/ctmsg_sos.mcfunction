scoreboard players reset @s djzc.ctmsg
execute if entity @s[team=T] run advancement grant @s only djzc444:fight/infowar
execute as @s run tellraw @a[team=CT] {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.sos",fallback:"请求支援！"}]}
playsound entity.piglin.retreat player @a[team=CT] ~ ~ ~ 100
scoreboard players set #msg_chan djzc.score_state 1
scoreboard players set #msg_type djzc.score_state 6
function djzc444:score/msg_sos