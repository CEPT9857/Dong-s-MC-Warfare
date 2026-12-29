# QBU-201 枪匠改装台触发器分发（支持 1$(sf201)$(z201) 同步应用快慢机与归零 + 创造工具箱）
scoreboard players operation #q201_act djzc191.tmp = @s djzc191_q201_ui
scoreboard players set @s djzc191_q201_ui 0
scoreboard players enable @s djzc191_q201_ui
execute if score #q201_act djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_hand_op {handler:"toggle_scope_hand"}
execute if score #q201_act djzc191.tmp matches 2 run function djzc191:game/lib_qbu201_ui_cycle_zero
execute if score #q201_act djzc191.tmp matches 3 run function djzc191:game/lib_qbu201_ui_inspect
execute if score #q201_act djzc191.tmp matches 4 run function djzc191:dialog/qbu201_manual_core
execute if score #q201_act djzc191.tmp matches 5 run function djzc191:dialog/qbu201_gunsmith_router
execute if score #q201_act djzc191.tmp matches 6 if entity @s[gamemode=creative] run function djzc191:weapon/qbu201_mag
execute if score #q201_act djzc191.tmp matches 6 if entity @s[gamemode=creative] run function djzc191:weapon/qbu201_mag
execute if score #q201_act djzc191.tmp matches 6 if entity @s[gamemode=creative] run function djzc191:weapon/qbu201_mag
execute if score #q201_act djzc191.tmp matches 6 if entity @s[gamemode=creative] run function djzc191:weapon/qbu201_mag
execute if score #q201_act djzc191.tmp matches 7 if entity @s[gamemode=creative] run function djzc191:weapon/ammo_127
execute if score #q201_act djzc191.tmp matches 8 run dialog clear @s
execute if score #q201_act djzc191.tmp matches 21 run function djzc191:game/lib_qbu201_hand_op {handler:"toggle_zoom_hand"}
execute if score #q201_act djzc191.tmp matches 22 run function djzc191:game/lib_qbu201_hand_op {handler:"toggle_safety_hand"}
execute if score #q201_act djzc191.tmp matches 23 run function djzc191:game/lib_qbu201_hand_op {handler:"toggle_stock_hand"}
execute if score #q201_act djzc191.tmp matches 24 run function djzc191:game/lib_qbu201_hand_op {handler:"toggle_bipod_hand"}
execute if score #q201_act djzc191.tmp matches 25 run function djzc191:game/lib_qbu201_hand_op {handler:"toggle_chamber_hand"}

# 复合应用 1$(sf201)$(z201): 10100..10950 (sf=0, z=100..950) / 11100..11950 (sf=1, z=100..950) / 101000..101500 (sf=0, z=1000..1500) / 111000..111500 (sf=1, z=1000..1500)
scoreboard players set #q201_apply_ok djzc191.tmp 0
scoreboard players set #q201_new_sf djzc191.tmp -1
execute if score #q201_act djzc191.tmp matches 10100..10950 run scoreboard players set #q201_new_sf djzc191.tmp 0
execute if score #q201_act djzc191.tmp matches 10100..10950 run scoreboard players remove #q201_act djzc191.tmp 10000
execute if score #q201_act djzc191.tmp matches 11100..11950 run scoreboard players set #q201_new_sf djzc191.tmp 1
execute if score #q201_act djzc191.tmp matches 11100..11950 run scoreboard players remove #q201_act djzc191.tmp 11000
execute if score #q201_act djzc191.tmp matches 101000..101500 run scoreboard players set #q201_new_sf djzc191.tmp 0
execute if score #q201_act djzc191.tmp matches 101000..101500 run scoreboard players remove #q201_act djzc191.tmp 100000
execute if score #q201_act djzc191.tmp matches 111000..111500 run scoreboard players set #q201_new_sf djzc191.tmp 1
execute if score #q201_act djzc191.tmp matches 111000..111500 run scoreboard players remove #q201_act djzc191.tmp 110000

# 应用连续表尺归零 (100..1500m) + 快慢机保险状态
execute if score #q201_act djzc191.tmp matches 100..1500 run function djzc191:game/lib_weapon_resolve_hand
execute if score #q201_act djzc191.tmp matches 100..1500 if data storage djzc191:q201_hand slot run data modify storage djzc191:q201_z_args slot set from storage djzc191:q201_hand slot
execute if score #q201_act djzc191.tmp matches 100..1500 if data storage djzc191:q201_hand slot run data modify storage djzc191:q201_z_args nbt_path set from storage djzc191:q201_hand nbt_path
execute if score #q201_act djzc191.tmp matches 100..1500 if data storage djzc191:q201_hand slot store result storage djzc191:q201_z_args z_val int 1 run scoreboard players get #q201_act djzc191.tmp
execute if score #q201_act djzc191.tmp matches 100..1500 if data storage djzc191:q201_hand slot run function djzc191:game/lib_qbu201_set_zero_m_macro with storage djzc191:q201_z_args
execute if score #q201_new_sf djzc191.tmp matches 0..1 if data storage djzc191:q201_hand slot run function djzc191:game/lib_qbu201_set_safety_macro with storage djzc191:q201_hand
execute if score #q201_act djzc191.tmp matches 100..1500 at @s run playsound djzc191:weapon.qbu201.zero_click player @s ~ ~ ~ 0.8 1.0
execute if score #q201_act djzc191.tmp matches 100..1500 run scoreboard players set @s djzc191.hud_cd 40
execute if score #q201_act djzc191.tmp matches 100..1500 run advancement grant @s only djzc191:range_check_zero
# 枪匠台膛内布尔开关（25）：动作启动或拦截提示后刷新枪匠台界面
execute if score #q201_act djzc191.tmp matches 25 run function djzc191:dialog/qbu201_gunsmith_router
