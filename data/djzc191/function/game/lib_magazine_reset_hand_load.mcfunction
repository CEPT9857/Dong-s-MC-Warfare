# 复位弹匣与弹药动画帧为 idle，并清除压弹/退弹模式锁
scoreboard players set @s djzc191.ml_mode 0
execute unless score @s djzc191.ml_frame matches 1.. run return 0
scoreboard players set @s djzc191.ml_frame 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_mag:1b}] run item modify entity @s weapon.mainhand djzc191:mag_frame/idle
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_mag:1b}] run item modify entity @s weapon.offhand djzc191:mag_frame/idle
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201_mag:1b}] run item modify entity @s weapon.mainhand djzc191:mag_frame/idle
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201_mag:1b}] run item modify entity @s weapon.offhand djzc191:mag_frame/idle
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_ammo58:1b}] run item modify entity @s weapon.mainhand djzc191:ammo_frame/idle
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_ammo58:1b}] run item modify entity @s weapon.offhand djzc191:ammo_frame/idle
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_ammo127:1b}] run item modify entity @s weapon.mainhand djzc191:ammo_frame/idle
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_ammo127:1b}] run item modify entity @s weapon.offhand djzc191:ammo_frame/idle
