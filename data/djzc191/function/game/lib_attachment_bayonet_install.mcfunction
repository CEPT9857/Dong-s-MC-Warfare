# 枪匠台刺刀安装：创造模式可直接装配；生存模式校验并消耗背包 QKC-191
execute unless entity @s[gamemode=creative] store result score @s djzc191.bayo_cnt run clear @s *[minecraft:custom_data~{djzc191_bayonet:1b}] 0
execute unless entity @s[gamemode=creative] if score @s djzc191.bayo_cnt matches ..0 at @s run playsound djzc191:ui.gunsmith.deny player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score @s djzc191.bayo_cnt matches ..0 run data modify storage djzc191:ui feedback_key set value "djzc191.ui.fb.bayo_no_item"
execute unless entity @s[gamemode=creative] if score @s djzc191.bayo_cnt matches ..0 run data modify storage djzc191:ui feedback_text set value "背包无QKC-191刺刀"
execute unless entity @s[gamemode=creative] if score @s djzc191.bayo_cnt matches ..0 run data modify storage djzc191:ui feedback_color set value "#F87171"
execute unless entity @s[gamemode=creative] if score @s djzc191.bayo_cnt matches ..0 run return 0
execute unless entity @s[gamemode=creative] store result score @s djzc191.tmp run clear @s *[minecraft:custom_data~{djzc191_bayonet:1b}] 1
execute unless entity @s[gamemode=creative] if score @s djzc191.tmp matches ..0 at @s run playsound djzc191:ui.gunsmith.deny player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score @s djzc191.tmp matches ..0 run data modify storage djzc191:ui feedback_key set value "djzc191.ui.fb.bayo_no_item"
execute unless entity @s[gamemode=creative] if score @s djzc191.tmp matches ..0 run data modify storage djzc191:ui feedback_text set value "背包无QKC-191刺刀"
execute unless entity @s[gamemode=creative] if score @s djzc191.tmp matches ..0 run data modify storage djzc191:ui feedback_color set value "#F87171"
execute unless entity @s[gamemode=creative] if score @s djzc191.tmp matches ..0 run return 0
$item modify entity @s $(slot) djzc191:attach/bayonet_on
scoreboard players set @s djzc191.aim_lock 0
scoreboard players set @s djzc191.burst_rem 0
scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.hud_cd 45
execute if score @s djzc191.state matches 4..7 run scoreboard players set @s djzc191.frame 0
execute if score @s djzc191.state matches 4..7 run scoreboard players set @s djzc191.state 0
$execute if score @s djzc191.state matches 0 run item modify entity @s $(slot) djzc191:frame/idle
function djzc191:game/lib_animation_clear_ads_zoom
execute at @s run playsound djzc191:ui.gunsmith.bayonet_attach player @s ~ ~ ~ 0.85 1.0
data modify storage djzc191:ui feedback_key set value "djzc191.ui.fb.bayo_on"
data modify storage djzc191:ui feedback_text set value "已装配QKC-191刺刀"
data modify storage djzc191:ui feedback_color set value "green"
advancement grant @s only djzc191:bayonet_charge
