# 通用单枪多键组合检测调度（7 个静态输入谓词 + 默认组合键回退）
execute unless data storage djzc191:kb_slot {gun_type:"191"} unless data storage djzc191:kb_slot {gun_type:"201"} run return 0
execute unless data storage djzc191:kb_slot {nbt_path:"SelectedItem"} unless data storage djzc191:kb_slot {nbt_path:"equipment.offhand"} run return 0
scoreboard players set #act_rel djzc191.tmp 0
scoreboard players set #act_ins djzc191.tmp 0
scoreboard players set #act_gs djzc191.tmp 0
scoreboard players set #act_ext djzc191.tmp 0
scoreboard players set #act_fm djzc191.tmp 0

# --- 1. 换弹 (kbm_rel, 默认 A+D=12) ---
scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_rel 1
execute if score #mask djzc191.tmp matches 0 if predicate djzc191:input/ad_reload unless score @s djzc191.ad_held matches 1 run scoreboard players set #act_rel djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run function djzc191:game/lib_core_eval_combo_mask
execute if score #mask djzc191.tmp matches 1.. if score #combo_hit djzc191.tmp matches 1 unless score @s djzc191.kb_e_rel matches 1 run scoreboard players set #act_rel djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run scoreboard players operation @s djzc191.kb_e_rel = #combo_hit djzc191.tmp

# --- 2. 检视 (kbm_ins, 默认 Shift+W+A+D=45) ---
scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ins 1
execute if score #mask djzc191.tmp matches 0 if predicate djzc191:input/awd_inspect unless score @s djzc191.ad_held matches 1 run scoreboard players set #act_ins djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run function djzc191:game/lib_core_eval_combo_mask
execute if score #mask djzc191.tmp matches 1.. if score #combo_hit djzc191.tmp matches 1 unless score @s djzc191.kb_e_ins matches 1 run scoreboard players set #act_ins djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run scoreboard players operation @s djzc191.kb_e_ins = #combo_hit djzc191.tmp

# --- 3. 改装台 (kbm_gs, 默认 Shift+A+D=44) ---
scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_gs 1
execute if score #mask djzc191.tmp matches 0 if predicate djzc191:input/ad_gunsmith unless score @s djzc191.ad_held matches 1 run scoreboard players set #act_gs djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run function djzc191:game/lib_core_eval_combo_mask
execute if score #mask djzc191.tmp matches 1.. if score #combo_hit djzc191.tmp matches 1 unless score @s djzc191.kb_e_gs matches 1 run scoreboard players set #act_gs djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run scoreboard players operation @s djzc191.kb_e_gs = #combo_hit djzc191.tmp

# --- 4. 专属动作 (kbm_ext: 191=快慢机 / 201=10×镜内击发) ---
scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ext 1
$execute if score #mask djzc191.tmp matches 0 run function djzc191:game/lib_keybind_default_extra_$(gun_type)
execute if score #mask djzc191.tmp matches 1.. run function djzc191:game/lib_core_eval_combo_mask
execute if score #mask djzc191.tmp matches 1.. if score #combo_hit djzc191.tmp matches 1 unless score @s djzc191.kb_e_ext matches 1 run scoreboard players set #act_ext djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run scoreboard players operation @s djzc191.kb_e_ext = #combo_hit djzc191.tmp

# --- 5. 快慢机 (kbm_fm: 201 保险切换；191 无独立键位，由专属动作 kbm_ext 承担) ---
scoreboard players set #mask djzc191.tmp 0
$execute store result score #mask djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_fm 1
$execute if score #mask djzc191.tmp matches 0 run function djzc191:game/lib_keybind_default_fm_$(gun_type)
execute if score #mask djzc191.tmp matches 1.. run function djzc191:game/lib_core_eval_combo_mask
execute if score #mask djzc191.tmp matches 1.. if score #combo_hit djzc191.tmp matches 1 unless score @s djzc191.kb_e_fm matches 1 run scoreboard players set #act_fm djzc191.tmp 1
execute if score #mask djzc191.tmp matches 1.. run scoreboard players operation @s djzc191.kb_e_fm = #combo_hit djzc191.tmp
