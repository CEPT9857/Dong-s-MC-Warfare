# 校验并装配 QBU-201
function djzc191:game/lib_assembly_count_mats
scoreboard players set #asm_ok djzc191.tmp 0
execute if score #asm_201_bar djzc191.tmp matches 1.. if score #asm_201_blt djzc191.tmp matches 1.. if score #asm_201_rcv djzc191.tmp matches 1.. if score #asm_201_stk djzc191.tmp matches 1.. if score #asm_mag127 djzc191.tmp matches 1.. if score #asm_spy djzc191.tmp matches 1.. run scoreboard players set #asm_ok djzc191.tmp 1
execute if score #asm_ok djzc191.tmp matches 1 run function djzc191:game/lib_assembly_craft_201_grant
execute unless score #asm_ok djzc191.tmp matches 1 run function djzc191:game/lib_assembly_fail_missing
