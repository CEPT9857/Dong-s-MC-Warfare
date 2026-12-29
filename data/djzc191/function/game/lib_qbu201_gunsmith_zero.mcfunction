# QBU-201 枪匠台连续归零距离读取（with storage djzc191:q201_hand）
execute unless data storage djzc191:q201_hand {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:q201_hand {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
# 读取连续归零距离 (100..1500m)
scoreboard players set #z_m djzc191.tmp 300
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:0b}] run scoreboard players set #z_m djzc191.tmp 100
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run scoreboard players set #z_m djzc191.tmp 600
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run scoreboard players set #z_m djzc191.tmp 1000
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:4b}] run scoreboard players set #z_m djzc191.tmp 1500
scoreboard players set #z_m_raw djzc191.tmp 0
$execute store result score #z_m_raw djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".zero_m 1
execute if score #z_m_raw djzc191.tmp matches 100..1500 run scoreboard players operation #z_m djzc191.tmp = #z_m_raw djzc191.tmp
execute store result storage djzc191:q201_ui initial_zero_range int 1 run scoreboard players get #z_m djzc191.tmp
