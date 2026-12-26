#防止玩家在对局中乱点
execute as @p if score game djzc.gameflow matches 1 run return run tellraw @s {translate:"djzc.msg.no_map",fallback:"系统拒绝了你的要求，对局中改地图会出BUG。",color:red}
#切换地图，然后传送到靶场
scoreboard players set map djzc.map 101
function djzc888:map_swich
tp @p -381 20 -750