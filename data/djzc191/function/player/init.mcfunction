# 玩家状态与v8新增计分板初始化
scoreboard players set @s djzc191.init 1
scoreboard players set @s djzc191.state 0
scoreboard players set @s djzc191.frame 0
scoreboard players set @s djzc191.ammo 30
scoreboard players set @s djzc191.aim_lock 0
scoreboard players set @s djzc191.ad_held 0
scoreboard players set @s djzc191.gas 0
scoreboard players set @s djzc191.firemode 0
scoreboard players set @s djzc191.burst_rem 0
scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.rpm_cd 0
scoreboard players set @s djzc191.rpm_step 0
scoreboard players set @s djzc191.parity 0
scoreboard players set @s djzc191.warn_cd 0
scoreboard players set @s djzc191.rc_tick 0
scoreboard players set @s djzc191.semi_lock 0
scoreboard players set @s djzc191.has_space 0
scoreboard players set @s djzc191.bayo_cnt 0
scoreboard players set @s djzc191.cur_bayo 0
scoreboard players set @s djzc191.zoom_mode 0
function djzc191:game/lib_animation_clear_ads_zoom

scoreboard players set @s djzc191.zero 0
scoreboard players set @s djzc191.recoil_kick 0
execute unless score @s djzc191.p_uid matches 1.. run scoreboard players add #next_puid djzc191.p_uid 1
execute unless score @s djzc191.p_uid matches 1.. run scoreboard players operation @s djzc191.p_uid = #next_puid djzc191.p_uid

scoreboard players set @s djzc191.hud_cd 0
scoreboard players set @s djzc191.prev_hold 0
scoreboard players set @s djzc191.prev_bayo_hold 0
scoreboard players set @s djzc191.ml_hold 0
scoreboard players set @s djzc191.ml_frame 0
scoreboard players set @s djzc191.q201_ammo 5
scoreboard players set @s djzc191.q201_bolt 0
scoreboard players set @s djzc191.q201_rel 0
scoreboard players set @s djzc191.prev_q201 0

scoreboard players set @s djzc191.ml_mode 0
scoreboard players set @s djzc191.q201_ins 0
scoreboard players set @s djzc191.q201_scoping 0
scoreboard players set @s djzc191.q201_rail_ads 0
scoreboard players set @s djzc191.q201_sp_held 0

scoreboard players set @s djzc191.kb_e_rel 0
scoreboard players set @s djzc191.kb_e_ins 0
scoreboard players set @s djzc191.kb_e_gs 0
scoreboard players set @s djzc191.kb_e_ext 0
scoreboard players set @s djzc191.kb_e_fm 0

scoreboard players set @s djzc191.prone 0
scoreboard players set @s djzc191.prone_edge 0
scoreboard players set @s djzc191.q201_mob 0
scoreboard players set @s djzc191.q201_unbolted 0
scoreboard players set @s djzc191.ammo_disp 30
scoreboard players set @s djzc191.q201_ammo_disp 5
scoreboard players set @s djzc191.ch_auto 0
scoreboard players set @s djzc191.ch_act 0
scoreboard players set @s djzc191.ch_ui 0
scoreboard players set @s djzc191.ch_mag 0
