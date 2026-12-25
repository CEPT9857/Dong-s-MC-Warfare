scoreboard players set @s djzc191.hud_cd 50
scoreboard players set #nz djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:0b}] run scoreboard players set #nz djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:1b}] run scoreboard players set #nz djzc191.tmp 2
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run scoreboard players set #nz djzc191.tmp 3
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run scoreboard players set #nz djzc191.tmp 4
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:4b}] run scoreboard players set #nz djzc191.tmp 0
$execute if score #nz djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:q201_zero/0
$execute if score #nz djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:q201_zero/1
$execute if score #nz djzc191.tmp matches 2 run item modify entity @s $(slot) djzc191:q201_zero/2
$execute if score #nz djzc191.tmp matches 3 run item modify entity @s $(slot) djzc191:q201_zero/3
$execute if score #nz djzc191.tmp matches 4 run item modify entity @s $(slot) djzc191:q201_zero/4
execute at @s run playsound djzc191:weapon.qbu201.zero_click player @s ~ ~ ~ 0.80 1.0
