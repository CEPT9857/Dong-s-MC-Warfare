#设定地图代码：常规地图1..100，教程地图101..200
execute if score @s djzc.map matches 1..1000 run scoreboard players operation map djzc.map = @s djzc.map
#重置trigger，防止BUG
#只要没有叫"map"的玩家在服务器中，就不会干扰到地图选择
#后续考虑一下给所有计分板变量用“.”做前缀，保护起来
scoreboard players set @a djzc.map 0
#联动地图切换器
function djzc888:map_swich