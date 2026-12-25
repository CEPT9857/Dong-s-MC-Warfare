# 按 djzc191.ml_frame (1..6) 驱动弹匣拇指退弹 3D 帧
execute unless data storage djzc191:ml {mag_slot:"weapon.mainhand"} unless data storage djzc191:ml {mag_slot:"weapon.offhand"} run return 0
$execute if score @s djzc191.ml_frame matches 1 run item modify entity @s $(mag_slot) djzc191:mag_frame/unload_01
$execute if score @s djzc191.ml_frame matches 2 run item modify entity @s $(mag_slot) djzc191:mag_frame/unload_02
$execute if score @s djzc191.ml_frame matches 3 run item modify entity @s $(mag_slot) djzc191:mag_frame/unload_03
$execute if score @s djzc191.ml_frame matches 4 run item modify entity @s $(mag_slot) djzc191:mag_frame/unload_04
$execute if score @s djzc191.ml_frame matches 5 run item modify entity @s $(mag_slot) djzc191:mag_frame/unload_05
$execute if score @s djzc191.ml_frame matches 6 run item modify entity @s $(mag_slot) djzc191:mag_frame/unload_06
