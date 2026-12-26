advancement revoke @s only djzc444:score/kill_high_threat
execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute unless entity @s[team=CT] unless entity @s[team=T] run return fail
#击杀高威胁目标总计+#kill_ht（不叠加普通击杀）
scoreboard players operation @s djzc.score += #kill_ht djzc.option
scoreboard players operation #gain djzc.score_state = #kill_ht djzc.option
function djzc444:score/actionbar with storage djzc:score ab.kill_ht