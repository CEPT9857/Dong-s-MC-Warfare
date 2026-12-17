#射线检测 - 大型目标碰撞检测
#@s = 射线标记实体，位于当前检测位置
#大型目标身体高，单点圈不到远离脚部的部位，按体型分三档找
#窄体（监守者/铁傀儡/凋灵/劫掠兽）：两层小半径采样，保持水平精度
#宽体（恶魂/快乐恶魂/巨人）：一层大半径，覆盖几格宽的躯干
#末影龙：三个大球沿身体轴叠起来，近似它的碰撞箱
#命中后写marker的data.hit_entity，已有结果就不再往下找

#粗筛：12格内没有大型目标就直接跳过，避免普通射线每步都多扫实体
execute unless entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=#djzc555:big_target,distance=..12,limit=1] run return 0

#窄体下半身：覆盖脚部上方0.3到2.1格
execute unless data entity @s data.hit_entity at @s positioned ~ ~-1.2 ~ if entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=#djzc555:tall_target,distance=..0.9,limit=1,sort=nearest] run data modify entity @s data.hit_entity set from entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=#djzc555:tall_target,distance=..0.9,limit=1,sort=nearest] UUID

#窄体上半身：覆盖脚部上方0.9到3.9格
execute unless data entity @s data.hit_entity at @s positioned ~ ~-2.4 ~ if entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=#djzc555:tall_target,distance=..1.5,limit=1,sort=nearest] run data modify entity @s data.hit_entity set from entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=#djzc555:tall_target,distance=..1.5,limit=1,sort=nearest] UUID

#宽体：覆盖脚部上方0到5.5格，水平放宽到3.2格
execute unless data entity @s data.hit_entity at @s positioned ~ ~-2.5 ~ if entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=#djzc555:wide_target,distance=..3.2,limit=1,sort=nearest] run data modify entity @s data.hit_entity set from entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=#djzc555:wide_target,distance=..3.2,limit=1,sort=nearest] UUID

#末影龙：16格宽8格高，用三个半径8格的球分别压在脚部、中部、背部
execute unless data entity @s data.hit_entity at @s if entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=minecraft:ender_dragon,distance=..8,limit=1,sort=nearest] run data modify entity @s data.hit_entity set from entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=minecraft:ender_dragon,distance=..8,limit=1,sort=nearest] UUID
execute unless data entity @s data.hit_entity at @s positioned ~ ~-4 ~ if entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=minecraft:ender_dragon,distance=..8,limit=1,sort=nearest] run data modify entity @s data.hit_entity set from entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=minecraft:ender_dragon,distance=..8,limit=1,sort=nearest] UUID
execute unless data entity @s data.hit_entity at @s positioned ~ ~-8 ~ if entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=minecraft:ender_dragon,distance=..8,limit=1,sort=nearest] run data modify entity @s data.hit_entity set from entity @e[tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,type=minecraft:ender_dragon,distance=..8,limit=1,sort=nearest] UUID