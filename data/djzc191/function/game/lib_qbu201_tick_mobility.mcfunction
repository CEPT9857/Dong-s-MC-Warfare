# QBU-201 枪托展开/折叠真实移速机制（12.7mm 展开持枪 -10% 移速，折叠后便携 +2%，净提速 +12%）
scoreboard players set #q201_mob djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run scoreboard players set #q201_mob djzc191.tmp 1
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run scoreboard players set #q201_mob djzc191.tmp 1
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b,stock_fold:1b}] run scoreboard players set #q201_mob djzc191.tmp 2
execute if score #q201_mob djzc191.tmp matches 1 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201:1b,stock_fold:1b}] unless items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run scoreboard players set #q201_mob djzc191.tmp 2

execute if score #q201_mob djzc191.tmp = @s djzc191.q201_mob run return 0
scoreboard players operation @s djzc191.q201_mob = #q201_mob djzc191.tmp
attribute @s minecraft:movement_speed modifier remove djzc191:q201_mobility
execute if score #q201_mob djzc191.tmp matches 1 run attribute @s minecraft:movement_speed modifier add djzc191:q201_mobility -0.10 add_multiplied_total
execute if score #q201_mob djzc191.tmp matches 2 run attribute @s minecraft:movement_speed modifier add djzc191:q201_mobility 0.02 add_multiplied_total
