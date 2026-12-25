# 全服每 tick 主调度：驱动玩家武器状态机与飞行中 QBZ-191 真实外弹道弹头
execute as @a at @s run function djzc191:player/tick
function djzc191:game/lib_ballistics_tick_all
# 卧姿压顶孤儿清扫每 20 tick 执行一次（降低每 tick 4 次全局实体扫描开销）
scoreboard players add #prone_sweep_tick djzc191.const 1
execute if score #prone_sweep_tick djzc191.const matches 20.. run scoreboard players set #prone_sweep_tick djzc191.const 0
execute if score #prone_sweep_tick djzc191.const matches 0 run function djzc191:game/lib_prone_sweep_orphans
function djzc191:game/lib_combat_tick_villager_trades
