# 191弹头命中原版标靶：按1.21.11原版TargetBlock机制计算信号强度并输出红石信号（非箭弹射物8 tick）
# 执行上下文：@s = 子弹，storage djzc555:raycast result 提供命中点 x/y/z（0.4m步进采样点）

# 0. 模拟原版hasScheduledTick：该标靶已在激活计时中则忽略本次命中
$execute positioned $(x) $(y) $(z) align xyz if entity @e[type=minecraft:marker,tag=djzc191.target_active,distance=..0.1] run return 0

# 1. 命中点方块内坐标 frac（千分位定点）：(floor(坐标×1000) mod 1000 + 1000) mod 1000
execute store result score #tg_x djzc191.tmp run data get storage djzc555:raycast result.x 1000
execute store result score #tg_y djzc191.tmp run data get storage djzc555:raycast result.y 1000
execute store result score #tg_z djzc191.tmp run data get storage djzc555:raycast result.z 1000
scoreboard players operation #tg_x djzc191.tmp %= #c1000 djzc191.tmp
scoreboard players operation #tg_y djzc191.tmp %= #c1000 djzc191.tmp
scoreboard players operation #tg_z djzc191.tmp %= #c1000 djzc191.tmp
execute if score #tg_x djzc191.tmp matches ..-1 run scoreboard players add #tg_x djzc191.tmp 1000
execute if score #tg_y djzc191.tmp matches ..-1 run scoreboard players add #tg_y djzc191.tmp 1000
execute if score #tg_z djzc191.tmp matches ..-1 run scoreboard players add #tg_z djzc191.tmp 1000

# 2. 各轴到方块中心轴线的偏移 |frac - 0.5|（0..500）
scoreboard players remove #tg_x djzc191.tmp 500
scoreboard players remove #tg_y djzc191.tmp 500
scoreboard players remove #tg_z djzc191.tmp 500
execute if score #tg_x djzc191.tmp matches ..-1 run scoreboard players operation #tg_x djzc191.tmp *= #cm1 djzc191.tmp
execute if score #tg_y djzc191.tmp matches ..-1 run scoreboard players operation #tg_y djzc191.tmp *= #cm1 djzc191.tmp
execute if score #tg_z djzc191.tmp matches ..-1 run scoreboard players operation #tg_z djzc191.tmp *= #cm1 djzc191.tmp

# 3. 取子弹飞行方向绝对值最大的轴为命中面法线轴，命中面上两轴偏移的较大值记为 dist
scoreboard players operation #tg_vx djzc191.tmp = @s djzc191.b_vx
scoreboard players operation #tg_vy djzc191.tmp = @s djzc191.b_vy
scoreboard players operation #tg_vz djzc191.tmp = @s djzc191.b_vz
execute if score #tg_vx djzc191.tmp matches ..-1 run scoreboard players operation #tg_vx djzc191.tmp *= #cm1 djzc191.tmp
execute if score #tg_vy djzc191.tmp matches ..-1 run scoreboard players operation #tg_vy djzc191.tmp *= #cm1 djzc191.tmp
execute if score #tg_vz djzc191.tmp matches ..-1 run scoreboard players operation #tg_vz djzc191.tmp *= #cm1 djzc191.tmp
# 默认X轴主导（|vx|最大或并列）：dist = max(y,z)
scoreboard players operation #tg_d djzc191.tmp = #tg_y djzc191.tmp
execute if score #tg_z djzc191.tmp > #tg_d djzc191.tmp run scoreboard players operation #tg_d djzc191.tmp = #tg_z djzc191.tmp
# |vy|最大：dist = max(x,z)
execute if score #tg_vy djzc191.tmp >= #tg_vx djzc191.tmp if score #tg_vy djzc191.tmp >= #tg_vz djzc191.tmp run scoreboard players operation #tg_d djzc191.tmp = #tg_x djzc191.tmp
execute if score #tg_vy djzc191.tmp >= #tg_vx djzc191.tmp if score #tg_vy djzc191.tmp >= #tg_vz djzc191.tmp if score #tg_z djzc191.tmp > #tg_d djzc191.tmp run scoreboard players operation #tg_d djzc191.tmp = #tg_z djzc191.tmp
# |vz|严格最大：dist = max(x,y)
execute if score #tg_vz djzc191.tmp > #tg_vx djzc191.tmp if score #tg_vz djzc191.tmp > #tg_vy djzc191.tmp run scoreboard players operation #tg_d djzc191.tmp = #tg_x djzc191.tmp
execute if score #tg_vz djzc191.tmp > #tg_vx djzc191.tmp if score #tg_vz djzc191.tmp > #tg_vy djzc191.tmp if score #tg_y djzc191.tmp > #tg_d djzc191.tmp run scoreboard players operation #tg_d djzc191.tmp = #tg_y djzc191.tmp

# 4. 原版强度公式：power = max(1, floor(15 × clamp((0.5 - dist) / 0.5, 0, 1)))
scoreboard players set #tg_p djzc191.tmp 500
scoreboard players operation #tg_p djzc191.tmp -= #tg_d djzc191.tmp
scoreboard players operation #tg_p djzc191.tmp *= #c15 djzc191.tmp
scoreboard players operation #tg_p djzc191.tmp /= #c500 djzc191.tmp
execute if score #tg_p djzc191.tmp matches ..0 run scoreboard players set #tg_p djzc191.tmp 1

# 4.5 命中靶心（信号强度15）时向开枪者授予原版「正中靶心」成就
execute if score #tg_p djzc191.tmp matches 15 run advancement grant @a[tag=djzc191.shooter] only minecraft:adventure/bullseye

# 5. 写入标靶power并登记8 tick激活计时标记（对应原版setBlock+scheduleTick）
execute store result storage djzc191:target_block power int 1 run scoreboard players get #tg_p djzc191.tmp
$execute positioned $(x) $(y) $(z) align xyz run function djzc191:game/lib_combat_target_block_apply with storage djzc191:target_block
$execute positioned $(x) $(y) $(z) align xyz run summon minecraft:marker ~ ~ ~ {Tags:["djzc191.target_active"]}
$execute positioned $(x) $(y) $(z) align xyz run scoreboard players set @e[type=minecraft:marker,tag=djzc191.target_active,distance=..0.1,limit=1] djzc191.target_t 8
