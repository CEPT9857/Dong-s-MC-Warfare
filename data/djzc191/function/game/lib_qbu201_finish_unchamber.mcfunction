# QBU-201 退膛落定（with storage djzc191:q201_hand）：上保险并同步、空击发一次并提示已退膛，清动作标记（枪匠台已在点击时刷新）
$item modify entity @s $(slot) djzc191:q201_safety_on
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
execute at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.85 0.9
scoreboard players set @s djzc191.warn_cd 45
scoreboard players set @s djzc191.hud_cd 55
title @s actionbar {"translate":"djzc191.hud.unchambered","fallback":"已退膛并上保险","color":"gold","bold":true}
scoreboard players set @s djzc191.ch_act 0
