#仅冬季战场对局中判定；时限结束且全场总分为0触发唯有和平无价
execute unless score map djzc.map matches 1..100 run return fail
scoreboard players set #sum djzc.score_state 0
execute as @a[team=CT] run scoreboard players operation #sum djzc.score_state += @s djzc.score
execute as @a[team=T] run scoreboard players operation #sum djzc.score_state += @s djzc.score
execute unless score #sum djzc.score_state matches 0 run return fail
title @a title [{translate:"djzc.advancement.peace",fallback:"唯有和平无价",color:"gold"}]
tellraw @a {translate:"djzc.advancement.peace.desc",fallback:"时限结束且全场无人得分，全体获胜",color:"green"}
scoreboard players add @a[team=CT] djzc.fight_win 1
scoreboard players add @a[team=T] djzc.fight_win 1
stopsound @a
#先撤销再授予，确保每名玩家客户端弹出原版挑战播报
advancement revoke @a only djzc444:fight/peace
advancement grant @a only djzc444:fight/peace
function djzc444:score/settle
function djzc444:game/end_custom