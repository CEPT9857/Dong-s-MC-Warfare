# 玩家阵亡停火清理：死亡界面期间每tick幂等执行，终止开火/换弹/开镜/检视等持枪状态，清除左键交互实体，复位枪械物品帧与卧姿（重生后从空闲状态重新开始）
scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.burst_rem 0
scoreboard players set @s djzc191.semi_lock 0
scoreboard players set @s djzc191.aim_lock 0
scoreboard players set @s djzc191.rpm_cd 0
scoreboard players set @s djzc191.rpm_step 0
scoreboard players set @s djzc191.rc_tick 0
scoreboard players set @s djzc191.parity 0
scoreboard players set @s djzc191.recoil_kick 0
scoreboard players set @s djzc191.warn_cd 0
scoreboard players set @s djzc191.hud_cd 0
scoreboard players set @s djzc191.prev_hold 0
scoreboard players set @s djzc191.prev_bayo_hold 0
scoreboard players set @s djzc191.state 0
scoreboard players set @s djzc191.frame 0
scoreboard players set @s djzc191.ch_auto 0
scoreboard players set @s djzc191.ch_act 0
scoreboard players set @s djzc191.ch_ui 0
scoreboard players set @s djzc191.ch_mag 0
scoreboard players set @s djzc191.ml_hold 0
function djzc191:game/lib_magazine_reset_hand_load
# 清除开镜移速修饰符与开镜/瞄准状态
function djzc191:game/lib_animation_clear_ads_zoom
attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_2x
attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_3x
scoreboard players set @s djzc191.q201_scoping 0
scoreboard players set @s djzc191.prev_q201 0
# QBU-201 拉栓/换弹/检视动画中断复位
scoreboard players set @s djzc191.q201_bolt 0
scoreboard players set @s djzc191.q201_rel 0
scoreboard players set @s djzc191.q201_ins 0
scoreboard players set @s djzc191.q201_unbolted 0
# 清除左键交互实体并复位枪械物品帧
function djzc191:game/lib_animation_clear_ie_leftclick
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] run item modify entity @s weapon.mainhand djzc191:frame/idle
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_gun:1b}] run item modify entity @s weapon.offhand djzc191:frame/idle
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run item modify entity @s weapon.mainhand djzc191:q201_frame/idle
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run item modify entity @s weapon.offhand djzc191:q201_frame/idle
# 卧姿阵亡静默退出并回收压顶实体
execute if score @s djzc191.prone matches 1 at @s run function djzc191:game/lib_api_prone_reset
