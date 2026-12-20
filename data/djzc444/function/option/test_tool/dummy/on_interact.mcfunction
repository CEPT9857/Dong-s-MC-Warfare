# 右键测试假人的交互实体：记录最近右键的交互实体编号并打开测试假人控制台
advancement revoke @s only djzc444:tool/dummy_interact
# 仅创造模式或debug模式玩家可配置
execute unless entity @s[gamemode=creative] unless score debug djzc.option matches 1 run return 0
# 取视线方向7格内最近的测试假人交互实体编号
scoreboard players set #sel djzc.test_dummy_calc 0
execute at @s anchored eyes as @e[type=interaction,tag=djzc.test_dummy_hit,distance=..7,sort=nearest,limit=1] run scoreboard players operation #sel djzc.test_dummy_calc = @s djzc.test_dummy_uid
execute if score #sel djzc.test_dummy_calc matches 0 run return 0
# 更新选中标记
tag @e[type=mannequin,tag=djzc.test_dummy_sel] remove djzc.test_dummy_sel
execute as @e[type=mannequin,tag=djzc.test_dummy] if score @s djzc.test_dummy_uid = #sel djzc.test_dummy_calc run tag @s add djzc.test_dummy_sel
# 假人已死亡时按阵亡播报并清理孤立的交互实体
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] as @e[type=interaction,tag=djzc.test_dummy_hit] if score @s djzc.test_dummy_uid = #sel djzc.test_dummy_calc at @s run function djzc444:option/test_tool/dummy/dead_cleanup
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
function djzc444:option/test_tool/dummy/config_router