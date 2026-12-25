# 兵工装配台触发器：1=打开界面，2=装配 QBZ-191，3=装配 QBU-201
scoreboard players operation #asm_cmd djzc191.tmp = @s djzc191_asm
scoreboard players set @s djzc191_asm 0
execute if score #asm_cmd djzc191.tmp matches 1 run function djzc191:game/lib_assembly_open
execute if score #asm_cmd djzc191.tmp matches 2 run function djzc191:game/lib_assembly_craft_191
execute if score #asm_cmd djzc191.tmp matches 3 run function djzc191:game/lib_assembly_craft_201
