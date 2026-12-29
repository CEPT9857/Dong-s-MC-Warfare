# 校验并装配 QBZ-191（6 件 191 组件 + 5.8mm 弹匣）
function djzc191:game/lib_assembly_count_mats
scoreboard players set #asm_ok djzc191.tmp 0
execute if score #asm_191_bar djzc191.tmp matches 1.. if score #asm_191_hg djzc191.tmp matches 1.. if score #asm_191_up djzc191.tmp matches 1.. if score #asm_191_lo djzc191.tmp matches 1.. if score #asm_191_blt djzc191.tmp matches 1.. if score #asm_191_stk djzc191.tmp matches 1.. if score #asm_mag58 djzc191.tmp matches 1.. run scoreboard players set #asm_ok djzc191.tmp 1
execute if score #asm_ok djzc191.tmp matches 1 run function djzc191:game/lib_assembly_craft_191_grant
execute unless score #asm_ok djzc191.tmp matches 1 run function djzc191:game/lib_assembly_fail_missing
