execute unless data storage djzc191:kb_ui {slot:"weapon.mainhand"} unless data storage djzc191:kb_ui {slot:"weapon.offhand"} run return 0
scoreboard players set #cm_done djzc191.tmp 0
$execute if score #cm_done djzc191.tmp matches 0 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run item modify entity @s $(slot) djzc191:kb/ctrl_mode_classic
$execute if score #cm_done djzc191.tmp matches 0 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run scoreboard players set #cm_done djzc191.tmp 1
$execute if score #cm_done djzc191.tmp matches 0 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run item modify entity @s $(slot) djzc191:kb/ctrl_mode_ie
$execute if score #cm_done djzc191.tmp matches 0 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run scoreboard players set #cm_done djzc191.tmp 1
$execute if score #cm_done djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:kb/ctrl_mode_left
