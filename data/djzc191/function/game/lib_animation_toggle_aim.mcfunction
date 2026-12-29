scoreboard players set @s djzc191.hud_cd 45
# 切换开镜/腰射状态（退出开镜时立即清除移速修饰符，绝不卡死移速）
execute if score @s djzc191.state matches 2 run return 0
execute if score @s djzc191.state matches 8 run return 0
execute if score @s djzc191.state matches 9..10 run return 0
scoreboard players set @s djzc191.tmp 0
execute if score @s djzc191.aim_lock matches 1 run scoreboard players set @s djzc191.tmp 888
execute if score @s djzc191.tmp matches 888 run scoreboard players set @s djzc191.aim_lock 0
execute if score @s djzc191.tmp matches 888 run scoreboard players set @s djzc191.state 7
execute if score @s djzc191.tmp matches 888 run scoreboard players set @s djzc191.frame 1
execute if score @s djzc191.tmp matches 888 run function djzc191:game/lib_animation_clear_ads_zoom
execute if score @s djzc191.tmp matches 888 at @s run playsound djzc191:weapon.qbz191.aim_out player @s ~ ~ ~ 0.6 1.0
execute unless score @s djzc191.tmp matches 888 run scoreboard players set @s djzc191.aim_lock 1
execute unless score @s djzc191.tmp matches 888 run scoreboard players set @s djzc191.state 4
execute unless score @s djzc191.tmp matches 888 run scoreboard players set @s djzc191.frame 1
execute unless score @s djzc191.tmp matches 888 at @s run playsound djzc191:weapon.qbz191.aim_in player @s ~ ~ ~ 0.6 1.0
