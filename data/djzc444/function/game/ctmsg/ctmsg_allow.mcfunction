scoreboard players reset @s djzc.ctmsg
execute if entity @s[team=T] run advancement grant @s only djzc444:fight/infowar
execute as @s run tellraw @a[team=CT] {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.allow",fallback:"赞成！"}]}
playsound entity.piglin.jealous player @a[team=CT] ~ ~ ~ 100
function djzc444:score/msg_respond with storage djzc:score team.ct