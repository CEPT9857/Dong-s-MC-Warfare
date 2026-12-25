# 抬枪开镜过渡(5帧)：平滑同步移速缩放，无缝切入191模拟器3D光学镜
$execute if score @s djzc191.frame matches 1 run item modify entity @s $(slot) djzc191:frame/aim_in_01
$execute if score @s djzc191.frame matches 2 run item modify entity @s $(slot) djzc191:frame/aim_in_02
$execute if score @s djzc191.frame matches 3 run item modify entity @s $(slot) djzc191:frame/aim_in_03
$execute if score @s djzc191.frame matches 4 run item modify entity @s $(slot) djzc191:frame/aim_in_04
$execute if score @s djzc191.frame matches 5 run item modify entity @s $(slot) djzc191:frame/aim_in_05
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 2 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_iron
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 2 run attribute @s minecraft:movement_speed modifier add djzc191:ads_scope -0.75 add_multiplied_total
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 2 run scoreboard players set @s djzc191.zoom_mode 2
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 1 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_scope
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 1 run attribute @s minecraft:movement_speed modifier add djzc191:ads_iron -0.25 add_multiplied_total
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 1 run scoreboard players set @s djzc191.zoom_mode 1
scoreboard players add @s djzc191.frame 1
execute if score @s djzc191.frame matches 6.. run scoreboard players set @s djzc191.state 5
execute if score @s djzc191.frame matches 6.. run scoreboard players set @s djzc191.frame 0
$execute if score @s djzc191.state matches 5 run item modify entity @s $(slot) djzc191:frame/aim_hold
