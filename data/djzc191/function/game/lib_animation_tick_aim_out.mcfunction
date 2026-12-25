# 收枪退镜过渡(5帧)：清除开镜专属移速修饰符，结束回归idle
$execute if score @s djzc191.frame matches 1 run item modify entity @s $(slot) djzc191:frame/aim_out_01
$execute if score @s djzc191.frame matches 2 run item modify entity @s $(slot) djzc191:frame/aim_out_02
$execute if score @s djzc191.frame matches 3 run item modify entity @s $(slot) djzc191:frame/aim_out_03
$execute if score @s djzc191.frame matches 4 run item modify entity @s $(slot) djzc191:frame/aim_out_04
$execute if score @s djzc191.frame matches 5 run item modify entity @s $(slot) djzc191:frame/aim_out_05
execute if score @s djzc191.zoom_mode matches 1.. run function djzc191:game/lib_animation_clear_ads_zoom
scoreboard players add @s djzc191.frame 1
execute if score @s djzc191.frame matches 6.. run scoreboard players set @s djzc191.state 0
execute if score @s djzc191.frame matches 6.. run scoreboard players set @s djzc191.frame 0
$execute if score @s djzc191.state matches 0 run item modify entity @s $(slot) djzc191:frame/idle
