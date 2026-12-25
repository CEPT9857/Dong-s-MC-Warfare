execute unless data storage djzc191:kb_ui {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:kb_ui {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
scoreboard players set @s djzc191.kb_rec_mask 0
$execute if score @s djzc191.kb_rec_act matches 1 store result score @s djzc191.kb_rec_mask run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_rel 1
$execute if score @s djzc191.kb_rec_act matches 2 store result score @s djzc191.kb_rec_mask run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ins 1
$execute if score @s djzc191.kb_rec_act matches 3 store result score @s djzc191.kb_rec_mask run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_gs 1
$execute if score @s djzc191.kb_rec_act matches 4 store result score @s djzc191.kb_rec_mask run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_ext 1
$execute if score @s djzc191.kb_rec_act matches 5 store result score @s djzc191.kb_rec_mask run data get entity @s $(nbt_path).components."minecraft:custom_data".kbm_fm 1
execute if score @s djzc191.kb_rec_mask matches 0 if score @s djzc191.kb_rec_act matches 1 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_rel_default
execute if score @s djzc191.kb_rec_mask matches 0 if score @s djzc191.kb_rec_act matches 2 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_ins_default
execute if score @s djzc191.kb_rec_mask matches 0 if score @s djzc191.kb_rec_act matches 3 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_gs_default
execute if score @s djzc191.kb_rec_mask matches 0 if score @s djzc191.kb_rec_act matches 4 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_ext_default
execute if score @s djzc191.kb_rec_mask matches 0 if score @s djzc191.kb_rec_act matches 5 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_fm_default
