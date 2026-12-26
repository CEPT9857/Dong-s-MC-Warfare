# 锻造台原生交互统计响应：若主手或副手持有任意 20 式枪族组件或弹匣，立即呼出兵工装配台
scoreboard players set @s djzc191.use_smith 0
scoreboard players set #asm_hold djzc191.tmp 0
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_191_barrel"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_191_handguard"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_191_upper"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_191_lower"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_191_bolt"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_191_stock"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_201_barrel"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_201_bolt"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_201_receiver"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:part_201_stock"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:qbz191_mag"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if items entity @s weapon.* *[minecraft:item_model="djzc191:qbu201_mag"] run scoreboard players set #asm_hold djzc191.tmp 1
execute if score #asm_hold djzc191.tmp matches 1 if score #djzc_in_game djzc191.tmp matches 1 run return run function djzc191:game/lib_combat_wartime_deny
execute if score #asm_hold djzc191.tmp matches 1 run advancement grant @s only djzc191:ordnance_guide
execute if score #asm_hold djzc191.tmp matches 1 run function djzc191:dialog/assembly_core
