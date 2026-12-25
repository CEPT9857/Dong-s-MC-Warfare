# 开镜保持（191模拟器风格3D光学镜：物理锁定居中、全分辨率/全UI缩放零偏移 + -0.98 原版极限缩放）
$item modify entity @s $(slot) djzc191:frame/aim_hold
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 2 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_iron
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 2 run attribute @s minecraft:movement_speed modifier add djzc191:ads_scope -0.75 add_multiplied_total
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 2 run scoreboard players set @s djzc191.zoom_mode 2
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 1 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_scope
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 1 run attribute @s minecraft:movement_speed modifier add djzc191:ads_iron -0.25 add_multiplied_total
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless score @s djzc191.zoom_mode matches 1 run scoreboard players set @s djzc191.zoom_mode 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run advancement grant @s only djzc191:no_optics
