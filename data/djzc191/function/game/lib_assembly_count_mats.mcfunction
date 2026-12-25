# 严格按 minecraft:item_model 统计玩家背包内 20 式枪族组件与弹匣数量
execute store result score #asm_191_bar djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_191_barrel"] 0
execute store result score #asm_191_hg djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_191_handguard"] 0
execute store result score #asm_191_up djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_191_upper"] 0
execute store result score #asm_191_lo djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_191_lower"] 0
execute store result score #asm_191_blt djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_191_bolt"] 0
execute store result score #asm_191_stk djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_191_stock"] 0
execute store result score #asm_mag58 djzc191.tmp run clear @s *[minecraft:item_model="djzc191:qbz191_mag"] 0

execute store result score #asm_201_bar djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_201_barrel"] 0
execute store result score #asm_201_blt djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_201_bolt"] 0
execute store result score #asm_201_rcv djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_201_receiver"] 0
execute store result score #asm_201_stk djzc191.tmp run clear @s *[minecraft:item_model="djzc191:part_201_stock"] 0
execute store result score #asm_mag127 djzc191.tmp run clear @s *[minecraft:item_model="djzc191:qbu201_mag"] 0
execute store result score #asm_spy djzc191.tmp run clear @s minecraft:spyglass[!minecraft:custom_data] 0
