scoreboard players set @s djzc191.cur_bayo 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run scoreboard players set @s djzc191.cur_bayo 1
execute if score @s djzc191.cur_bayo matches 0 run function djzc191:game/lib_attachment_bayonet_install with storage djzc191:hand
execute if score @s djzc191.cur_bayo matches 1 run function djzc191:game/lib_attachment_bayonet_uninstall with storage djzc191:hand
data modify storage djzc191:ui keep_feedback set value 1b
function djzc191:dialog/gunsmith_router
