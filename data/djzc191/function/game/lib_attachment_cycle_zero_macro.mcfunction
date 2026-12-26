scoreboard players set @s djzc191.hud_cd 45
# 循环切换表尺归零距离：100m -> 200m -> 300m -> 400m -> 100m
scoreboard players set @s djzc191.zero 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:1b}] run scoreboard players set @s djzc191.zero 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run scoreboard players set @s djzc191.zero 2
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run scoreboard players set @s djzc191.zero 3
scoreboard players add @s djzc191.zero 1
execute if score @s djzc191.zero matches 4.. run scoreboard players set @s djzc191.zero 0
$execute if score @s djzc191.zero matches 0 run item modify entity @s $(slot) djzc191:zero/z100
$execute if score @s djzc191.zero matches 1 run item modify entity @s $(slot) djzc191:zero/z200
$execute if score @s djzc191.zero matches 2 run item modify entity @s $(slot) djzc191:zero/z300
$execute if score @s djzc191.zero matches 3 run item modify entity @s $(slot) djzc191:zero/z400
execute at @s run playsound djzc191:ui.gunsmith.click player @s ~ ~ ~ 0.75 1.35
data modify storage djzc191:ui keep_feedback set value 1b
function djzc191:dialog/gunsmith_router
