# QBU-201 12.7×108mm 栓动反器材狙击开火管线（主手/副手通用 + 无弹匣拦截 + 连续归零29档仰角查表）
scoreboard players set @s djzc191.hud_cd 55
execute if score @s djzc191.q201_rel matches 1.. run return 0
execute if score @s djzc191.q201_bolt matches 1.. at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.65 1.0
execute if score @s djzc191.q201_bolt matches 1.. run return 0

# 保险拦截（新发 QBU-201 默认保险开启）
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.75 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run scoreboard players set @s djzc191.warn_cd 35
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run title @s actionbar {"translate":"djzc191.hud.safety_on","fallback":"保险已锁[%1$s]","color":"gray","bold":true,"with":[$(fm_comp)]}
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run return 0

# 枪托折叠挡栓拦截：上一发已击发但枪栓被折叠的枪托挡住，展开枪托后方可拉栓退壳上膛
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] if score @s djzc191.q201_unbolted matches 1 at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.85 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] if score @s djzc191.q201_unbolted matches 1 run scoreboard players set @s djzc191.warn_cd 40
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] if score @s djzc191.q201_unbolted matches 1 run title @s actionbar {"translate":"djzc191.hud.bolt_stock_blocked","fallback":"枪栓被折叠的枪托挡住了","color":"red","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] if score @s djzc191.q201_unbolted matches 1 run advancement grant @s only djzc191:folded_bolt_blocked
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] if score @s djzc191.q201_unbolted matches 1 run return 0

# 无弹匣拦截（已上膛时允许击发膛内最后1发；创造模式同样需要弹匣）
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.85 0.9
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run scoreboard players set @s djzc191.warn_cd 40
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run title @s actionbar {"translate":"djzc191.hud.no_mag_127","fallback":"未装填12.7mm弹匣！","color":"red","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run return 0

# 未上膛：开火键即拉栓上膛（栓动节奏，上膛完成不自动接发）；弹匣无弹时沿用空仓自动换弹
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches ..0 at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.85 0.9
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches ..0 run function djzc191:game/lib_qbu201_start_reload
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches ..0 run return 0
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run function djzc191:game/lib_qbu201_start_chamber_hand with storage djzc191:q201_hand
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run return 0

scoreboard players set @s djzc191.q201_ins 0

# 击发：膛内弹射出后枪膛转空并记为未上膛（随后的拉栓从弹匣取弹上膛；创造模式∞弹保持上膛且不扣弹）
execute unless entity @s[gamemode=creative] run function djzc191:game/lib_qbu201_set_chambered_off with storage djzc191:q201_hand

# 风味进度：裸导轨开火
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] if score @s djzc191.q201_rail_ads matches 1.. run advancement grant @s only djzc191:bare_rail_purist

# 12.7mm 后坐抬镜与待拉栓标记：击发后枪膛转空，不自动播放拉栓动画（改由开火键上膛时播放32帧拉栓）；若枪托已折叠则挡住枪栓，仅标记待拉栓
scoreboard players set #st_fold_now djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run scoreboard players set #st_fold_now djzc191.tmp 1
execute if score #st_fold_now djzc191.tmp matches 0 run scoreboard players set @s djzc191.q201_unbolted 0
execute if score #st_fold_now djzc191.tmp matches 1 run scoreboard players set @s djzc191.q201_unbolted 1
execute if score #st_fold_now djzc191.tmp matches 1 run scoreboard players set @s djzc191.warn_cd 40
execute if score #st_fold_now djzc191.tmp matches 1 run title @s actionbar {"translate":"djzc191.hud.bolt_stock_blocked","fallback":"枪栓被折叠的枪托挡住了","color":"red","bold":true}
execute if score #st_fold_now djzc191.tmp matches 1 run advancement grant @s only djzc191:folded_bolt_blocked
execute unless score @s djzc191.q201_scoping matches 1.. unless score @s djzc191.q201_rail_ads matches 1.. run rotate @s ~ ~0.45
execute unless score @s djzc191.q201_scoping matches 1.. unless score @s djzc191.q201_rail_ads matches 1.. run rotate @s ~ ~0.45
execute unless score @s djzc191.q201_scoping matches 1.. unless score @s djzc191.q201_rail_ads matches 1.. run rotate @s ~ ~0.45
execute unless score @s djzc191.q201_scoping matches 1.. unless score @s djzc191.q201_rail_ads matches 1.. run rotate @s ~ ~0.45

# 12.7mm 双室制退器重炮声效与侧向冲击波
execute at @s run playsound djzc191:weapon.qbu201.fire player @a ~ ~ ~ 1.35 1.0
execute at @s run playsound djzc191:weapon.qbu201.blast player @a ~ ~ ~ 0.85 1.0
execute at @s anchored eyes positioned ^0.0 ^-0.06 ^1.55 run particle minecraft:flame ~ ~ ~ 0.14 0.14 0.14 0.04 10 force @a
execute at @s anchored eyes positioned ^0.0 ^-0.06 ^1.55 run particle minecraft:campfire_cosy_smoke ~ ~ ~ 0.28 0.12 0.28 0.03 8 force @a
execute at @s anchored eyes positioned ^0.35 ^-0.06 ^1.55 run particle minecraft:poof ~ ~ ~ 0.15 0.08 0.15 0.08 6 force @a
execute at @s anchored eyes positioned ^-0.35 ^-0.06 ^1.55 run particle minecraft:poof ~ ~ ~ 0.15 0.08 0.15 0.08 6 force @a

# 装载注册表参数 + 归零仰角查表 (zero_m 100..1500m，50m 一档)
data modify storage djzc191:fire_req req set from storage djzc191:reg wpn.qbu201
data modify storage djzc191:fire_req req.wpn set from storage djzc191:reg wpn.qbu201.name
scoreboard players set #z_m djzc191.tmp 300
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:0b}] run scoreboard players set #z_m djzc191.tmp 100
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run scoreboard players set #z_m djzc191.tmp 600
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run scoreboard players set #z_m djzc191.tmp 1000
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:4b}] run scoreboard players set #z_m djzc191.tmp 1500
$execute store result score #z_m_raw djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".zero_m 1
execute if score #z_m_raw djzc191.tmp matches 100..1500 run scoreboard players operation #z_m djzc191.tmp = #z_m_raw djzc191.tmp

# 仰角查表（单位 0.0001°）：Mth.sin 查表把仰角量化为约 0.0055° 一档，每档取最接近视线的台阶区间中值
execute if score #z_m djzc191.tmp matches 100..124 run scoreboard players set #zp_tot djzc191.tmp 796
execute if score #z_m djzc191.tmp matches 125..174 run scoreboard players set #zp_tot djzc191.tmp 906
execute if score #z_m djzc191.tmp matches 175..224 run scoreboard players set #zp_tot djzc191.tmp 1071
execute if score #z_m djzc191.tmp matches 225..274 run scoreboard players set #zp_tot djzc191.tmp 1291
execute if score #z_m djzc191.tmp matches 275..324 run scoreboard players set #zp_tot djzc191.tmp 1566
execute if score #z_m djzc191.tmp matches 325..374 run scoreboard players set #zp_tot djzc191.tmp 1785
execute if score #z_m djzc191.tmp matches 375..424 run scoreboard players set #zp_tot djzc191.tmp 2060
execute if score #z_m djzc191.tmp matches 425..474 run scoreboard players set #zp_tot djzc191.tmp 2335
execute if score #z_m djzc191.tmp matches 475..524 run scoreboard players set #zp_tot djzc191.tmp 2664
execute if score #z_m djzc191.tmp matches 525..574 run scoreboard players set #zp_tot djzc191.tmp 2939
execute if score #z_m djzc191.tmp matches 575..624 run scoreboard players set #zp_tot djzc191.tmp 3268
execute if score #z_m djzc191.tmp matches 625..674 run scoreboard players set #zp_tot djzc191.tmp 3653
execute if score #z_m djzc191.tmp matches 675..724 run scoreboard players set #zp_tot djzc191.tmp 3983
execute if score #z_m djzc191.tmp matches 725..774 run scoreboard players set #zp_tot djzc191.tmp 4367
execute if score #z_m djzc191.tmp matches 775..824 run scoreboard players set #zp_tot djzc191.tmp 4752
execute if score #z_m djzc191.tmp matches 825..874 run scoreboard players set #zp_tot djzc191.tmp 5191
execute if score #z_m djzc191.tmp matches 875..924 run scoreboard players set #zp_tot djzc191.tmp 5576
execute if score #z_m djzc191.tmp matches 925..974 run scoreboard players set #zp_tot djzc191.tmp 6070
execute if score #z_m djzc191.tmp matches 975..1024 run scoreboard players set #zp_tot djzc191.tmp 6509
execute if score #z_m djzc191.tmp matches 1025..1074 run scoreboard players set #zp_tot djzc191.tmp 7004
execute if score #z_m djzc191.tmp matches 1075..1124 run scoreboard players set #zp_tot djzc191.tmp 7553
execute if score #z_m djzc191.tmp matches 1125..1174 run scoreboard players set #zp_tot djzc191.tmp 8047
execute if score #z_m djzc191.tmp matches 1175..1224 run scoreboard players set #zp_tot djzc191.tmp 8652
execute if score #z_m djzc191.tmp matches 1225..1274 run scoreboard players set #zp_tot djzc191.tmp 9201
execute if score #z_m djzc191.tmp matches 1275..1324 run scoreboard players set #zp_tot djzc191.tmp 9805
execute if score #z_m djzc191.tmp matches 1325..1374 run scoreboard players set #zp_tot djzc191.tmp 10464
execute if score #z_m djzc191.tmp matches 1375..1424 run scoreboard players set #zp_tot djzc191.tmp 11179
execute if score #z_m djzc191.tmp matches 1425..1474 run scoreboard players set #zp_tot djzc191.tmp 11838
execute if score #z_m djzc191.tmp matches 1475..1500 run scoreboard players set #zp_tot djzc191.tmp 12607
scoreboard players operation #zp_tot djzc191.tmp *= #cm1 djzc191.tmp
execute store result storage djzc191:fire_req req.zero_pitch float 0.0001 run scoreboard players get #zp_tot djzc191.tmp
function djzc191:game/lib_ballistics_spawn_round with storage djzc191:fire_req req

# 重型 12.7×108mm 反器材后坐力（卧姿趴下进一步降后坐，独立于掩体架枪与站姿）
scoreboard players set #braced djzc191.tmp 0
execute if score @s djzc191.q201_scoping matches 1.. run scoreboard players set #braced djzc191.tmp 1
execute if score @s djzc191.q201_rail_ads matches 1.. run scoreboard players set #braced djzc191.tmp 1
execute if predicate djzc191:input/key_sneak run scoreboard players set #braced djzc191.tmp 1
scoreboard players set #is_prone djzc191.tmp 0
execute if score @s djzc191.prone matches 1 run scoreboard players set #is_prone djzc191.tmp 1
scoreboard players set #is_mount djzc191.tmp 0
execute if score #is_prone djzc191.tmp matches 0 at @s positioned ^ ^0.9 ^1.0 unless block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run scoreboard players set #is_mount djzc191.tmp 1
scoreboard players set #st_fold djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run scoreboard players set #st_fold djzc191.tmp 1
scoreboard players set #bp_open djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run scoreboard players set #bp_open djzc191.tmp 1
# 1) 卧姿趴下（最低后坐档：两脚架展开 -0.7° / 折叠 -1.9° / 折托 -2.9°）
execute if score #is_prone djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 0 if score #bp_open djzc191.tmp matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.7",yaw:"0",tier:5}
execute if score #is_prone djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 0 if score #bp_open djzc191.tmp matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-1.9",yaw:"0",tier:5}
execute if score #is_prone djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-2.9",yaw:"0",tier:5}
# 2) 站/蹲掩体架枪（两脚架展开 -1.1° / 折叠 -2.4° / 折托 -3.6°）
execute if score #is_mount djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 0 if score #bp_open djzc191.tmp matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-1.1",yaw:"0",tier:5}
execute if score #is_mount djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 0 if score #bp_open djzc191.tmp matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-2.4",yaw:"0",tier:5}
execute if score #is_mount djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-3.6",yaw:"0",tier:5}
# 3) 常规站/蹲持握
execute if score #is_prone djzc191.tmp matches 0 if score #is_mount djzc191.tmp matches 0 if score #braced djzc191.tmp matches 0 if score #st_fold djzc191.tmp matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-6.8",yaw:"0",tier:4}
execute if score #is_prone djzc191.tmp matches 0 if score #is_mount djzc191.tmp matches 0 if score #braced djzc191.tmp matches 0 if score #st_fold djzc191.tmp matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-5.5",yaw:"0",tier:4}
execute if score #is_prone djzc191.tmp matches 0 if score #is_mount djzc191.tmp matches 0 if score #braced djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-4.2",yaw:"0",tier:5}
execute if score #is_prone djzc191.tmp matches 0 if score #is_mount djzc191.tmp matches 0 if score #braced djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 0 if score #bp_open djzc191.tmp matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-2.4",yaw:"0",tier:5}
execute if score #is_prone djzc191.tmp matches 0 if score #is_mount djzc191.tmp matches 0 if score #braced djzc191.tmp matches 1 if score #st_fold djzc191.tmp matches 0 if score #bp_open djzc191.tmp matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-3.2",yaw:"0",tier:5}

# 成就：左右手双持 QBZ-191 与 QBU-201 开火
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run advancement grant @s only djzc191:dual_wield_fire
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_gun:1b}] run advancement grant @s only djzc191:dual_wield_fire
