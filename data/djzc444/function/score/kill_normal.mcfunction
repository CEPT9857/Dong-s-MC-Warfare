advancement revoke @s only djzc444:score/kill_normal
execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute unless entity @s[team=CT] unless entity @s[team=T] run return fail
#击杀敌方单位或测试假人+#kill
scoreboard players operation @s djzc.score += #kill djzc.option
scoreboard players operation #gain djzc.score_state = #kill djzc.option
function djzc444:score/actionbar with storage djzc:score ab.kill