scoreboard players set #st_cur djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run scoreboard players set #st_cur djzc191.tmp 1
$execute if score #st_cur djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:q201_stock_fold
$execute if score #st_cur djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:q201_stock_open
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
execute if score #st_cur djzc191.tmp matches 0 at @s run playsound djzc191:ui.gunsmith.detach player @s ~ ~ ~ 0.85 0.9
execute if score #st_cur djzc191.tmp matches 1 at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.85 1.15
execute if score #st_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_txt set value "枪托已折叠：移速提升+12%，但挡住拉机柄且后坐增大"
execute if score #st_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.stock_fold"
execute if score #st_cur djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_col set value "#FBBF24"
execute if score #st_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_txt set value "枪托已展开：恢复抵肩稳定与正常拉栓"
execute if score #st_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.stock_open"
execute if score #st_cur djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_col set value "#34D399"
data modify storage djzc191:q201_ui keep_feedback set value 1b
# 展开枪托时若有待退壳哑弹，立即自动拉栓退壳上膛
execute if score #st_cur djzc191.tmp matches 1 if score @s djzc191.q201_unbolted matches 1 run scoreboard players set @s djzc191.q201_unbolted 0
execute if score #st_cur djzc191.tmp matches 1 if score @s djzc191.q201_bolt matches ..0 run scoreboard players set @s djzc191.q201_bolt 1
function djzc191:game/lib_qbu201_gunsmith_open
