# 枪匠台刺刀拆卸：创造模式直接卸下；生存模式检测空槽并返还 QKC-191
execute unless entity @s[gamemode=creative] run function djzc191:game/lib_bayonet_check_empty_slot
execute unless entity @s[gamemode=creative] if score @s djzc191.has_space matches ..0 at @s run playsound djzc191:ui.gunsmith.deny player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score @s djzc191.has_space matches ..0 run data modify storage djzc191:ui feedback_key set value "djzc191.ui.fb.bayo_full"
execute unless entity @s[gamemode=creative] if score @s djzc191.has_space matches ..0 run data modify storage djzc191:ui feedback_text set value "背包已满，无法拆卸刺刀"
execute unless entity @s[gamemode=creative] if score @s djzc191.has_space matches ..0 run data modify storage djzc191:ui feedback_color set value "#F87171"
execute unless entity @s[gamemode=creative] if score @s djzc191.has_space matches ..0 run return 0
$item modify entity @s $(slot) djzc191:attach/bayonet_off
scoreboard players set @s djzc191.hud_cd 45
execute if score @s djzc191.state matches 8 run scoreboard players set @s djzc191.frame 0
execute if score @s djzc191.state matches 8 run scoreboard players set @s djzc191.state 0
$execute if score @s djzc191.state matches 0 run item modify entity @s $(slot) djzc191:frame/idle
function djzc191:weapon/qkc191
execute at @s run playsound djzc191:ui.gunsmith.bayonet_detach player @s ~ ~ ~ 0.85 1.0
data modify storage djzc191:ui feedback_key set value "djzc191.ui.fb.bayo_off"
data modify storage djzc191:ui feedback_text set value "已拆卸QKC-191刺刀"
data modify storage djzc191:ui feedback_color set value "green"
