scoreboard players add #clock djzc.score_state 1
scoreboard players add @a djzc.score 0
#仅冬季战场对局中生效
execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
#分配玩家唯一编号
execute as @a unless score @s djzc.score_uid matches 1.. run function djzc444:score/uid
#本队有人阵亡时取消本队待结算的冲锋/撤退指令（读取上一tick的deathCount增量）
execute if entity @a[team=T,scores={djzc.count_die1=1..}] run scoreboard players reset @a[team=T,scores={djzc.score_ord=3..4}] djzc.score_ord_time
execute if entity @a[team=T,scores={djzc.count_die1=1..}] run scoreboard players reset @a[team=T,scores={djzc.score_ord=3..4}] djzc.score_ord
execute if entity @a[team=CT,scores={djzc.count_die1=1..}] run scoreboard players reset @a[team=CT,scores={djzc.score_ord=3..4}] djzc.score_ord_time
execute if entity @a[team=CT,scores={djzc.count_die1=1..}] run scoreboard players reset @a[team=CT,scores={djzc.score_ord=3..4}] djzc.score_ord
#维护高威胁目标标记
advancement revoke @a only djzc444:score/high_threat
#手持轰炸指示器
execute as @a[predicate=djzc444:select_boom_marker] run advancement grant @s only djzc444:score/high_threat
#特定精英：航空兵、板载兵（可在此增删兵种标签）
execute as @a[tag=ltjd] run advancement grant @s only djzc444:score/high_threat
execute as @a[tag=bzb] run advancement grant @s only djzc444:score/high_threat
#处于轰炸标记区域
$execute if entity @e[tag=mark3,type=minecraft:marker] as @e[tag=mark3,type=minecraft:marker] at @s as @a[distance=..$(r_boom),gamemode=!spectator] run advancement grant @s only djzc444:score/high_threat
#正在生效战区圈内占点的T方玩家
execute if score A djzc.gameflow matches 0 run function djzc444:score/high_threat_point with storage djzc:map a_point
execute if score B djzc.gameflow matches 0 run function djzc444:score/high_threat_point with storage djzc:map b_point
execute if score C djzc.gameflow matches 1 run function djzc444:score/high_threat_point with storage djzc:map c_point
execute if score D djzc.gameflow matches 1 run function djzc444:score/high_threat_point with storage djzc:map d_point
#步话机指令到期：冲锋/撤退窗口内无阵亡的发令者+15；进攻/防守点位超时只清除
execute as @a[scores={djzc.score_ord=3..4}] if score #clock djzc.score_state >= @s djzc.score_ord_time run function djzc444:score/order_award with storage djzc:score order.hold
execute as @a[scores={djzc.score_ord=9..16}] if score #clock djzc.score_state >= @s djzc.score_ord_time run scoreboard players reset @s djzc.score_ord
#进攻/防守点位：窗口内点位圈出现己方玩家时结算
execute if entity @a[scores={djzc.score_ord=9..16}] run function djzc444:score/order_point_tick