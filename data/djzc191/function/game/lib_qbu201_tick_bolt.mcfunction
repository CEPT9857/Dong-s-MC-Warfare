# QBU-201 32 帧后坐+拉栓抛壳动画调度
$execute if score @s djzc191.q201_bolt matches 1 run item modify entity @s $(slot) djzc191:q201_frame/bolt_01
$execute if score @s djzc191.q201_bolt matches 2 run item modify entity @s $(slot) djzc191:q201_frame/bolt_02
$execute if score @s djzc191.q201_bolt matches 3 run item modify entity @s $(slot) djzc191:q201_frame/bolt_03
$execute if score @s djzc191.q201_bolt matches 4 run item modify entity @s $(slot) djzc191:q201_frame/bolt_04
$execute if score @s djzc191.q201_bolt matches 5 run item modify entity @s $(slot) djzc191:q201_frame/bolt_05
$execute if score @s djzc191.q201_bolt matches 6 run item modify entity @s $(slot) djzc191:q201_frame/bolt_06
$execute if score @s djzc191.q201_bolt matches 7 run item modify entity @s $(slot) djzc191:q201_frame/bolt_07
$execute if score @s djzc191.q201_bolt matches 8 run item modify entity @s $(slot) djzc191:q201_frame/bolt_08
$execute if score @s djzc191.q201_bolt matches 9 run item modify entity @s $(slot) djzc191:q201_frame/bolt_09
$execute if score @s djzc191.q201_bolt matches 10 run item modify entity @s $(slot) djzc191:q201_frame/bolt_10
$execute if score @s djzc191.q201_bolt matches 11 run item modify entity @s $(slot) djzc191:q201_frame/bolt_11
$execute if score @s djzc191.q201_bolt matches 12 run item modify entity @s $(slot) djzc191:q201_frame/bolt_12
$execute if score @s djzc191.q201_bolt matches 13 run item modify entity @s $(slot) djzc191:q201_frame/bolt_13
$execute if score @s djzc191.q201_bolt matches 14 run item modify entity @s $(slot) djzc191:q201_frame/bolt_14
$execute if score @s djzc191.q201_bolt matches 15 run item modify entity @s $(slot) djzc191:q201_frame/bolt_15
$execute if score @s djzc191.q201_bolt matches 16 run item modify entity @s $(slot) djzc191:q201_frame/bolt_16
$execute if score @s djzc191.q201_bolt matches 17 run item modify entity @s $(slot) djzc191:q201_frame/bolt_17
$execute if score @s djzc191.q201_bolt matches 18 run item modify entity @s $(slot) djzc191:q201_frame/bolt_18
$execute if score @s djzc191.q201_bolt matches 19 run item modify entity @s $(slot) djzc191:q201_frame/bolt_19
$execute if score @s djzc191.q201_bolt matches 20 run item modify entity @s $(slot) djzc191:q201_frame/bolt_20
$execute if score @s djzc191.q201_bolt matches 21 run item modify entity @s $(slot) djzc191:q201_frame/bolt_21
$execute if score @s djzc191.q201_bolt matches 22 run item modify entity @s $(slot) djzc191:q201_frame/bolt_22
$execute if score @s djzc191.q201_bolt matches 23 run item modify entity @s $(slot) djzc191:q201_frame/bolt_23
$execute if score @s djzc191.q201_bolt matches 24 run item modify entity @s $(slot) djzc191:q201_frame/bolt_24
$execute if score @s djzc191.q201_bolt matches 25 run item modify entity @s $(slot) djzc191:q201_frame/bolt_25
$execute if score @s djzc191.q201_bolt matches 26 run item modify entity @s $(slot) djzc191:q201_frame/bolt_26
$execute if score @s djzc191.q201_bolt matches 27 run item modify entity @s $(slot) djzc191:q201_frame/bolt_27
$execute if score @s djzc191.q201_bolt matches 28 run item modify entity @s $(slot) djzc191:q201_frame/bolt_28
$execute if score @s djzc191.q201_bolt matches 29 run item modify entity @s $(slot) djzc191:q201_frame/bolt_29
$execute if score @s djzc191.q201_bolt matches 30 run item modify entity @s $(slot) djzc191:q201_frame/bolt_30
$execute if score @s djzc191.q201_bolt matches 31 run item modify entity @s $(slot) djzc191:q201_frame/bolt_31
$execute if score @s djzc191.q201_bolt matches 32 run item modify entity @s $(slot) djzc191:q201_frame/bolt_32
execute if score @s djzc191.q201_bolt matches 8 at @s run playsound djzc191:weapon.qbu201.bolt_unlock player @s ~ ~ ~ 0.80 1.0
execute if score @s djzc191.q201_bolt matches 13 at @s run playsound djzc191:weapon.qbu201.bolt_pull player @s ~ ~ ~ 0.85 1.0
execute if score @s djzc191.q201_bolt matches 19 at @s run playsound djzc191:weapon.qbu201.bolt_push player @s ~ ~ ~ 0.85 1.0
execute if score @s djzc191.q201_bolt matches 26 at @s run playsound djzc191:weapon.qbu201.bolt_lock player @s ~ ~ ~ 0.88 1.0
execute if score @s djzc191.q201_bolt matches 3..6 unless score @s djzc191.q201_scoping matches 1.. unless score @s djzc191.q201_rail_ads matches 1.. run rotate @s ~ ~0.45
scoreboard players add @s djzc191.q201_bolt 1
execute if score @s djzc191.q201_bolt matches 33.. run scoreboard players set @s djzc191.q201_bolt 0
$execute if score @s djzc191.q201_bolt matches 0 run item modify entity @s $(slot) djzc191:q201_frame/idle
execute if score @s djzc191.q201_bolt matches 0 run function djzc191:game/lib_qbu201_finish_bolt with storage djzc191:q201_hand
