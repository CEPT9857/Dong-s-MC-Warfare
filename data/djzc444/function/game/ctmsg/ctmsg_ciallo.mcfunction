scoreboard players reset @s djzc.ctmsg
execute if entity @s[team=T] run advancement grant @s only djzc444:fight/infowar
function djzc444:score/msg_ciallo
execute unless score #ciallo_hidden djzc.score_state matches 1 as @s run tellraw @a {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.ciallo",fallback:"Ciallo～(∠・ω< )⌒★！"}]}
execute if score #ciallo_hidden djzc.score_state matches 1 as @s run tellraw @a {"selector":"@s","extra":[{"text":":"},{"translate":"djzc.msg.ciallo",fallback:"Ciallo～(∠・ω< )⌒★！","color":"#0d0721"}]}
playsound minecraft:entity.cat.purreow player @a ~ ~ ~ 100