# 全服每 tick 主调度：驱动玩家武器状态机与飞行中 QBZ-191 真实外弹道弹头
# 检测冬战对局状态（game djzc.gameflow=1为对局进行中）；单行版无冬季战场API存储时跳过，避免查询不存在的计分板
scoreboard players set #djzc_in_game djzc191.tmp 0
execute if data storage djzc:api addons if score game djzc.gameflow matches 1 run scoreboard players set #djzc_in_game djzc191.tmp 1
execute as @a at @s run function djzc191:player/tick
function djzc191:game/lib_combat_tick_target_block
function djzc191:game/lib_ballistics_tick_all
# 卧姿压顶孤儿清扫每 20 tick 执行一次（降低每 tick 4 次全局实体扫描开销）
scoreboard players add #prone_sweep_tick djzc191.const 1
execute if score #prone_sweep_tick djzc191.const matches 20.. run scoreboard players set #prone_sweep_tick djzc191.const 0
execute if score #prone_sweep_tick djzc191.const matches 0 run function djzc191:game/lib_prone_sweep_orphans
# 穿戴防弹魔咒装备解锁对应等级成就：每 20 tick 检查一次在线玩家
scoreboard players add #armor_adv_cd djzc191.const 1
execute if score #armor_adv_cd djzc191.const matches 20.. run scoreboard players set #armor_adv_cd djzc191.const 0
execute if score #armor_adv_cd djzc191.const matches 0 as @a run function djzc191:game/lib_combat_tick_armor_adv
# 对局进行中暂停村民191交易周期注入
execute unless score #djzc_in_game djzc191.tmp matches 1 run function djzc191:game/lib_combat_tick_villager_trades
