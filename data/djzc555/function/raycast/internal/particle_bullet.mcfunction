#枪械子弹曳光节流：距枪口4步以上每3步生成一颗微曳光点
#@s = 射线标记实体，已确认位于可穿透方块内
scoreboard players operation #mod djzc555.ray_dist = @s djzc555.ray_dist
scoreboard players set #3 djzc555.ray_dist 3
scoreboard players operation #mod djzc555.ray_dist %= #3 djzc555.ray_dist
execute if score #mod djzc555.ray_dist matches 0 at @s run function djzc555:raycast/internal/particle with entity @s data
