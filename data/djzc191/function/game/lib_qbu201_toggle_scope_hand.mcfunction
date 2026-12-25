scoreboard players set #q201_cur_sc djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run scoreboard players set #q201_cur_sc djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run scoreboard players set #q201_cur_sc djzc191.tmp 2

scoreboard players set @s djzc191.q201_scoping 0
scoreboard players set @s djzc191.q201_rail_ads 0
attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_3x
attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_rail

# 1 -> 2 (装 QMK-171A 3× 光镜，触发「算了凑合一下」)
$execute if score #q201_cur_sc djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:q201_scope_3x
execute if score #q201_cur_sc djzc191.tmp matches 1 at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.85 1.0
execute if score #q201_cur_sc djzc191.tmp matches 1 run advancement grant @s only djzc191:make_do_optic
execute if score #q201_cur_sc djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_txt set value "已换装QMK-171A 3×光学瞄准镜（凑合也能打）"
execute if score #q201_cur_sc djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.scope_qmk"
execute if score #q201_cur_sc djzc191.tmp matches 1 run data modify storage djzc191:q201_ui fb_col set value "#FBBF24"

# 2 -> 0 (拆镜，裸皮卡汀尼导轨)
$execute if score #q201_cur_sc djzc191.tmp matches 2 run item modify entity @s $(slot) djzc191:q201_scope_0
execute if score #q201_cur_sc djzc191.tmp matches 2 at @s run playsound djzc191:ui.gunsmith.detach player @s ~ ~ ~ 0.85 1.0
execute if score #q201_cur_sc djzc191.tmp matches 2 run advancement grant @s only djzc191:qbu201_no_iron
execute if score #q201_cur_sc djzc191.tmp matches 2 run data modify storage djzc191:q201_ui fb_txt set value "已拆下瞄准镜，可按右键沿裸导轨瞄准"
execute if score #q201_cur_sc djzc191.tmp matches 2 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.scope_rail"
execute if score #q201_cur_sc djzc191.tmp matches 2 run data modify storage djzc191:q201_ui fb_col set value "#F59E0B"

# 0 -> 1 (装回 10× 智能加热瞄准镜)
$execute if score #q201_cur_sc djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:q201_scope_10x
execute if score #q201_cur_sc djzc191.tmp matches 0 at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.85 1.0
execute if score #q201_cur_sc djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_txt set value "已装回智能加热狙击瞄具"
execute if score #q201_cur_sc djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_key set value "djzc191.ui.q201.fb.scope_smart"
execute if score #q201_cur_sc djzc191.tmp matches 0 run data modify storage djzc191:q201_ui fb_col set value "#34D399"

function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
function djzc191:game/lib_keybind_update_lore
data modify storage djzc191:q201_ui keep_feedback set value 1b
function djzc191:game/lib_qbu201_gunsmith_open
