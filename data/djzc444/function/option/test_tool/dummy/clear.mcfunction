#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 清除全部测试假人与交互实体
title @s actionbar [{translate:"djzc.msg.test_dummy.prefix",fallback:"[测试假人] ",color:"gold"},{translate:"djzc.msg.test_dummy.clear",fallback:"已清除全部测试假人。",color:"red"}]
kill @e[type=mannequin,tag=djzc.test_dummy]
kill @e[type=interaction,tag=djzc.test_dummy_hit]