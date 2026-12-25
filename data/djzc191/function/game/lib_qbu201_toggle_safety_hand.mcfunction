scoreboard players set #sf_cur djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run scoreboard players set #sf_cur djzc191.tmp 1
$execute if score #sf_cur djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:q201_safety_off
$execute if score #sf_cur djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:q201_safety_on
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
execute if score #sf_cur djzc191.tmp matches 1 at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.85 1.35
execute if score #sf_cur djzc191.tmp matches 0 at @s run playsound djzc191:ui.gunsmith.detach player @s ~ ~ ~ 0.85 0.95
execute if score #sf_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_txt set value "已解除保险：拨杆切换至击发位"
execute if score #sf_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.safety_off"
execute if score #sf_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_col set value "#34D399"
execute if score #sf_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_txt set value "已开启保险：拨杆锁定在保险位"
execute if score #sf_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.safety_on"
execute if score #sf_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_col set value "#F87171"
data modify storage djzc191:q201_ui keep_feedback set value 1b
function djzc191:game/lib_qbu201_gunsmith_open
