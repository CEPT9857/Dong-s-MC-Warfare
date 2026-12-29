scoreboard players set @s djzc191.hud_cd 45
# 启动枪口刺刀突刺动画并清除开镜移速修饰符
execute if score @s djzc191.state matches 2 run return 0
execute if score @s djzc191.state matches 9..10 run return 0
scoreboard players set @s djzc191.state 8
scoreboard players set @s djzc191.frame 1
scoreboard players set @s djzc191.aim_lock 0
function djzc191:game/lib_animation_clear_ads_zoom
execute at @s run playsound djzc191:weapon.qbz191.bayonet_stab player @a ~ ~ ~ 0.85 1.0
execute at @s anchored eyes positioned ^ ^ ^2.0 run particle minecraft:sweep_attack ~ ~ ~ 0 0 0 0 1
