# QBU-201 快慢机快捷键（kbm_fm）：拨动 3D 保险拨杆并同步 7 位模型旗标，不打开枪匠台
scoreboard players set #sf_cur djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run scoreboard players set #sf_cur djzc191.tmp 1
$execute if score #sf_cur djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:q201_safety_off
$execute if score #sf_cur djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:q201_safety_on
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
execute if score #sf_cur djzc191.tmp matches 1 at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.85 1.35
execute if score #sf_cur djzc191.tmp matches 0 at @s run playsound djzc191:ui.gunsmith.detach player @s ~ ~ ~ 0.85 0.95
execute if score #sf_cur djzc191.tmp matches 1 run title @s actionbar {"translate":"djzc191.ui.q201.fb.safety_off","fallback":"已解除保险：拨杆切换至击发位","color":"#34D399","bold":true}
execute if score #sf_cur djzc191.tmp matches 0 run title @s actionbar {"translate":"djzc191.ui.q201.fb.safety_on","fallback":"已开启保险：拨杆锁定在保险位","color":"#F87171","bold":true}
scoreboard players set @s djzc191.hud_cd 45
