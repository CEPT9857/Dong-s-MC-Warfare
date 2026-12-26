# 兵工装配台界面构建（含djzcAPI注入）
function djzc191:game/lib_assembly_count_mats

data modify storage djzc191:asm ui set value {b191_c:"#F87171",hg191_c:"#F87171",u191_c:"#F87171",l191_c:"#F87171",bl191_c:"#F87171",s191_c:"#F87171",m58_c:"#F87171",b201_c:"#F87171",bl201_c:"#F87171",r201_c:"#F87171",s201_c:"#F87171",m127_c:"#F87171",spy_c:"#F87171",ok191_c:"#94A3B8",ok201_c:"#94A3B8",b191_n:0,hg191_n:0,u191_n:0,l191_n:0,bl191_n:0,s191_n:0,m58_n:0,b201_n:0,bl201_n:0,r201_n:0,s201_n:0,m127_n:0,spy_n:0}

execute store result storage djzc191:asm ui.b191_n int 1 run scoreboard players get #asm_191_bar djzc191.tmp
execute store result storage djzc191:asm ui.hg191_n int 1 run scoreboard players get #asm_191_hg djzc191.tmp
execute store result storage djzc191:asm ui.u191_n int 1 run scoreboard players get #asm_191_up djzc191.tmp
execute store result storage djzc191:asm ui.l191_n int 1 run scoreboard players get #asm_191_lo djzc191.tmp
execute store result storage djzc191:asm ui.bl191_n int 1 run scoreboard players get #asm_191_blt djzc191.tmp
execute store result storage djzc191:asm ui.s191_n int 1 run scoreboard players get #asm_191_stk djzc191.tmp
execute store result storage djzc191:asm ui.m58_n int 1 run scoreboard players get #asm_mag58 djzc191.tmp

execute store result storage djzc191:asm ui.b201_n int 1 run scoreboard players get #asm_201_bar djzc191.tmp
execute store result storage djzc191:asm ui.bl201_n int 1 run scoreboard players get #asm_201_blt djzc191.tmp
execute store result storage djzc191:asm ui.r201_n int 1 run scoreboard players get #asm_201_rcv djzc191.tmp
execute store result storage djzc191:asm ui.s201_n int 1 run scoreboard players get #asm_201_stk djzc191.tmp
execute store result storage djzc191:asm ui.m127_n int 1 run scoreboard players get #asm_mag127 djzc191.tmp
execute store result storage djzc191:asm ui.spy_n int 1 run scoreboard players get #asm_spy djzc191.tmp

execute if score #asm_191_bar djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.b191_c set value "green"
execute if score #asm_191_hg djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.hg191_c set value "green"
execute if score #asm_191_up djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.u191_c set value "green"
execute if score #asm_191_lo djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.l191_c set value "green"
execute if score #asm_191_blt djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.bl191_c set value "green"
execute if score #asm_191_stk djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.s191_c set value "green"
execute if score #asm_mag58 djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.m58_c set value "green"
execute if score #asm_191_bar djzc191.tmp matches 1.. if score #asm_191_hg djzc191.tmp matches 1.. if score #asm_191_up djzc191.tmp matches 1.. if score #asm_191_lo djzc191.tmp matches 1.. if score #asm_191_blt djzc191.tmp matches 1.. if score #asm_191_stk djzc191.tmp matches 1.. if score #asm_mag58 djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.ok191_c set value "green"

execute if score #asm_201_bar djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.b201_c set value "green"
execute if score #asm_201_blt djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.bl201_c set value "green"
execute if score #asm_201_rcv djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.r201_c set value "green"
execute if score #asm_201_stk djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.s201_c set value "green"
execute if score #asm_mag127 djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.m127_c set value "green"
execute if score #asm_spy djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.spy_c set value "green"
execute if score #asm_201_bar djzc191.tmp matches 1.. if score #asm_201_blt djzc191.tmp matches 1.. if score #asm_201_rcv djzc191.tmp matches 1.. if score #asm_201_stk djzc191.tmp matches 1.. if score #asm_mag127 djzc191.tmp matches 1.. if score #asm_spy djzc191.tmp matches 1.. run data modify storage djzc191:asm ui.ok201_c set value "green"

# 打开兵工装配台前刷新并复制djzcAPI注入片段
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:asm ui.api_body set from storage djzc191:api_dialog body
# 标签（示例按钮）片段
data modify storage djzc191:asm ui.api_label set from storage djzc191:api_dialog label
function djzc191:dialog/assembly_dialog with storage djzc191:asm ui
