# QBZ-191 退膛 39 帧动画（拔弹匣 reload_01..12 → 拉栓又归位 unchamber_bolt_01..09 → 帧22空放 → 插弹匣 reload_17..26 → 收枪回 idle unchamber_ret_01..06，落定后上保险）
$execute if score @s djzc191.frame matches 1 run item modify entity @s $(slot) djzc191:frame/reload_01
$execute if score @s djzc191.frame matches 2 run item modify entity @s $(slot) djzc191:frame/reload_02
$execute if score @s djzc191.frame matches 3 run item modify entity @s $(slot) djzc191:frame/reload_03
$execute if score @s djzc191.frame matches 4 run item modify entity @s $(slot) djzc191:frame/reload_04
$execute if score @s djzc191.frame matches 5 run item modify entity @s $(slot) djzc191:frame/reload_05
$execute if score @s djzc191.frame matches 6 run item modify entity @s $(slot) djzc191:frame/reload_06
$execute if score @s djzc191.frame matches 7 run item modify entity @s $(slot) djzc191:frame/reload_07
$execute if score @s djzc191.frame matches 8 run item modify entity @s $(slot) djzc191:frame/reload_08
$execute if score @s djzc191.frame matches 9 run item modify entity @s $(slot) djzc191:frame/reload_09
$execute if score @s djzc191.frame matches 10 run item modify entity @s $(slot) djzc191:frame/reload_10
$execute if score @s djzc191.frame matches 11 run item modify entity @s $(slot) djzc191:frame/reload_11
$execute if score @s djzc191.frame matches 12 run item modify entity @s $(slot) djzc191:frame/reload_12
$execute if score @s djzc191.frame matches 13 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_01
$execute if score @s djzc191.frame matches 14 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_02
$execute if score @s djzc191.frame matches 15 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_03
$execute if score @s djzc191.frame matches 16 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_04
$execute if score @s djzc191.frame matches 17 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_05
$execute if score @s djzc191.frame matches 18 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_06
$execute if score @s djzc191.frame matches 19 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_07
$execute if score @s djzc191.frame matches 20 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_08
$execute if score @s djzc191.frame matches 21 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_09
$execute if score @s djzc191.frame matches 22 run item modify entity @s $(slot) djzc191:frame/unchamber_bolt_09
$execute if score @s djzc191.frame matches 23 run item modify entity @s $(slot) djzc191:frame/reload_17
$execute if score @s djzc191.frame matches 24 run item modify entity @s $(slot) djzc191:frame/reload_18
$execute if score @s djzc191.frame matches 25 run item modify entity @s $(slot) djzc191:frame/reload_19
$execute if score @s djzc191.frame matches 26 run item modify entity @s $(slot) djzc191:frame/reload_20
$execute if score @s djzc191.frame matches 27 run item modify entity @s $(slot) djzc191:frame/reload_21
$execute if score @s djzc191.frame matches 28 run item modify entity @s $(slot) djzc191:frame/reload_22
$execute if score @s djzc191.frame matches 29 run item modify entity @s $(slot) djzc191:frame/reload_23
$execute if score @s djzc191.frame matches 30 run item modify entity @s $(slot) djzc191:frame/reload_24
$execute if score @s djzc191.frame matches 31 run item modify entity @s $(slot) djzc191:frame/reload_25
$execute if score @s djzc191.frame matches 32 run item modify entity @s $(slot) djzc191:frame/reload_26
$execute if score @s djzc191.frame matches 33 run item modify entity @s $(slot) djzc191:frame/unchamber_ret_01
$execute if score @s djzc191.frame matches 34 run item modify entity @s $(slot) djzc191:frame/unchamber_ret_02
$execute if score @s djzc191.frame matches 35 run item modify entity @s $(slot) djzc191:frame/unchamber_ret_03
$execute if score @s djzc191.frame matches 36 run item modify entity @s $(slot) djzc191:frame/unchamber_ret_04
$execute if score @s djzc191.frame matches 37 run item modify entity @s $(slot) djzc191:frame/unchamber_ret_05
$execute if score @s djzc191.frame matches 38 run item modify entity @s $(slot) djzc191:frame/unchamber_ret_06
execute if score @s djzc191.frame matches 6 at @s run playsound djzc191:weapon.qbz191.reload.mag_out player @s ~ ~ ~ 0.85 1.0
execute if score @s djzc191.frame matches 12 run function djzc191:game/lib_animation_unchamber_mag_out with storage djzc191:hand
execute if score @s djzc191.frame matches 22 at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.85 1.0
execute if score @s djzc191.frame matches 29 at @s run playsound djzc191:weapon.qbz191.reload.mag_in player @s ~ ~ ~ 0.85 1.0
execute if score @s djzc191.frame matches 29 run function djzc191:game/lib_animation_unchamber_mag_in
scoreboard players add @s djzc191.frame 1
execute if score @s djzc191.frame matches 39.. run function djzc191:game/lib_animation_finish_unchamber with storage djzc191:hand
