# 进入卧姿趴下状态（状态 0 -> 1；不额外叠加减速，1:1 对齐原版匍匐速度）
scoreboard players set @s djzc191.prone 1
scoreboard players set @s djzc191.prone_air 0
attribute @s minecraft:movement_speed modifier remove djzc191:prone_speed
execute at @s run playsound djzc191:prone.enter player @s ~ ~ ~ 0.55 0.85

# 清理该玩家可能残留的旧载体/潜影贝
scoreboard players operation #cur_pid djzc191.tmp = @s djzc191.p_uid
execute as @e[type=minecraft:text_display,tag=djzc191.prone_veh] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run function djzc191:game/lib_prone_kill_veh
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run tp @s ~ -2112 ~
execute as @e[type=minecraft:shulker,tag=djzc191.prone_cap] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run kill @s

# 高空召唤初始化后立即同步到玩家头顶 Y+1.32（> 0.60+0.50=1.10m 台阶抬升空间，且 < 1.50m 潜行阈值，稳锁卧姿）
execute at @s positioned ~ 2112 ~ summon minecraft:text_display run function djzc191:game/lib_prone_init
execute at @s as @e[type=minecraft:text_display,tag=djzc191.prone_veh] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run tp @s ~ ~1.32 ~
