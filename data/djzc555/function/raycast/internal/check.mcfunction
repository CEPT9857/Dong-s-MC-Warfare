#射线检测 - 碰撞检测
#@s = 射线标记实体，位于新的检测位置
#检测方块碰撞和/或实体碰撞

#枪械子弹模式（类型3）：走独立高精度方块穿透标签与双dx=0真实AABB碰撞箱检测
execute if score @s djzc555.ray_type matches 3..4 run return run function djzc555:raycast/internal/check_bullet

#方块检测（类型0和2）：检查当前位置是否为可替换方块（空气/水/草等）
#使用 #minecraft:replaceable 与原轰炸指示器逻辑保持一致
execute unless score @s djzc555.ray_type matches 1 unless block ~ ~ ~ #minecraft:replaceable run return run function djzc555:raycast/internal/hit

#实体检测（类型1和2）：排除射线标记自身和施法者
#distance算的是实体脚部坐标，射线在视线高度飞，直接查脚部永远差一个身高，水平射击打不中
#普通体型：检测点下移1.2格再查0.7格内的实体脚部，覆盖站立生物的身高落差
#大型体型（末影龙/恶魂/监守者等）：单点够不到远离脚部的部位，交给check_large分层采样
#命中先把目标UUID写进marker的data.hit_entity，hit直接读，避免第二次选择擦边挑错实体
execute unless score @s djzc555.ray_type matches 0 at @s positioned ~ ~-1.2 ~ if entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=!#djzc555:big_target,distance=..0.7,limit=1,sort=nearest] run data modify entity @s data.hit_entity set from entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=!#djzc555:big_target,distance=..0.7,limit=1,sort=nearest] UUID
execute unless score @s djzc555.ray_type matches 0 at @s run function djzc555:raycast/internal/check_large
execute unless score @s djzc555.ray_type matches 0 if data entity @s data.hit_entity run return run function djzc555:raycast/internal/hit

#未命中：递增步数
scoreboard players add @s djzc555.ray_dist 1

#达到最大距离 → 未命中
execute if score @s djzc555.ray_dist >= @s djzc555.ray_max run return run function djzc555:raycast/internal/miss

#sleep>0 断掉同步递归，把控制权交回 tick 循环
execute if score @s djzc555.ray_sleep matches 1.. run return 0
execute if entity @s run function djzc555:raycast/internal/step with entity @s data
