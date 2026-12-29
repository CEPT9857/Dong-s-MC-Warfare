# QBZ-191 手动退膛（with storage djzc191:hand）：须解除保险且枪已上膛
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.7 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] run scoreboard players set @s djzc191.warn_cd 35
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] run title @s actionbar {"translate":"djzc191.hud.safety_locked","fallback":"保险已锁，请先解除保险","color":"gray","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] run return 0
execute if score @s djzc191.state matches 2 run return 0
execute if score @s djzc191.state matches 3 run return 0
execute if score @s djzc191.state matches 8 run return 0
execute if score @s djzc191.state matches 9..10 run return 0
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run return 0
# 枪匠台开关：点击即写未上膛，退膛动画结束只收尾
function djzc191:game/lib_magazine_chamber_off_macro with storage djzc191:hand
scoreboard players set @s djzc191.state 10
scoreboard players set @s djzc191.frame 1
scoreboard players set @s djzc191.aim_lock 0
scoreboard players set @s djzc191.burst_rem 0
scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.hud_cd 45
function djzc191:game/lib_animation_clear_ads_zoom
