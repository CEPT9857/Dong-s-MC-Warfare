# 严谨卧姿趴下状态机（Shift+空格进入；单按空格退出；原版爬行速度；支持平滑爬楼梯/台阶；梯子自动脱离防浮空）
scoreboard players set #ss_now djzc191.tmp 0
execute if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"type_specific":{"type":"minecraft:player","input":{"sneak":true,"jump":true}}}} run scoreboard players set #ss_now djzc191.tmp 1
scoreboard players set #jump_now djzc191.tmp 0
execute if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"type_specific":{"type":"minecraft:player","input":{"jump":true}}}} run scoreboard players set #jump_now djzc191.tmp 1

# 近地判定：脚下 2 格内存在非空气方块
scoreboard players set #near_gnd djzc191.tmp 0
execute at @s unless block ~ ~-1 ~ #minecraft:air run scoreboard players set #near_gnd djzc191.tmp 1
execute at @s unless block ~ ~-2 ~ #minecraft:air run scoreboard players set #near_gnd djzc191.tmp 1

# 可攀爬物检测（仅梯子/藤蔓/脚手架脱离卧姿，杜绝“皆若空游无所依”）
scoreboard players set #bad_surf djzc191.tmp 0
execute at @s if block ~ ~ ~ #minecraft:climbable run scoreboard players set #bad_surf djzc191.tmp 1
execute at @s if block ~ ~0.5 ~ #minecraft:climbable run scoreboard players set #bad_surf djzc191.tmp 1
execute at @s if block ~ ~-0.2 ~ #minecraft:climbable run scoreboard players set #bad_surf djzc191.tmp 1

# 楼梯/台阶自适应探测：允许保持卧姿上下楼梯与台阶，抬高潜影贝压顶至 Y+1.38（< 1.50m 潜行阈值，留足 0.28m 步进余量防抽搐）
scoreboard players set #on_step djzc191.tmp 0
execute at @s if block ~ ~ ~ #minecraft:stairs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~ ~-0.2 ~ #minecraft:stairs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~0.45 ~ ~ #minecraft:stairs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~-0.45 ~ ~ #minecraft:stairs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~ ~ ~0.45 #minecraft:stairs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~ ~ ~-0.45 #minecraft:stairs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~ ~ ~ #minecraft:slabs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~ ~-0.2 ~ #minecraft:slabs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~0.45 ~ ~ #minecraft:slabs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~-0.45 ~ ~ #minecraft:slabs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~ ~ ~0.45 #minecraft:slabs run scoreboard players set #on_step djzc191.tmp 1
execute at @s if block ~ ~ ~-0.45 #minecraft:slabs run scoreboard players set #on_step djzc191.tmp 1

# 状态切换：
# - 卧姿中：单按空格边沿立即起身
# - 非卧姿：Shift+空格边沿且近地、非可攀爬物进入卧姿
scoreboard players set #toggled djzc191.tmp 0
execute if score @s djzc191.prone matches 1 if score #jump_now djzc191.tmp matches 1 unless score @s djzc191.prone_jump_edge matches 1 run scoreboard players set #toggled djzc191.tmp 1
execute if score #toggled djzc191.tmp matches 1 run function djzc191:game/lib_prone_exit
execute if score #toggled djzc191.tmp matches 0 if score #ss_now djzc191.tmp matches 1 unless score @s djzc191.prone_edge matches 1 unless score @s djzc191.prone matches 1 if score #near_gnd djzc191.tmp matches 1 if score #bad_surf djzc191.tmp matches 0 unless entity @s[gamemode=spectator] if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_swimming":false,"is_flying":false}}} unless predicate djzc191:env/in_water unless predicate djzc191:env/in_lava unless data entity @s RootVehicle run function djzc191:game/lib_prone_enter

scoreboard players operation @s djzc191.prone_edge = #ss_now djzc191.tmp
scoreboard players operation @s djzc191.prone_jump_edge = #jump_now djzc191.tmp

# 状态 0：直接返回
execute unless score @s djzc191.prone matches 1 run return 0

# 状态 1 异常退出校验（观察者/水中/熔岩/飞行/载具/梯子/高空悬空超时）
execute if score #bad_surf djzc191.tmp matches 1 run return run function djzc191:game/lib_prone_exit
execute if entity @s[gamemode=spectator] run return run function djzc191:game/lib_prone_exit
execute if predicate djzc191:env/in_water run return run function djzc191:game/lib_prone_exit
execute if predicate djzc191:env/in_lava run return run function djzc191:game/lib_prone_exit
execute if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_flying":true}}} run return run function djzc191:game/lib_prone_exit
execute if data entity @s RootVehicle run return run function djzc191:game/lib_prone_exit

# 悬空计数器：仅当脚下 2 格皆为空气时累计，满 12 tick（0.6s）自动起身
execute if score #near_gnd djzc191.tmp matches 1 run scoreboard players set @s djzc191.prone_air 0
execute if score #near_gnd djzc191.tmp matches 0 run scoreboard players add @s djzc191.prone_air 1
execute if score @s djzc191.prone_air matches 12.. run return run function djzc191:game/lib_prone_exit

# 载体完整性检查与自愈
scoreboard players operation #cur_pid djzc191.tmp = @s djzc191.p_uid
scoreboard players set #veh_ok djzc191.tmp 0
execute at @s as @e[type=minecraft:text_display,tag=djzc191.prone_veh,distance=..8] if score @s djzc191.p_uid = #cur_pid djzc191.tmp if data entity @s Passengers[0] run scoreboard players set #veh_ok djzc191.tmp 1
execute if score #veh_ok djzc191.tmp matches 0 as @e[type=minecraft:text_display,tag=djzc191.prone_veh] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run function djzc191:game/lib_prone_kill_veh
execute if score #veh_ok djzc191.tmp matches 0 at @s positioned ~ 2112 ~ summon minecraft:text_display run function djzc191:game/lib_prone_init

# 每 tick 实时同步压顶 text_display（平地 Y+1.32，楼梯/台阶区域 Y+1.38；均严格 < 1.50m 且 > 1.10m，稳锁卧姿同时平滑上下台阶）
execute if score #on_step djzc191.tmp matches 0 at @s as @e[type=minecraft:text_display,tag=djzc191.prone_veh,distance=..16] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run tp @s ~ ~1.32 ~
execute if score #on_step djzc191.tmp matches 1 at @s as @e[type=minecraft:text_display,tag=djzc191.prone_veh,distance=..16] if score @s djzc191.p_uid = #cur_pid djzc191.tmp run tp @s ~ ~1.38 ~
