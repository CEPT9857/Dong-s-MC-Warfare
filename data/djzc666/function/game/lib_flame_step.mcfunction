# 单段执行（宏：d = 距眼部格数，由 sweep 从 storage 传入）
# 返回 1 = 正常，可继续推进；返回 0 = 被实心方块挡住，sweep 停止

# 遮挡检测：段位置不在可穿透方块内 → 返回 0（墙后不再生成粒子和命中）
$execute anchored eyes positioned ^ ^ ^$(d) unless block ~ ~ ~ #minecraft:replaceable run return 0

# 粒子：精确单点（delta 全 0），严格沿视线
$execute anchored eyes positioned ^ ^ ^$(d) run particle minecraft:flame ^ ^ ^ 0 0 0 0 1 force
# 命中：段位置 2.2 格内的实体结算（排除本施法者 uid、本 tick 已命中者）
# 半径放大到 2.2 覆盖准心偏移、体型偏大和高低差目标；段间距 0.5，相邻段有重叠，靠 flame_hit 去重不会重复伤害
# tag=!flame_caster_$(uid) 只排除当前施法者，多人同时喷火时各自的火焰仍能烧到对方
$execute anchored eyes positioned ^ ^ ^$(d) as @e[tag=!flame_caster_$(uid),tag=!flame_hit,distance=..2.2] run function djzc666:game/lib_flame_burn with storage djzc666:flame

return 1
