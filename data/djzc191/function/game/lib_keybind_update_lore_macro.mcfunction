# 读取当前槽位枪械的自定义键位掩码并动态刷新物品 Lore
execute unless data storage djzc191:kb_ui {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:kb_ui {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
function djzc191:game/lib_keybind_load_masks with storage djzc191:kb_ui

scoreboard players operation #rm_mask djzc191.tmp = #m_rel djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:lore_tmp rel set from storage djzc191:lore_tmp cur
scoreboard players operation #rm_mask djzc191.tmp = #m_ins djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:lore_tmp ins set from storage djzc191:lore_tmp cur
scoreboard players operation #rm_mask djzc191.tmp = #m_gs djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:lore_tmp gs set from storage djzc191:lore_tmp cur
scoreboard players operation #rm_mask djzc191.tmp = #m_ext djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:lore_tmp ext set from storage djzc191:lore_tmp cur
scoreboard players operation #rm_mask djzc191.tmp = #m_fm djzc191.tmp
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:lore_tmp fm set from storage djzc191:lore_tmp cur
# 组装 Lore 行列表
data modify storage djzc191:lore_tmp lines set value []

# --- QBZ-191 动态 Lore ---
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l1 set value ["",{keybind:"key.use",color:"white",italic:false},{translate:"djzc191.lore.seg.auto",fallback:" 连射 · ",color:"gray",italic:false},{keybind:"key.attack",color:"white",italic:false},{translate:"djzc191.lore.seg.ads",fallback:" 开镜 · ",color:"gray",italic:false}]
$execute if score #kb_gtype djzc191.tmp matches 191 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:lore_tmp l1 set value ["",{keybind:"key.attack",color:"white",italic:false},{translate:"djzc191.lore.seg.fire",fallback:" 开火 · ",color:"gray",italic:false},{keybind:"key.use",color:"white",italic:false},{translate:"djzc191.lore.seg.ads",fallback:" 开镜 · ",color:"gray",italic:false}]
$execute if score #kb_gtype djzc191.tmp matches 191 if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:lore_tmp l1 set value ["",{keybind:"key.attack",color:"white",italic:false},{translate:"djzc191.lore.seg.fire",fallback:" 开火 · ",color:"gray",italic:false},{keybind:"key.use",color:"white",italic:false},{translate:"djzc191.lore.seg.ads",fallback:" 开镜 · ",color:"gray",italic:false}]
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l1 append from storage djzc191:lore_tmp rel
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l1 append value {translate:"djzc191.lore.seg.reload",fallback:" 换弹",color:"gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l2 set value [""]
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l2 append from storage djzc191:lore_tmp gs
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l2 append value {translate:"djzc191.lore.seg.gunsmith",fallback:" 改枪 · ",color:"dark_gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l2 append from storage djzc191:lore_tmp ins
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l2 append value {translate:"djzc191.lore.seg.inspect",fallback:" 检视 · ",color:"dark_gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l2 append from storage djzc191:lore_tmp ext
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp l2 append value {translate:"djzc191.lore.seg.firemode",fallback:" 快慢机",color:"dark_gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp lines append from storage djzc191:lore_tmp l1
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:lore_tmp lines append from storage djzc191:lore_tmp l2

# --- QBU-201 动态 Lore ---
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l1 set value ["",{keybind:"key.use",color:"white",italic:false},{translate:"djzc191.lore.seg.ads_optic",fallback:" 开镜 · 镜内 ",color:"gray",italic:false}]
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l1 append from storage djzc191:lore_tmp ext
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l1 append value {translate:"djzc191.lore.seg.hip",fallback:" / 腰射 ",color:"gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l1 append value {keybind:"key.attack",color:"white",italic:false}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l1 append value {translate:"djzc191.lore.seg.fire_q201",fallback:" 击发",color:"gray",italic:false}
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:lore_tmp l1 set value ["",{keybind:"key.use",color:"white",italic:false},{translate:"djzc191.lore.seg.rail_aim",fallback:" 裸导轨瞄准 · ",color:"gray",italic:false}]
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:lore_tmp l1 append from storage djzc191:lore_tmp ext
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:lore_tmp l1 append value {translate:"djzc191.lore.seg.hip",fallback:" / 腰射 ",color:"gray",italic:false}
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:lore_tmp l1 append value {keybind:"key.attack",color:"white",italic:false}
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:lore_tmp l1 append value {translate:"djzc191.lore.seg.fire_q201",fallback:" 击发",color:"gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 set value [""]
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append from storage djzc191:lore_tmp rel
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append value {translate:"djzc191.lore.seg.reload_dot",fallback:" 换弹 · ",color:"dark_gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append from storage djzc191:lore_tmp ins
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append value {translate:"djzc191.lore.seg.inspect",fallback:" 检视 · ",color:"dark_gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append from storage djzc191:lore_tmp gs
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append value {translate:"djzc191.lore.seg.gunsmith_end",fallback:" 改枪",color:"dark_gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append from storage djzc191:lore_tmp fm
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp l2 append value {translate:"djzc191.lore.seg.sep_firemode",fallback:" · 快慢机",color:"dark_gray",italic:false}
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp lines append from storage djzc191:lore_tmp l1
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:lore_tmp lines append from storage djzc191:lore_tmp l2

# 无损写回当前槽位物品的 minecraft:lore 组件
$data modify storage djzc191:lore_tmp item set from entity @s $(nbt_path)
data modify storage djzc191:lore_tmp item.components."minecraft:lore" set from storage djzc191:lore_tmp lines
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stick",count:1},PickupDelay:32767,Age:5999s,NoGravity:1b,Tags:["djzc191_lore_swap"]}
data modify entity @n[tag=djzc191_lore_swap] Item set from storage djzc191:lore_tmp item
$item replace entity @s $(slot) from entity @n[tag=djzc191_lore_swap] contents
kill @n[tag=djzc191_lore_swap]
