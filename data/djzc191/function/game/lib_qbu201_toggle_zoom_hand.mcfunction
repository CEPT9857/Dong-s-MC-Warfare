# 切换智能加热瞄具真实光学倍率：高倍 10× (spyglass) <-> 低倍 2× (广角 stick + -0.99 缩放)
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run return 0
scoreboard players set #zm_cur djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{zoom_mode:1b}] run scoreboard players set #zm_cur djzc191.tmp 1
scoreboard players set @s djzc191.q201_scoping 0
attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_2x

$execute if score #zm_cur djzc191.tmp matches 0 run item modify entity @s $(slot) {function:"minecraft:set_custom_data",tag:"{zoom_mode:1b}"}
execute if score #zm_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_txt set value "已切换至2×战术低倍（广角真实缩放）"
execute if score #zm_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.zoom_2x"
execute if score #zm_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_col set value "#38BDF8"

$execute if score #zm_cur djzc191.tmp matches 1 run item modify entity @s $(slot) {function:"minecraft:set_custom_data",tag:"{zoom_mode:0b}"}
execute if score #zm_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_txt set value "已切换至10×狙击高倍（原版望远镜光学缩放）"
execute if score #zm_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.zoom_10x"
execute if score #zm_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_col set value "#A78BFA"

execute at @s run playsound djzc191:weapon.qbu201.zero_click player @s ~ ~ ~ 0.85 1.15
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
data modify storage djzc191:q201_ui keep_feedback set value 1b
function djzc191:dialog/qbu201_gunsmith_router
