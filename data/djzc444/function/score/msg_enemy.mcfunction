execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute unless entity @s[team=CT] unless entity @s[team=T] run return fail
function djzc444:score/msg_begin
execute if score #msg_chan djzc.score_state matches 1 run function djzc444:score/msg_record with storage djzc:score team.ct
execute if score #msg_chan djzc.score_state matches 2 run function djzc444:score/msg_record with storage djzc:score team.t
#半径r_spot内敌方玩家发光glow_sec秒，每名+#spot
$execute at @s if entity @s[team=CT] run effect give @a[team=T,gamemode=!spectator,distance=..$(r_spot)] minecraft:glowing $(glow_sec) 0 true
$execute at @s if entity @s[team=T] run effect give @a[team=CT,gamemode=!spectator,distance=..$(r_spot)] minecraft:glowing $(glow_sec) 0 true
scoreboard players set #n djzc.score_state 0
$execute at @s if entity @s[team=CT] store result score #n djzc.score_state if entity @a[team=T,gamemode=!spectator,distance=..$(r_spot)]
$execute at @s if entity @s[team=T] store result score #n djzc.score_state if entity @a[team=CT,gamemode=!spectator,distance=..$(r_spot)]
scoreboard players operation #n djzc.score_state *= #spot djzc.option
scoreboard players operation @s djzc.score += #n djzc.score_state
scoreboard players operation #gain djzc.score_state = #n djzc.score_state
function djzc444:score/actionbar with storage djzc:score ab.command