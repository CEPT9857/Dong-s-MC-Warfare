scoreboard players set @s djzc191.hud_cd 45
scoreboard players set @s djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:1b}] run scoreboard players set @s djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:2b}] run scoreboard players set @s djzc191.tmp 2
scoreboard players set #next_fm djzc191.tmp 2
execute if score @s djzc191.tmp matches 2 run scoreboard players set #next_fm djzc191.tmp 1
execute if score @s djzc191.tmp matches 1 run scoreboard players set #next_fm djzc191.tmp 0
$execute if score #next_fm djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:firemode/safe
$execute if score #next_fm djzc191.tmp matches 2 run item modify entity @s $(slot) djzc191:firemode/auto
$execute if score #next_fm djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:firemode/semi
scoreboard players operation @s djzc191.firemode = #next_fm djzc191.tmp
scoreboard players set @s djzc191.burst_rem 0
scoreboard players set @s djzc191.ie_auto 0
playsound djzc191:weapon.qbz191.firemode_switch player @s ~ ~ ~ 0.85 1.0
