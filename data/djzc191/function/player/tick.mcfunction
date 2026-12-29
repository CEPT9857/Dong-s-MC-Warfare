# 阵亡玩家立即停火清理并跳过本tick全部持枪调度（死亡界面期间玩家仍在@a中且主手仍持枪，重生后恢复）
execute store result score #djzc191_hp djzc191.tmp run data get entity @s Health 1000
execute if score #djzc191_hp djzc191.tmp matches ..0 run return run function djzc191:game/lib_animation_on_death
function djzc191:game/lib_combat_tick_armor_weight
function djzc191:game/lib_prone_tick
function djzc191:game/lib_qbu201_tick_mobility
# 玩家每tick主调度：真实位移速度采样、触发器响应、冷却递减、切枪自动清缩放与QKC-191快速上刺刀
execute unless score @s djzc191.init matches 1 run function djzc191:player/init
# 1. 采样发射者真实每tick位移速度 (1/10000 格/tick)，支持跑动/横移/跳射/载具/鞘翅，自动钳制传送尖峰
execute store result score #cur_px djzc191.tmp run data get entity @s Pos[0] 10000
execute store result score #cur_py djzc191.tmp run data get entity @s Pos[1] 10000
execute store result score #cur_pz djzc191.tmp run data get entity @s Pos[2] 10000
execute if score @s djzc191.pos_init matches 1 run scoreboard players operation @s djzc191.pvx = #cur_px djzc191.tmp
execute if score @s djzc191.pos_init matches 1 run scoreboard players operation @s djzc191.pvx -= @s djzc191.px
execute if score @s djzc191.pos_init matches 1 run scoreboard players operation @s djzc191.pvy = #cur_py djzc191.tmp
execute if score @s djzc191.pos_init matches 1 run scoreboard players operation @s djzc191.pvy -= @s djzc191.py
execute if score @s djzc191.pos_init matches 1 run scoreboard players operation @s djzc191.pvz = #cur_pz djzc191.tmp
execute if score @s djzc191.pos_init matches 1 run scoreboard players operation @s djzc191.pvz -= @s djzc191.pz
execute unless score @s djzc191.pos_init matches 1 run scoreboard players set @s djzc191.pvx 0
execute unless score @s djzc191.pos_init matches 1 run scoreboard players set @s djzc191.pvy 0
execute unless score @s djzc191.pos_init matches 1 run scoreboard players set @s djzc191.pvz 0
execute unless score @s djzc191.pos_init matches 1 run scoreboard players set @s djzc191.pos_init 1
# 传送/跨维度尖峰保护（|v| > 5.0 格/tick = 100m/s 视为传送而非物理运动）
execute unless score @s djzc191.pvx matches -50000..50000 run scoreboard players set @s djzc191.pvx 0
execute unless score @s djzc191.pvy matches -50000..50000 run scoreboard players set @s djzc191.pvy 0
execute unless score @s djzc191.pvz matches -50000..50000 run scoreboard players set @s djzc191.pvz 0
scoreboard players operation @s djzc191.px = #cur_px djzc191.tmp
scoreboard players operation @s djzc191.py = #cur_py djzc191.tmp
scoreboard players operation @s djzc191.pz = #cur_pz djzc191.tmp

# 2. 触发器启用与分发
scoreboard players enable @s djzc191_apply
scoreboard players enable @s djzc191_gas
scoreboard players enable @s djzc191_firemode
scoreboard players enable @s djzc191_inspect
scoreboard players enable @s djzc191_zero
scoreboard players enable @s djzc191_bayo
scoreboard players enable @s djzc191_supp
scoreboard players enable @s djzc191_grip
scoreboard players enable @s djzc191_scope
scoreboard players enable @s djzc191_telemetry
scoreboard players enable @s djzc191_util
scoreboard players enable @s djzc191_manual
scoreboard players enable @s djzc191_kb
scoreboard players enable @s djzc191_q201_ui
scoreboard players enable @s djzc191_q201_zm
scoreboard players enable @s djzc191_asm
scoreboard players enable @s djzc191_chamber
execute if score @s djzc191_apply matches 1.. run function djzc191:game/lib_trigger_attachment {objective:"djzc191_apply",handler:"lib_attachment_apply_macro"}
execute if score @s djzc191_gas matches 1.. run function djzc191:game/lib_trigger_attachment {objective:"djzc191_gas",handler:"lib_attachment_cycle_gas_macro"}
execute if score @s djzc191_firemode matches 1.. run function djzc191:game/lib_trigger_firemode
execute if score @s djzc191_inspect matches 1.. run function djzc191:game/lib_trigger_inspect
execute if score @s djzc191_zero matches 1.. run function djzc191:game/lib_trigger_attachment {objective:"djzc191_zero",handler:"lib_attachment_cycle_zero_macro"}
execute if score @s djzc191_bayo matches 1.. run function djzc191:game/lib_trigger_attachment {objective:"djzc191_bayo",handler:"lib_attachment_toggle_bayo_macro"}
execute if score @s djzc191_supp matches 1.. run function djzc191:game/lib_trigger_attachment {objective:"djzc191_supp",handler:"lib_attachment_toggle_supp_macro"}
execute if score @s djzc191_grip matches 1.. run function djzc191:game/lib_trigger_attachment {objective:"djzc191_grip",handler:"lib_attachment_toggle_grip_macro"}
execute if score @s djzc191_scope matches 1.. run function djzc191:game/lib_trigger_attachment {objective:"djzc191_scope",handler:"lib_attachment_toggle_scope_macro"}
execute if score @s djzc191_telemetry matches 1.. run function djzc191:game/lib_trigger_telemetry
execute if score @s djzc191_util matches 1.. run function djzc191:game/lib_trigger_utility
execute if score @s djzc191_manual matches 1.. run function djzc191:dialog/manual_router
execute if score @s djzc191_kb matches 1.. run function djzc191:game/lib_trigger_keybind
execute if score @s djzc191_q201_ui matches 1.. run function djzc191:game/lib_trigger_q201_ui
execute if score @s djzc191_q201_zm matches 1.. run function djzc191:game/lib_trigger_q201_zm
execute if score @s djzc191_asm matches 1.. run function djzc191:game/lib_trigger_assembly
execute if score @s djzc191_chamber matches 1.. run function djzc191:game/lib_trigger_chamber
execute if score @s djzc191.use_smith matches 1.. run function djzc191:game/lib_assembly_on_smithing_use

# 3. 冷却递减
execute if score @s djzc191.rpm_cd matches 1.. run scoreboard players remove @s djzc191.rpm_cd 1
execute if score @s djzc191.warn_cd matches 1.. run scoreboard players remove @s djzc191.warn_cd 1
execute if score @s djzc191.rc_tick matches 1.. run scoreboard players remove @s djzc191.rc_tick 1
execute if score @s djzc191.hud_cd matches 1.. run scoreboard players remove @s djzc191.hud_cd 1
execute if score @s djzc191.ml_hold matches 1.. run scoreboard players remove @s djzc191.ml_hold 1
function djzc191:game/lib_magazine_tick_hand_load
execute if score @s djzc191.rc_tick matches ..0 run scoreboard players set @s djzc191.semi_lock 0
# 清理未持 ctrl_mode:2b QBZ-191 时的实验性左键交互实体
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:2b}] run function djzc191:game/lib_animation_clear_ie_leftclick
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:2b}] run scoreboard players set @s djzc191.ie_auto 0

function djzc191:game/lib_weapon_tick
