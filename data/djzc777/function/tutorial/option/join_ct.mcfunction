scoreboard players reset @s djzc.option
#转发trigger
scoreboard players set @s djzc.option 9
#调整出生点，并传送到配装处
spawnpoint @s -405 30 -809
tp @s -405 30 -809
#切换成冒险模式
gamemode adventure @s
#调整阶段
scoreboard players set @s djzc.tutorial -1