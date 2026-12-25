scoreboard players set @s djzc191.hud_cd 45
scoreboard players set @s djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:1b}] run scoreboard players set @s djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:2b}] run scoreboard players set @s djzc191.tmp 2
scoreboard players add @s djzc191.tmp 1
execute if score @s djzc191.tmp matches 3.. run scoreboard players set @s djzc191.tmp 0
$execute if score @s djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:gas/normal
$execute if score @s djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:gas/closed
$execute if score @s djzc191.tmp matches 2 run item modify entity @s $(slot) djzc191:gas/high
scoreboard players operation @s djzc191.gas = @s djzc191.tmp
scoreboard players set @s djzc191.rpm_step 0
playsound djzc191:weapon.qbz191.gas_switch player @s ~ ~ ~ 0.8 1.0
function djzc191:game/lib_gunsmith_open
