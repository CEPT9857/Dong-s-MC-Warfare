#射线检测 - 枪械子弹双dx=0精确AABB实体碰撞判定
#@s = 射线标记实体，执行位置 = 射线点P
#数学原理：
#第一次偏移P1 = P - 0.92，dx=0盒子为[P-0.92, P+0.08]
#第二次相对P1偏移+0.84得P2 = P - 0.08，dx=0盒子为[P-0.08, P+0.92]
#实体真实AABB [a,b]同时与两盒相交 <=> a < P+0.08 且 b > P-0.08 <=> P落在[a-0.08, b+0.08]内

#双dx=0精确相交筛选候选目标
execute positioned ~-0.92 ~-0.92 ~-0.92 as @e[type=!#djzc555:non_living,tag=!djzc555.ray_marker,tag=!djzc555.ray_caster,dx=0,dy=0,dz=0] positioned ~0.84 ~0.84 ~0.84 if entity @s[dx=0,dy=0,dz=0] run tag @s add djzc555.ray_hit_cand

#排除旁观模式玩家(不使用@e[gamemode=!spectator]，防止误排怪物/盔甲架/假人)
tag @a[tag=djzc555.ray_hit_cand,gamemode=spectator] remove djzc555.ray_hit_cand

#候选收尾选择器统一带dx=-0.92盒（即[P-0.92,P+1]^3，包含上面两次判定盒）：候选必与第一次判定盒相交，故必在盒内，语义不变；带盒走局部区块检索，避免无边界选择器遍历所有维度全部实体
#排除已死亡正在倒地消散的生物尸体(仅对命中候选题验，平时零开销且兼容无DeathTime的非生物实体)
execute as @e[tag=djzc555.ray_hit_cand,dx=-0.92,dy=-0.92,dz=-0.92] if data entity @s DeathTime unless entity @s[nbt={DeathTime:0s}] run tag @s remove djzc555.ray_hit_cand

#无有效候选目标直接返回
execute unless entity @e[tag=djzc555.ray_hit_cand,dx=-0.92,dy=-0.92,dz=-0.92,limit=1] run return 0

#从候选目标中挑出距当前射线点最近的一个，锁定为唯一命中目标
tag @e[tag=djzc555.ray_hit_cand,dx=-0.92,dy=-0.92,dz=-0.92,limit=1,sort=nearest] add djzc555.ray_hit_best
data modify entity @s data.hit_entity set from entity @e[tag=djzc555.ray_hit_best,dx=-0.92,dy=-0.92,dz=-0.92,limit=1] UUID
tag @e[tag=djzc555.ray_hit_best,dx=-0.92,dy=-0.92,dz=-0.92,limit=1] add djzc555.ray_target
tag @e[tag=djzc555.ray_hit_best,dx=-0.92,dy=-0.92,dz=-0.92] remove djzc555.ray_hit_best
tag @e[tag=djzc555.ray_hit_cand,dx=-0.92,dy=-0.92,dz=-0.92] remove djzc555.ray_hit_cand
