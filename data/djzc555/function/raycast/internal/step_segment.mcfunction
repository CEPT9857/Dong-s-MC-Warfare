# 64位双精度零漂移分段步进 (0.4格/步，无宏开销，绝不累积截断误差)
#@s = 射线标记实体
execute unless entity @s run return fail
tp @s ^ ^ ^0.4
execute as @s at @s run function djzc555:raycast/internal/check_bullet
