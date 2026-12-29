scoreboard players set @s djzc191.hud_cd 45
# 启动72帧检视动画并清除开镜移速修饰符
execute if score @s djzc191.state matches 2..3 run return 0
execute if score @s djzc191.state matches 8 run return 0
execute if score @s djzc191.state matches 9..10 run return 0
scoreboard players set @s djzc191.state 3
scoreboard players set @s djzc191.frame 1
scoreboard players set @s djzc191.aim_lock 0
function djzc191:game/lib_animation_clear_ads_zoom
execute at @s run playsound djzc191:weapon.qbz191.inspect_turn player @s ~ ~ ~ 0.65 1.0

advancement grant @s only djzc191:gunsmith_nerd

scoreboard players add @s djzc191.ins_cnt 1
execute if score @s djzc191.ins_cnt matches 10.. run advancement grant @s only djzc191:mag_check_habit
