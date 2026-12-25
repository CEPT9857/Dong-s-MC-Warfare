# 从当前持枪槽位读取 5 组自定义键位掩码与鼠标布局，写入 storage djzc191:hud
execute unless data storage djzc191:kb_ui {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:kb_ui {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
function djzc191:game/lib_keybind_load_masks with storage djzc191:kb_ui

scoreboard players operation #rm_mask djzc191.tmp = #m_rel djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud rel_comp set from storage djzc191:hud cur

scoreboard players operation #rm_mask djzc191.tmp = #m_ins djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud ins_comp set from storage djzc191:hud cur

scoreboard players operation #rm_mask djzc191.tmp = #m_gs djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud gs_comp set from storage djzc191:hud cur

scoreboard players operation #rm_mask djzc191.tmp = #m_ext djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud ext_comp set from storage djzc191:hud cur
data modify storage djzc191:hud ext201_comp set from storage djzc191:hud cur

scoreboard players operation #rm_mask djzc191.tmp = #m_fm djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud fm_comp set from storage djzc191:hud cur
data modify storage djzc191:hud fire_comp set value {keybind:"key.use",color:"#38BDF8",bold:1b}
data modify storage djzc191:hud ads_comp set value {keybind:"key.attack",color:"#38BDF8",bold:1b}
$execute if score #kb_gtype djzc191.tmp matches 191 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:hud fire_comp set value {keybind:"key.attack",color:"#38BDF8",bold:1b}
$execute if score #kb_gtype djzc191.tmp matches 191 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:hud ads_comp set value {keybind:"key.use",color:"#38BDF8",bold:1b}
$execute if score #kb_gtype djzc191.tmp matches 191 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:hud fire_comp set value {keybind:"key.attack",color:"#38BDF8",bold:1b}
$execute if score #kb_gtype djzc191.tmp matches 191 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:hud ads_comp set value {keybind:"key.use",color:"#38BDF8",bold:1b}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:hud fire_comp set value {keybind:"key.attack",color:"#38BDF8",bold:1b}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:hud ads_comp set value {keybind:"key.use",color:"#38BDF8",bold:1b}
