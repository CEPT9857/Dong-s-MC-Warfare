# 按 djzc191.ml_frame (1..6) 同步驱动弹匣与 5.8mm 弹药双端 3D 帧
execute unless data storage djzc191:ml {mag_slot:"weapon.mainhand",ammo_slot:"weapon.offhand"} unless data storage djzc191:ml {mag_slot:"weapon.offhand",ammo_slot:"weapon.mainhand"} run return 0
$execute if score @s djzc191.ml_frame matches 1 run item modify entity @s $(mag_slot) djzc191:mag_frame/load_01
$execute if score @s djzc191.ml_frame matches 2 run item modify entity @s $(mag_slot) djzc191:mag_frame/load_02
$execute if score @s djzc191.ml_frame matches 3 run item modify entity @s $(mag_slot) djzc191:mag_frame/load_03
$execute if score @s djzc191.ml_frame matches 4 run item modify entity @s $(mag_slot) djzc191:mag_frame/load_04
$execute if score @s djzc191.ml_frame matches 5 run item modify entity @s $(mag_slot) djzc191:mag_frame/load_05
$execute if score @s djzc191.ml_frame matches 6 run item modify entity @s $(mag_slot) djzc191:mag_frame/load_06
$execute if score @s djzc191.ml_frame matches 1 run item modify entity @s $(ammo_slot) djzc191:ammo_frame/feed_01
$execute if score @s djzc191.ml_frame matches 2 run item modify entity @s $(ammo_slot) djzc191:ammo_frame/feed_02
$execute if score @s djzc191.ml_frame matches 3 run item modify entity @s $(ammo_slot) djzc191:ammo_frame/feed_03
$execute if score @s djzc191.ml_frame matches 4 run item modify entity @s $(ammo_slot) djzc191:ammo_frame/feed_04
$execute if score @s djzc191.ml_frame matches 5 run item modify entity @s $(ammo_slot) djzc191:ammo_frame/feed_05
$execute if score @s djzc191.ml_frame matches 6 run item modify entity @s $(ammo_slot) djzc191:ammo_frame/feed_06
