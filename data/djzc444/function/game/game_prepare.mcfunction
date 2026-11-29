#这一段是Deepseek生成的
#重置虚拟玩家的分数
scoreboard players set #total_players djzc.prepare 0
scoreboard players set #ready_players djzc.prepare 0

#统计玩家总数
execute as @a[team=T] run scoreboard players add #total_players djzc.prepare 1
execute as @a[team=CT] run scoreboard players add #total_players djzc.prepare 1

#统计准备就绪的玩家数
execute as @a[team=T] if score @s djzc.prepare matches 1 run scoreboard players add #ready_players djzc.prepare 1
execute as @a[team=CT] if score @s djzc.prepare matches 1 run scoreboard players add #ready_players djzc.prepare 1
#统计prepare分数不为0的玩家数
#当存在至少一名玩家，且所有在线玩家都已准备时，才启动游戏
execute if score #total_players djzc.prepare matches 1.. if score #total_players djzc.prepare = #ready_players djzc.prepare run function djzc444:game/start