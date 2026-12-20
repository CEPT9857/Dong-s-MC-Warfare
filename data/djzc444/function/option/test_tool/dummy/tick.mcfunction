# 启用测试假人配置按钮入口
scoreboard players enable @a djzc.test_dummy
# 处理对话框按钮请求
execute as @a[scores={djzc.test_dummy=1..}] at @s run function djzc444:option/test_tool/dummy/action
scoreboard players reset @a[scores={djzc.test_dummy=..-1}] djzc.test_dummy
# 假人召唤器右键：打开模式选择对话框
execute as @a[scores={djzc.r_click6=1..}] run function djzc444:option/test_tool/dummy/spawner_right
# 爬行检测：眼高≤0.6（趴下姿态，含爬行和水中游泳）且非鞘翅滑翔、非睡觉记为1，供召唤器模式1映射为fall_flying
scoreboard players set @a djzc.crawling 0
execute as @a at @s anchored eyes positioned ^ ^ ^ if entity @s[distance=..0.6] unless predicate djzc444:is_fall_flying unless data entity @s sleeping_pos run scoreboard players set @s djzc.crawling 1
# 血量检测与精确掉血播报
execute as @e[type=mannequin,tag=djzc.test_dummy] at @s run function djzc444:option/test_tool/dummy/health_tick
# 标记主手为空且可配置的创造/debug模式玩家
tag @a[tag=djzc.test_dummy_cfg] remove djzc.test_dummy_cfg
execute as @a unless items entity @s weapon.mainhand * run function djzc444:option/test_tool/dummy/cfg_check
# 交互框开合：空手配置者靠近时展开，否则收起避免拦截左键攻击
execute as @e[type=interaction,tag=djzc.test_dummy_hit] at @s run function djzc444:option/test_tool/dummy/hitbox_tick