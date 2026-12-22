scoreboard players reset @s djzc.tmsg
execute if entity @s[team=CT] run advancement grant @s only djzc444:fight/infowar
execute as @s run tellraw @a[team=T] {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.allow",fallback:"赞成！"}]}
playsound entity.piglin.jealous player @a[team=T] ~ ~ ~ 100
function djzc444:score/msg_respond with storage djzc:score team.t