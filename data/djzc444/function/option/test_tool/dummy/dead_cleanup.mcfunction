# 配对假人已不存在：首次检测只打标记并留到下一tick（等玩家击杀成就奖励写入击杀记录队列），下一tick再调dead_report播报阵亡并清理交互实体
execute if entity @s[tag=djzc.test_dummy_dying] run return run function djzc444:option/test_tool/dummy/dead_report
tag @s add djzc.test_dummy_dying