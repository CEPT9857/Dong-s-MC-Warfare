# 冬季战场API生命周期钩子：玩家选择或更换兵种时重置其191临时状态，并在兵种管理勾选“人手一把191”时追加一套QBZ-191全套（测试假人换兵种也会触发，仅玩家生效）
execute unless entity @s[type=minecraft:player] run return 0
execute if score @s djzc191.prone matches 1 at @s run function djzc191:game/lib_api_prone_reset
execute if score @s djzc191.p_uid matches 1.. at @s run function djzc191:game/lib_animation_clear_ie_leftclick
# 兵种管理勾选“人手一把191”时，在兵种装备发完后追加一套QBZ-191全套（单行版无冬季战场API存储时跳过，避免查询不存在的计分板）
execute if data storage djzc:api addons if score 人手一把191 djzc.type matches 1 run function djzc191:weapon/qbz191_kit
