# QBZ-191 退膛落定（with storage djzc191:hand）：收枪过渡已衔接 idle（第38帧 unchamber_ret_06 与 idle 一致），回到保险位并提示已退膛（空放音效已由 tick 帧22 播放）
scoreboard players set @s djzc191.state 0
scoreboard players set @s djzc191.frame 0
$item modify entity @s $(slot) djzc191:frame/idle
$item modify entity @s $(slot) djzc191:firemode/safe
scoreboard players set @s djzc191.firemode 0
scoreboard players set @s djzc191.warn_cd 45
scoreboard players set @s djzc191.hud_cd 45
title @s actionbar {"translate":"djzc191.hud.unchambered","fallback":"已退膛并上保险","color":"gold","bold":true}
