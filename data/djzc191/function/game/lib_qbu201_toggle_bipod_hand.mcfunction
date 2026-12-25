scoreboard players set #bp_cur djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run scoreboard players set #bp_cur djzc191.tmp 1
$execute if score #bp_cur djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:q201_bipod_open
$execute if score #bp_cur djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:q201_bipod_fold
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
execute if score #bp_cur djzc191.tmp matches 0 at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.85 1.1
execute if score #bp_cur djzc191.tmp matches 1 at @s run playsound djzc191:ui.gunsmith.detach player @s ~ ~ ~ 0.85 0.95
execute if score #bp_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_txt set value "两脚架已展开：架枪瞄准/潜行时进一步降低后坐"
execute if score #bp_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.bipod_open"
execute if score #bp_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_col set value "#34D399"
execute if score #bp_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_txt set value "两脚架已折叠收拢"
execute if score #bp_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.bipod_fold"
execute if score #bp_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_col set value "#94A3B8"
data modify storage djzc191:q201_ui keep_feedback set value 1b
function djzc191:game/lib_qbu201_gunsmith_open
