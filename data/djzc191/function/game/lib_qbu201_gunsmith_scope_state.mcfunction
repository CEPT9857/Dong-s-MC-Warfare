# QBU-201 枪匠台瞄具/倍率/瞄具位状态与两侧按钮引线（with storage djzc191:q201_hand）
execute unless data storage djzc191:q201_hand {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:q201_hand {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
scoreboard players set #is_smart_scope djzc191.tmp 1
data modify storage djzc191:q201_ui sc_txt set value "[ 智能加热瞄具 ]"
data modify storage djzc191:q201_ui sc_key set value "djzc191.ui.q201.scope.smart"
data modify storage djzc191:q201_ui sc_col set value "#38BDF8"
data modify storage djzc191:q201_ui aim_label set value "10×瞄准"
data modify storage djzc191:q201_ui aim_key set value "djzc191.ui.q201.aim.10x"
data modify storage djzc191:q201_ui r1_lpad set value ""
data modify storage djzc191:q201_ui r1_rpad set value ""
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b,zoom_mode:1b}] run data modify storage djzc191:q201_ui aim_label set value "2×瞄准"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b,zoom_mode:1b}] run data modify storage djzc191:q201_ui aim_key set value "djzc191.ui.q201.aim.2x"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b,zoom_mode:1b}] run data modify storage djzc191:q201_ui r1_lpad set value ""

$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run scoreboard players set #is_smart_scope djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:q201_ui sc_txt set value "[ 瞄具: QMK-171A ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:q201_ui sc_key set value "djzc191.ui.optic.qmk171a"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:q201_ui sc_col set value "#FBBF24"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:q201_ui aim_label set value "3×瞄准"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:q201_ui aim_key set value "djzc191.ui.q201.aim.3x"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:q201_ui r1_lpad set value ""
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:q201_ui r1_rpad set value ""

$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run scoreboard players set #is_smart_scope djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:q201_ui sc_txt set value "[ 瞄具: 裸导轨 ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:q201_ui sc_key set value "djzc191.ui.q201.scope.rail"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:q201_ui sc_col set value "#94A3B8"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:q201_ui aim_label set value "裸导轨瞄准"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:q201_ui aim_key set value "djzc191.ui.q201.aim.rail"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:q201_ui r1_lpad set value ""
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run data modify storage djzc191:q201_ui r1_rpad set value ""

data modify storage djzc191:q201_ui r2_lpad set value ""
data modify storage djzc191:q201_ui r2_rpad set value ""
