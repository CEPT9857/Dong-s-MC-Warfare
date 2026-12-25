scoreboard players set @s djzc191.hud_cd 45
scoreboard players set @s djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] run scoreboard players set @s djzc191.tmp 1
$execute if score @s djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:attach/grip_on
$execute if score @s djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:attach/grip_off
execute if score @s djzc191.tmp matches 0 run data modify storage djzc191:ui fb_key set value "djzc191.ui.fb.grip_on"
execute if score @s djzc191.tmp matches 0 run data modify storage djzc191:ui fb_fb set value "已装配握把脚架"
execute if score @s djzc191.tmp matches 1 run data modify storage djzc191:ui fb_key set value "djzc191.ui.fb.grip_off"
execute if score @s djzc191.tmp matches 1 run data modify storage djzc191:ui fb_fb set value "已拆卸握把脚架"
data modify storage djzc191:ui fb_col set value "#34D399"
execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.75 1.0
data modify storage djzc191:ui keep_feedback set value 1b
function djzc191:game/lib_gunsmith_open
