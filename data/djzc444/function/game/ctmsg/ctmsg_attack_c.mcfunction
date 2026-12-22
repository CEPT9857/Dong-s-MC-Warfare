scoreboard players reset @s djzc.ctmsg
execute if entity @s[team=T] run advancement grant @s only djzc444:fight/infowar
execute as @s run tellraw @a[team=CT] {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.attack_c",fallback:"进攻C点！"}]}
playsound item.goat_horn.sound.2 player @a[team=CT] ~ ~ ~ 100
scoreboard players set #msg_chan djzc.score_state 1
scoreboard players set #msg_type djzc.score_state 11
function djzc444:score/msg_order