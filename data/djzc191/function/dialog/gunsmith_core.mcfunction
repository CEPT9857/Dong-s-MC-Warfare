# 读取手持枪械配件位图、导气/快慢机/归零参数与QKC-191库存，渲染极简枪匠台（区分生存/创造视图）
scoreboard players set @s djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run scoreboard players add @s djzc191.tmp 8
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] run scoreboard players add @s djzc191.tmp 4
$execute if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run scoreboard players add @s djzc191.tmp 2
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run scoreboard players add @s djzc191.tmp 1

data modify storage djzc191:ui supp_key set value "djzc191.ui.muzzle.flash"
data modify storage djzc191:ui supp_fb set value "[ 枪口: 消焰器 ]"
data modify storage djzc191:ui supp_col set value "#94A3B8"
$execute if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run data modify storage djzc191:ui supp_key set value "djzc191.ui.muzzle.supp"
$execute if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run data modify storage djzc191:ui supp_fb set value "[ 枪口: 消音器 ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run data modify storage djzc191:ui supp_col set value "#C084FC"

data modify storage djzc191:ui scope_key set value "djzc191.ui.optic.iron"
data modify storage djzc191:ui scope_fb set value "[ 瞄具: 机瞄 ]"
data modify storage djzc191:ui scope_col set value "#94A3B8"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run data modify storage djzc191:ui scope_key set value "djzc191.ui.optic.qmk171a"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run data modify storage djzc191:ui scope_fb set value "[ 瞄具: QMK-171A ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run data modify storage djzc191:ui scope_col set value "#38BDF8"

data modify storage djzc191:ui grip_key set value "djzc191.ui.grip.none"
data modify storage djzc191:ui grip_fb set value "[ 握把: 未装 ]"
data modify storage djzc191:ui grip_col set value "#94A3B8"
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] run data modify storage djzc191:ui grip_key set value "djzc191.ui.grip.bipod"
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] run data modify storage djzc191:ui grip_fb set value "[ 握把: 脚架 ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] run data modify storage djzc191:ui grip_col set value "green"

data modify storage djzc191:ui bayo_key set value "djzc191.ui.bayonet.none"
data modify storage djzc191:ui bayo_fb set value "[ 刺刀: 未装 ]"
data modify storage djzc191:ui bayo_col set value "#94A3B8"
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run data modify storage djzc191:ui bayo_key set value "djzc191.ui.bayonet.on"
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run data modify storage djzc191:ui bayo_fb set value "[ 刺刀: QKC-191 ]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run data modify storage djzc191:ui bayo_col set value "#F87171"

data modify storage djzc191:ui recoil_pct set value "100%"
$execute if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run data modify storage djzc191:ui recoil_pct set value "80%"
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] run data modify storage djzc191:ui recoil_pct set value "70%"
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b,suppressor:1b}] run data modify storage djzc191:ui recoil_pct set value "52%"
execute if score @s djzc191.prone matches 1 run data modify storage djzc191:ui recoil_pct set value "65%"
$execute if score @s djzc191.prone matches 1 if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run data modify storage djzc191:ui recoil_pct set value "52%"
$execute if score @s djzc191.prone matches 1 if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] run data modify storage djzc191:ui recoil_pct set value "46%"
$execute if score @s djzc191.prone matches 1 if items entity @s $(slot) *[minecraft:custom_data~{grip:1b,suppressor:1b}] run data modify storage djzc191:ui recoil_pct set value "34%"

data modify storage djzc191:ui init_gas_0 set value "true"
data modify storage djzc191:ui init_gas_1 set value "false"
data modify storage djzc191:ui init_gas_2 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:1b}] run data modify storage djzc191:ui init_gas_0 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:1b}] run data modify storage djzc191:ui init_gas_1 set value "true"
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:2b}] run data modify storage djzc191:ui init_gas_0 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:2b}] run data modify storage djzc191:ui init_gas_2 set value "true"

data modify storage djzc191:ui init_fm_0 set value "true"
data modify storage djzc191:ui init_fm_1 set value "false"
data modify storage djzc191:ui init_fm_2 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:1b}] run data modify storage djzc191:ui init_fm_0 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:1b}] run data modify storage djzc191:ui init_fm_1 set value "true"
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:2b}] run data modify storage djzc191:ui init_fm_0 set value "false"
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:2b}] run data modify storage djzc191:ui init_fm_2 set value "true"

# 膛内状态开关显示（已上膛/未上膛，点击切换）
data modify storage djzc191:ui ch_key set value "djzc191.ui.chambered"
data modify storage djzc191:ui ch_fb set value "[ 膛内: 已上膛 ]"
data modify storage djzc191:ui ch_col set value "green"
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run data modify storage djzc191:ui ch_key set value "djzc191.ui.unchambered"
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run data modify storage djzc191:ui ch_fb set value "[ 膛内: 未上膛 ]"
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run data modify storage djzc191:ui ch_col set value "gold"

data modify storage djzc191:ui initial_zero_range set value 100
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:1b}] run data modify storage djzc191:ui initial_zero_range set value 200
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run data modify storage djzc191:ui initial_zero_range set value 300
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run data modify storage djzc191:ui initial_zero_range set value 400

execute store result score @s djzc191.bayo_cnt run clear @s *[minecraft:custom_data~{djzc191_bayonet:1b}] 0
execute store result storage djzc191:ui bayo_cnt int 1 run scoreboard players get @s djzc191.bayo_cnt
data modify storage djzc191:ui bayo_cnt_col set value "#F87171"
execute if score @s djzc191.bayo_cnt matches 1.. run data modify storage djzc191:ui bayo_cnt_col set value "green"

execute if score @s djzc191.tmp matches 0 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 1 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 2 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 3 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 4 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 5 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 6 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 7 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 8 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 9 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 10 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 11 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 12 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 13 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 14 run data modify storage djzc191:ui gun_glyph set value ""
execute if score @s djzc191.tmp matches 15 run data modify storage djzc191:ui gun_glyph set value ""

# 左右按钮与预览图引线像素级对称贴合
data modify storage djzc191:ui r1_lpad set value ""
data modify storage djzc191:ui r1_rpad set value ""
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run data modify storage djzc191:ui r1_lpad set value ""
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] run data modify storage djzc191:ui r1_rpad set value ""

data modify storage djzc191:ui r2_lpad set value ""
data modify storage djzc191:ui r2_rpad set value ""
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run data modify storage djzc191:ui r2_lpad set value ""
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run data modify storage djzc191:ui r2_rpad set value ""

execute if score @s djzc191.tmp matches 14..15 run advancement grant @s only djzc191:full_kit
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:ui api_body set from storage djzc191:api_dialog body
data modify storage djzc191:ui api_label set from storage djzc191:api_dialog label
function djzc191:dialog/gunsmith_build_191
execute if entity @s[gamemode=creative] run function djzc191:dialog/gunsmith_creative_dialog with storage djzc191:ui
execute unless entity @s[gamemode=creative] run function djzc191:dialog/gunsmith_dialog with storage djzc191:ui
