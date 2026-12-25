$execute if score @s djzc191.frame matches 1 run item modify entity @s $(slot) djzc191:frame/stab_01
$execute if score @s djzc191.frame matches 2 run item modify entity @s $(slot) djzc191:frame/stab_02
$execute if score @s djzc191.frame matches 3 run item modify entity @s $(slot) djzc191:frame/stab_03
$execute if score @s djzc191.frame matches 4 run item modify entity @s $(slot) djzc191:frame/stab_04
$execute if score @s djzc191.frame matches 5 run item modify entity @s $(slot) djzc191:frame/stab_05
$execute if score @s djzc191.frame matches 6 run item modify entity @s $(slot) djzc191:frame/stab_06
$execute if score @s djzc191.frame matches 7 run item modify entity @s $(slot) djzc191:frame/stab_07
$execute if score @s djzc191.frame matches 8 run item modify entity @s $(slot) djzc191:frame/stab_08
$execute if score @s djzc191.frame matches 9 run item modify entity @s $(slot) djzc191:frame/stab_09
$execute if score @s djzc191.frame matches 10 run item modify entity @s $(slot) djzc191:frame/stab_10
$execute if score @s djzc191.frame matches 11 run item modify entity @s $(slot) djzc191:frame/stab_11
$execute if score @s djzc191.frame matches 12 run item modify entity @s $(slot) djzc191:frame/stab_12
scoreboard players add @s djzc191.frame 1
execute if score @s djzc191.frame matches 13.. run scoreboard players set @s djzc191.state 0
execute if score @s djzc191.frame matches 13.. run scoreboard players set @s djzc191.frame 0
$execute if score @s djzc191.state matches 0 run item modify entity @s $(slot) djzc191:frame/idle
