#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 回满全部测试假人
title @s actionbar [{translate:"djzc.msg.test_dummy.prefix",fallback:"[测试假人] ",color:"gold"},{translate:"djzc.msg.test_dummy.heal_all",fallback:"已将全部测试假人恢复满血。",color:"green"}]
execute as @e[type=mannequin,tag=djzc.test_dummy] run function djzc444:option/test_tool/dummy/heal_self