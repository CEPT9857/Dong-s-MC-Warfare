# QBZ-191 上膛落定（with storage djzc191:hand）：开火键触发（ch_auto=1）写已上膛、吸取1发并提示，清三连发/扫射标记（点按不自动续射，按住开火键时由原开火链接续开火）；枪匠台开关（ch_auto=0）点击时已生效只收尾
execute if score @s djzc191.ch_auto matches 1 run function djzc191:game/lib_magazine_chamber_on_macro with storage djzc191:hand
execute if score @s djzc191.ch_auto matches 1 unless entity @s[gamemode=creative] if score @s djzc191.ammo matches 1.. run scoreboard players remove @s djzc191.ammo 1
execute if score @s djzc191.ch_auto matches 1 run scoreboard players set @s djzc191.warn_cd 30
execute if score @s djzc191.ch_auto matches 1 run title @s actionbar {"translate":"djzc191.hud.chambered","fallback":"已上膛","color":"green","bold":true}
execute if score @s djzc191.ch_auto matches 1 run scoreboard players set @s djzc191.burst_rem 0
execute if score @s djzc191.ch_auto matches 1 run scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.state 0
scoreboard players set @s djzc191.frame 0
$item modify entity @s $(slot) djzc191:frame/idle
scoreboard players set @s djzc191.hud_cd 45
scoreboard players set @s djzc191.ch_auto 0
