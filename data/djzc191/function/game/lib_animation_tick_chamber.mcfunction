# QBZ-191 上膛 9 帧复进归位动画（解除空仓挂机：枪栓从挂机位沿导轨向前闭锁、枪身不旋转，帧1枪机复进音效）
$execute if score @s djzc191.frame matches 1 run item modify entity @s $(slot) djzc191:frame/chamber_01
$execute if score @s djzc191.frame matches 2 run item modify entity @s $(slot) djzc191:frame/chamber_02
$execute if score @s djzc191.frame matches 3 run item modify entity @s $(slot) djzc191:frame/chamber_03
$execute if score @s djzc191.frame matches 4 run item modify entity @s $(slot) djzc191:frame/chamber_04
$execute if score @s djzc191.frame matches 5 run item modify entity @s $(slot) djzc191:frame/chamber_05
$execute if score @s djzc191.frame matches 6 run item modify entity @s $(slot) djzc191:frame/chamber_06
$execute if score @s djzc191.frame matches 7 run item modify entity @s $(slot) djzc191:frame/chamber_07
$execute if score @s djzc191.frame matches 8 run item modify entity @s $(slot) djzc191:frame/chamber_08
$execute if score @s djzc191.frame matches 9 run item modify entity @s $(slot) djzc191:frame/chamber_09
execute if score @s djzc191.frame matches 1 at @s run playsound djzc191:weapon.qbz191.bolt_release player @s ~ ~ ~ 0.75 1.0
scoreboard players add @s djzc191.frame 1
execute if score @s djzc191.frame matches 10.. run function djzc191:game/lib_animation_finish_chamber with storage djzc191:hand
