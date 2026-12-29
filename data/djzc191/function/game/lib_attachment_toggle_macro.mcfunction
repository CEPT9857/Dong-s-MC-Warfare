scoreboard players set @s djzc191.hud_cd 45
scoreboard players set @s djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{$(flag):1b}] run scoreboard players set @s djzc191.tmp 1
$execute if score @s djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:attach/$(mod)_on
$execute if score @s djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:attach/$(mod)_off
$execute if score @s djzc191.tmp matches 0 run data modify storage djzc191:ui feedback_key set value "djzc191.ui.fb.$(short)_on"
$execute if score @s djzc191.tmp matches 0 run data modify storage djzc191:ui feedback_text set value "$(txt_on)"
$execute if score @s djzc191.tmp matches 1 run data modify storage djzc191:ui feedback_key set value "djzc191.ui.fb.$(short)_off"
$execute if score @s djzc191.tmp matches 1 run data modify storage djzc191:ui feedback_text set value "$(txt_off)"
data modify storage djzc191:ui feedback_color set value "green"
execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.75 1.0
data modify storage djzc191:ui keep_feedback set value 1b
function djzc191:dialog/gunsmith_router
