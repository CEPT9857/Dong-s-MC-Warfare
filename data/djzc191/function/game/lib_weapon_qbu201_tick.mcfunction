# QBU-201 每 tick 主调度（主副手全支持 + 2×/10×双倍率 + 保险 + 冷环境成就）
# 视场缩放系数表：腰射基底 speed_multiplier 0.85f；智能加热瞄具 10× = spyglass 原生缩放（use_effects 0.2f）；2× 低倍 = stick + movement_speed -0.99（基底 0.45f）；QMK-171A 3× = movement_speed -0.55（基底 0.5f）；裸导轨瞄准 = movement_speed -0.25
execute unless score @s djzc191.prev_q201 matches 1 run scoreboard players set @s djzc191.hud_cd 45
execute unless score @s djzc191.prev_q201 matches 1 run advancement grant @s only djzc191:qbu201_amr
scoreboard players set @s djzc191.prev_q201 1

# 1. 开镜状态与真实光学缩放修饰符管理
execute if score @s djzc191.q201_scoping matches 1.. run scoreboard players remove @s djzc191.q201_scoping 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run scoreboard players set @s djzc191.q201_scoping 0
execute if score @s djzc191.q201_rail_ads matches 1.. run scoreboard players remove @s djzc191.q201_rail_ads 1
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run scoreboard players set @s djzc191.q201_rail_ads 0

# 智能镜 2× 低倍模式 (stick + -0.99 movement_speed -> 真实 0.5F 广角 2× 缩放)
attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_2x
$execute if score @s djzc191.q201_scoping matches 1.. if items entity @s $(slot) *[minecraft:custom_data~{scope:1b,zoom_mode:1b}] run attribute @s minecraft:movement_speed modifier add djzc191:ads_q201_2x -0.99 add_multiplied_total

# QMK-171A 3× 缩放
$execute if score @s djzc191.q201_scoping matches 1.. if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run attribute @s minecraft:movement_speed modifier add djzc191:ads_q201_3x -0.55 add_multiplied_total
execute unless score @s djzc191.q201_scoping matches 1.. run attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_3x
$execute unless items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_3x

# 裸导轨瞄准缩放
execute if score @s djzc191.q201_rail_ads matches 1.. run attribute @s minecraft:movement_speed modifier add djzc191:ads_q201_rail -0.25 add_multiplied_total
execute if score @s djzc191.q201_rail_ads matches ..0 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_rail

# 2. 冷环境判定与「智能加热！」成就（智能加热瞄具 10× 在严寒/高空/细雪中开镜）
scoreboard players set #cold_env djzc191.tmp 0
execute if biome ~ ~ ~ #djzc191:snowy_air run scoreboard players set #cold_env djzc191.tmp 1
execute store result score #q201_py djzc191.tmp run data get entity @s Pos[1] 1
execute if score #q201_py djzc191.tmp matches 160.. run scoreboard players set #cold_env djzc191.tmp 1
execute anchored eyes if block ~ ~ ~ minecraft:powder_snow run scoreboard players set #cold_env djzc191.tmp 1
$execute if score #cold_env djzc191.tmp matches 1 if score @s djzc191.q201_scoping matches 1.. if items entity @s $(slot) *[minecraft:custom_data~{scope:1b}] unless items entity @s $(slot) *[minecraft:custom_data~{zoom_mode:1b}] run advancement grant @s only djzc191:smart_heating

# 3. 动态键位宏检测
$data modify storage djzc191:kb_slot slot set value "$(slot)"
$data modify storage djzc191:kb_slot nbt_path set value "$(nbt_path)"
data modify storage djzc191:kb_slot gun_type set value "201"
function djzc191:game/lib_keybind_check_gun_slot with storage djzc191:kb_slot

# 快慢机快捷键（kbm_fm，默认 Shift+S+A+D）：开镜/导轨瞄准时也可切换保险
execute if score #act_fm djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_toggle_safety_key with storage djzc191:q201_hand

# 镜内/导轨击发（响应 kbm_ext，默认 Ctrl）
execute if score @s djzc191.q201_scoping matches 1.. if score #act_ext djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_fire
execute if score @s djzc191.q201_rail_ads matches 1.. if score #act_ext djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_fire
execute if score #act_rel djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_start_reload
execute if score #act_gs djzc191.tmp matches 1 run function djzc191:dialog/qbu201_gunsmith_router
execute if score #act_ins djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_start_inspect

scoreboard players set @s djzc191.ad_held 0
execute if predicate djzc191:input/ad_any run scoreboard players set @s djzc191.ad_held 1

# 4. 驱动三套 QBU-201 3D 动画状态机
execute if score @s djzc191.q201_bolt matches 1.. run function djzc191:game/lib_qbu201_tick_bolt with storage djzc191:q201_hand
execute if score @s djzc191.q201_rel matches 1.. run function djzc191:game/lib_qbu201_tick_reload with storage djzc191:q201_hand
execute if score @s djzc191.q201_ins matches 1.. run function djzc191:game/lib_qbu201_tick_inspect with storage djzc191:q201_hand

# 居中瞄准模型同步（裸导轨 -> rail_ads，智能镜 2×低倍 -> scope2x_ads 瞄具上沿导轨，QMK-171A 3× -> qmk_ads）
$execute if score @s djzc191.q201_rail_ads matches 1.. if score @s djzc191.q201_bolt matches ..0 if score @s djzc191.q201_rel matches ..0 if score @s djzc191.q201_ins matches ..0 run item modify entity @s $(slot) djzc191:q201_frame/rail_ads
$execute if score @s djzc191.q201_scoping matches 1.. if items entity @s $(slot) *[minecraft:custom_data~{scope:1b,zoom_mode:1b}] if score @s djzc191.q201_bolt matches ..0 if score @s djzc191.q201_rel matches ..0 if score @s djzc191.q201_ins matches ..0 run item modify entity @s $(slot) djzc191:q201_frame/scope2x_ads
$execute if score @s djzc191.q201_scoping matches 1.. if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] if score @s djzc191.q201_bolt matches ..0 if score @s djzc191.q201_rel matches ..0 if score @s djzc191.q201_ins matches ..0 run item modify entity @s $(slot) djzc191:q201_frame/qmk_ads
$execute if score @s djzc191.q201_rail_ads matches ..0 unless score @s djzc191.q201_scoping matches 1.. if score @s djzc191.q201_bolt matches ..0 if score @s djzc191.q201_rel matches ..0 if score @s djzc191.q201_ins matches ..0 if items entity @s $(slot) *[minecraft:custom_model_data~{strings:["rail_ads"]}] run item modify entity @s $(slot) djzc191:q201_frame/idle
$execute if score @s djzc191.q201_rail_ads matches ..0 unless score @s djzc191.q201_scoping matches 1.. if score @s djzc191.q201_bolt matches ..0 if score @s djzc191.q201_rel matches ..0 if score @s djzc191.q201_ins matches ..0 if items entity @s $(slot) *[minecraft:custom_model_data~{strings:["qmk_ads"]}] run item modify entity @s $(slot) djzc191:q201_frame/idle
$execute if score @s djzc191.q201_rail_ads matches ..0 unless score @s djzc191.q201_scoping matches 1.. if score @s djzc191.q201_bolt matches ..0 if score @s djzc191.q201_rel matches ..0 if score @s djzc191.q201_ins matches ..0 if items entity @s $(slot) *[minecraft:custom_model_data~{strings:["scope2x_ads"]}] run item modify entity @s $(slot) djzc191:q201_frame/idle

# 5. 按需状态栏
execute if score @s djzc191.q201_rel matches 1.. run scoreboard players set @s djzc191.hud_cd 20
execute if score @s djzc191.warn_cd matches 1.. run return 0
execute if score @s djzc191.hud_cd matches ..0 run return 0

# 读取连续归零值 zero_m
scoreboard players set #z_m djzc191.tmp 300
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:0b}] run scoreboard players set #z_m djzc191.tmp 100
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run scoreboard players set #z_m djzc191.tmp 600
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run scoreboard players set #z_m djzc191.tmp 1000
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:4b}] run scoreboard players set #z_m djzc191.tmp 1500
$execute store result score #z_m_raw djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".zero_m 1
execute if score #z_m_raw djzc191.tmp matches 100..1500 run scoreboard players operation #z_m djzc191.tmp = #z_m_raw djzc191.tmp
execute store result storage djzc191:hud q201_z_num int 1 run scoreboard players get #z_m djzc191.tmp
function djzc191:game/lib_qbu201_format_zero_hud with storage djzc191:hud

# 动态倍率标签：智能镜 10× / 2×，QMK-171A 3×
data modify storage djzc191:hud q201_sc_lbl set value "10×"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:1b,zoom_mode:1b}] run data modify storage djzc191:hud q201_sc_lbl set value "2×"
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run data modify storage djzc191:hud q201_sc_lbl set value "3×"

# 读取保险状态写入 HUD 宏参数（0=保险，1=射击/栓动）
data modify storage djzc191:hud q201_sf_key set value "djzc191.hud.fm.semi"
data modify storage djzc191:hud q201_sf_fb set value "单点 [1]"
data modify storage djzc191:hud q201_sf_col set value "gold"
data modify storage djzc191:hud q201_sf_badge set value "[1]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run data modify storage djzc191:hud q201_sf_key set value "djzc191.hud.fm.safe"
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run data modify storage djzc191:hud q201_sf_fb set value "保险 [0]"
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run data modify storage djzc191:hud q201_sf_col set value "red"
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run data modify storage djzc191:hud q201_sf_badge set value "[0]"

function djzc191:game/lib_keybind_build_hud_strings
$data modify storage djzc191:hud hud_title set from storage djzc191:reg wpn.$(id).hud_title
execute if score @s djzc191.q201_scoping matches 1.. run function djzc191:game/lib_qbu201_hud_aim_scope_macro with storage djzc191:hud
execute unless score @s djzc191.q201_scoping matches 1.. if score @s djzc191.q201_rail_ads matches 1.. run function djzc191:game/lib_qbu201_hud_aim_rail_macro with storage djzc191:hud
execute if score @s djzc191.q201_scoping matches ..0 if score @s djzc191.q201_rail_ads matches ..0 run function djzc191:game/lib_qbu201_hud_sf_macro with storage djzc191:hud
# 弹药显示=弹匣余弹+膛内1发；创造模式显示∞；生存模式低弹量(<=1)才浮现换弹键位提示
scoreboard players operation @s djzc191.q201_ammo_disp = @s djzc191.q201_ammo
$execute if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run scoreboard players add @s djzc191.q201_ammo_disp 1
data modify storage djzc191:hud hud_hint set value {text:""}
data modify storage djzc191:hud hud_ammo set value {text:"∞",color:"aqua"}
execute unless entity @s[gamemode=creative] run data modify storage djzc191:hud hud_ammo set value {score:{name:"@s",objective:"djzc191.q201_ammo_disp"},color:"gold",bold:true,extra:[{text:"/5",color:"dark_gray",bold:false}]}
# 未上膛时弹药量改 gray（未激活态）；低弹 red 覆盖
$execute unless entity @s[gamemode=creative] unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run data modify storage djzc191:hud hud_ammo.color set value "gray"
execute unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo_disp matches ..1 run data modify storage djzc191:hud hud_ammo.color set value "red"
execute unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo_disp matches ..1 run data modify storage djzc191:hud hud_hint set value {translate:"djzc191.hud.reload_hint",fallback:"[%1$s] 换弹",color:"yellow",with:[]}
execute unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo_disp matches ..1 run data modify storage djzc191:hud hud_hint.with append from storage djzc191:hud rel_comp
function djzc191:game/lib_weapon_hud_macro with storage djzc191:hud
