# 读取单枪 5 组组合键位图（换弹/检视/改枪台/专属动作/快慢机）（未设置时自动填充出厂默认位图）与鼠标布局
execute unless data storage djzc191:kb_ui {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:kb_ui {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_rel 1
execute if score #mask djzc191.tmp matches 0 store result score #mask djzc191.tmp run data get storage djzc191:kb_ui def.kbm_rel_default
function djzc191:game/lib_keybind_format_row {p:"r"}

scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ins 1
execute if score #mask djzc191.tmp matches 0 store result score #mask djzc191.tmp run data get storage djzc191:kb_ui def.kbm_ins_default
function djzc191:game/lib_keybind_format_row {p:"i"}

scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_gs 1
execute if score #mask djzc191.tmp matches 0 store result score #mask djzc191.tmp run data get storage djzc191:kb_ui def.kbm_gs_default
function djzc191:game/lib_keybind_format_row {p:"g"}

scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ext 1
execute if score #mask djzc191.tmp matches 0 store result score #mask djzc191.tmp run data get storage djzc191:kb_ui def.kbm_ext_default
function djzc191:game/lib_keybind_format_row {p:"e"}

scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_fm 1
execute if score #mask djzc191.tmp matches 0 store result score #mask djzc191.tmp run data get storage djzc191:kb_ui def.kbm_fm_default
function djzc191:game/lib_keybind_format_row {p:"f"}

data modify storage djzc191:kb_ui ctrl_txt set value "右键连射 / 左键开镜"
data modify storage djzc191:kb_ui ctrl_key set value "djzc191.ui.kb.ctrl.classic"
data modify storage djzc191:kb_ui ctrl_col set value "green"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:kb_ui ctrl_txt set value "左键开火 / 右键开镜"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:kb_ui ctrl_key set value "djzc191.ui.kb.ctrl.left"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:kb_ui ctrl_col set value "#FBBF24"
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:kb_ui ctrl_txt set value "左键腰射 / 右键开镜"
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:kb_ui ctrl_key set value "djzc191.ui.kb.ctrl.q201"
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:kb_ui ctrl_col set value "#94A3B8"

$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:kb_ui ctrl_txt set value "左键腰射 · 右键裸轨瞄准"
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:kb_ui ctrl_key set value "djzc191.ui.kb.ctrl.q201_rail"

$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:kb_ui ctrl_txt set value "交互实体左键（实验性：点射，出BUG概不负责）"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:kb_ui ctrl_key set value "djzc191.ui.kb.ctrl.ie"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:kb_ui ctrl_col set value "#F97316"
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:kb_ui ctrl_txt set value "左键腰射 · 右键QMK-171A 3×"
$execute if score #kb_gtype djzc191.tmp matches 201 if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:kb_ui ctrl_key set value "djzc191.ui.kb.ctrl.q201_qmk"

data modify storage djzc191:kb_ui cm_i1 set value "true"
data modify storage djzc191:kb_ui cm_i0 set value "false"
data modify storage djzc191:kb_ui cm_i2 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:kb_ui cm_i1 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:0b}] run data modify storage djzc191:kb_ui cm_i0 set value "true"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:kb_ui cm_i1 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{ctrl_mode:2b}] run data modify storage djzc191:kb_ui cm_i2 set value "true"
data modify storage djzc191:kb_ui command_template set value "/trigger djzc191_kb set $(cm)"
