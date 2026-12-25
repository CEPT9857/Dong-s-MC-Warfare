# QBU-201 枪匠台双倍率/枪托/脚架/保险状态与动态后坐系数（with storage djzc191:q201_hand）
execute unless data storage djzc191:q201_hand {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:q201_hand {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
# 双倍率状态

data modify storage djzc191:q201_ui zm_txt set value "[ 10× ]"
data modify storage djzc191:q201_ui zm_col set value "#A78BFA"
$execute if items entity @s $(slot) *[minecraft:custom_data~{zoom_mode:1b}] run data modify storage djzc191:q201_ui zm_txt set value "[ 2× ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{zoom_mode:1b}] run data modify storage djzc191:q201_ui zm_col set value "#38BDF8"

# 枪托折叠与两脚架展开状态
data modify storage djzc191:q201_ui st_txt set value "[ 枪托: 展开 ]"
data modify storage djzc191:q201_ui st_key set value "djzc191.ui.q201.stock.open"
data modify storage djzc191:q201_ui st_col set value "#34D399"
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run data modify storage djzc191:q201_ui st_txt set value "[ 枪托: 折叠 ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run data modify storage djzc191:q201_ui st_key set value "djzc191.ui.q201.stock.fold"
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run data modify storage djzc191:q201_ui st_col set value "#FBBF24"

data modify storage djzc191:q201_ui bp_txt set value "[ 脚架: 折叠 ]"
data modify storage djzc191:q201_ui bp_key set value "djzc191.ui.q201.bipod.fold"
data modify storage djzc191:q201_ui bp_col set value "#94A3B8"
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run data modify storage djzc191:q201_ui bp_txt set value "[ 脚架: 展开 ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run data modify storage djzc191:q201_ui bp_key set value "djzc191.ui.q201.bipod.open"
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run data modify storage djzc191:q201_ui bp_col set value "#34D399"

# 底部快慢机控件初始状态（对齐 QBZ-191 single_option: 保险 [0] / 单点 [1]）
data modify storage djzc191:q201_ui init_sf_0 set value "true"
data modify storage djzc191:q201_ui init_sf_1 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run data modify storage djzc191:q201_ui init_sf_0 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run data modify storage djzc191:q201_ui init_sf_1 set value "true"

# 动态后坐系数（对齐 QBZ-191 改枪台：随枪托、两脚架与卧姿状态实时刷新）
data modify storage djzc191:q201_ui recoil_pct set value "100%"
data modify storage djzc191:q201_ui recoil_col set value "#34D399"
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run data modify storage djzc191:q201_ui recoil_pct set value "85%"
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run data modify storage djzc191:q201_ui recoil_pct set value "125%"
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run data modify storage djzc191:q201_ui recoil_col set value "#F87171"
execute if score @s djzc191.prone matches 1 run data modify storage djzc191:q201_ui recoil_pct set value "55%"
execute if score @s djzc191.prone matches 1 run data modify storage djzc191:q201_ui recoil_col set value "#34D399"
$execute if score @s djzc191.prone matches 1 if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run data modify storage djzc191:q201_ui recoil_pct set value "20%"
$execute if score @s djzc191.prone matches 1 if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run data modify storage djzc191:q201_ui recoil_col set value "#10B981"
$execute if score @s djzc191.prone matches 1 if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run data modify storage djzc191:q201_ui recoil_pct set value "85%"
$execute if score @s djzc191.prone matches 1 if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run data modify storage djzc191:q201_ui recoil_col set value "#FBBF24"
