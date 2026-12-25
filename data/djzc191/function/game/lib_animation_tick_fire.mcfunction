$execute if score @s djzc191.frame matches 2 run item modify entity @s $(slot) djzc191:frame/fire_02
$execute if score @s djzc191.frame matches 3 run item modify entity @s $(slot) djzc191:frame/fire_03
$execute if score @s djzc191.frame matches 4 run item modify entity @s $(slot) djzc191:frame/fire_04
scoreboard players add @s djzc191.frame 1
execute if score @s djzc191.frame matches 5.. run scoreboard players set @s djzc191.state 0
execute if score @s djzc191.frame matches 5.. run scoreboard players set @s djzc191.frame 0
$execute if score @s djzc191.state matches 0 run item modify entity @s $(slot) djzc191:frame/idle
