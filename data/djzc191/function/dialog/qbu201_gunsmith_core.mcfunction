# 打开QBU-201枪匠改装台（1:1 对齐 QBZ-191 标杆：蓝图去圆点 + 底部快慢机控件 + 完整创造工具栏）
execute unless data storage djzc191:q201_hand {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:q201_hand {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
data modify storage djzc191:q201_ui command_template set value "/trigger djzc191_q201_ui set 1$(sf201)$(z201)"

# 计算 24 态蓝图索引: scope(0/1/2)*8 + bipod(0/1)*4 + stock_fold(0/1)*2 + safety(0/1)
scoreboard players set #q201_state djzc191.tmp 8
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run scoreboard players set #q201_state djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run scoreboard players set #q201_state djzc191.tmp 16
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run scoreboard players add #q201_state djzc191.tmp 4
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run scoreboard players add #q201_state djzc191.tmp 2
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run scoreboard players add #q201_state djzc191.tmp 1

# 膛内状态开关显示（已上膛/未上膛，点击切换）
data modify storage djzc191:q201_ui ch_key set value "djzc191.ui.chambered"
data modify storage djzc191:q201_ui ch_fb set value "[ 膛内: 已上膛 ]"
data modify storage djzc191:q201_ui ch_col set value "green"
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run data modify storage djzc191:q201_ui ch_key set value "djzc191.ui.unchambered"
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run data modify storage djzc191:q201_ui ch_fb set value "[ 膛内: 未上膛 ]"
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run data modify storage djzc191:q201_ui ch_col set value "gold"

# 蓝图字形（24 态）与瞄具/倍率/枪托/脚架/保险/归零状态
function djzc191:game/lib_qbu201_gunsmith_glyph
function djzc191:game/lib_qbu201_gunsmith_scope_state with storage djzc191:q201_hand
function djzc191:game/lib_qbu201_gunsmith_toggles with storage djzc191:q201_hand
function djzc191:game/lib_qbu201_gunsmith_zero with storage djzc191:q201_hand

execute unless data storage djzc191:q201_ui keep_feedback run data modify storage djzc191:q201_ui feedback_text set value "点击两侧槽位切换配件、脚架与枪托 | 下方调节归零与快慢机"
execute unless data storage djzc191:q201_ui keep_feedback run data modify storage djzc191:q201_ui feedback_key set value "djzc191.ui.q201.fb.hint"
execute unless data storage djzc191:q201_ui keep_feedback run data modify storage djzc191:q201_ui feedback_color set value "#94A3B8"
data remove storage djzc191:q201_ui keep_feedback
function djzc191:game/lib_keybind_build_hud_strings
data modify storage djzc191:q201_ui rel_comp set from storage djzc191:hud rel_comp
data modify storage djzc191:q201_ui ext_comp set from storage djzc191:hud ext_comp
data modify storage djzc191:q201_ui ins_comp set from storage djzc191:hud ins_comp

function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:q201_ui api_body set from storage djzc191:api_dialog body
data modify storage djzc191:q201_ui api_label set from storage djzc191:api_dialog label
function djzc191:dialog/gunsmith_build_201
execute if score #is_smart_scope djzc191.tmp matches 1 if entity @s[gamemode=creative] run return run function djzc191:dialog/qbu201_gunsmith_creative_zm_dialog with storage djzc191:q201_ui
execute if score #is_smart_scope djzc191.tmp matches 1 run return run function djzc191:dialog/qbu201_gunsmith_zm_dialog with storage djzc191:q201_ui
execute if entity @s[gamemode=creative] run return run function djzc191:dialog/qbu201_gunsmith_creative_dialog with storage djzc191:q201_ui
function djzc191:dialog/qbu201_gunsmith_dialog with storage djzc191:q201_ui
