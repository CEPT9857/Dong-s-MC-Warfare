# 读取当前持枪（storage djzc191:kb_ui 上下文，须先 resolve_gun）5 组自定义键位掩码（含快慢机）到 #m_rel/#m_ins/#m_gs/#m_ext
# 槽位未设置 kbm_* 时回退注册表出厂默认位图（djzc191:kb_ui def）
execute unless data storage djzc191:kb_ui {nbt_path:"SelectedItem"} unless data storage djzc191:kb_ui {nbt_path:"equipment.offhand"} run return 0
scoreboard players set #tmp_m djzc191.tmp 0
execute store result score #m_rel djzc191.tmp run data get storage djzc191:kb_ui def.kbm_rel_default
execute store result score #m_ins djzc191.tmp run data get storage djzc191:kb_ui def.kbm_ins_default
execute store result score #m_gs djzc191.tmp run data get storage djzc191:kb_ui def.kbm_gs_default
execute store result score #m_ext djzc191.tmp run data get storage djzc191:kb_ui def.kbm_ext_default
$execute if data entity @s $(nbt_path).components."minecraft:custom_data".kbm_rel store result score #tmp_m djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_rel 1
execute if score #tmp_m djzc191.tmp matches 1.. run scoreboard players operation #m_rel djzc191.tmp = #tmp_m djzc191.tmp
scoreboard players set #tmp_m djzc191.tmp 0
$execute if data entity @s $(nbt_path).components."minecraft:custom_data".kbm_ins store result score #tmp_m djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ins 1
execute if score #tmp_m djzc191.tmp matches 1.. run scoreboard players operation #m_ins djzc191.tmp = #tmp_m djzc191.tmp
scoreboard players set #tmp_m djzc191.tmp 0
$execute if data entity @s $(nbt_path).components."minecraft:custom_data".kbm_gs store result score #tmp_m djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_gs 1
execute if score #tmp_m djzc191.tmp matches 1.. run scoreboard players operation #m_gs djzc191.tmp = #tmp_m djzc191.tmp
scoreboard players set #tmp_m djzc191.tmp 0
$execute if data entity @s $(nbt_path).components."minecraft:custom_data".kbm_ext store result score #tmp_m djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ext 1
execute if score #tmp_m djzc191.tmp matches 1.. run scoreboard players operation #m_ext djzc191.tmp = #tmp_m djzc191.tmp
execute store result score #m_fm djzc191.tmp run data get storage djzc191:kb_ui def.kbm_fm_default
scoreboard players set #tmp_m djzc191.tmp 0
$execute if data entity @s $(nbt_path).components."minecraft:custom_data".kbm_fm store result score #tmp_m djzc191.tmp run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_fm 1
execute if score #tmp_m djzc191.tmp matches 1.. run scoreboard players operation #m_fm djzc191.tmp = #tmp_m djzc191.tmp
