advancement grant @s only djzc191:default_is_best
function djzc191:game/lib_keybind_resolve_gun
execute if score @s djzc191.kb_rec_act matches 1 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_rel_default
execute if score @s djzc191.kb_rec_act matches 2 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_ins_default
execute if score @s djzc191.kb_rec_act matches 3 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_gs_default
execute if score @s djzc191.kb_rec_act matches 4 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_ext_default
execute if score @s djzc191.kb_rec_act matches 5 store result score @s djzc191.kb_rec_mask run data get storage djzc191:kb_ui def.kbm_fm_default
execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.65 1.0
data modify storage djzc191:kb_rec rec_fb set value "已恢复该动作默认组合键，点击「完成并写入枪身」保存"
data modify storage djzc191:kb_rec rec_fb_key set value "djzc191.ui.kb.rec.default"
data modify storage djzc191:kb_rec rec_fb_col set value "#60A5FA"
function djzc191:dialog/keybind_record_core
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:kb_rec api_body set from storage djzc191:api_dialog body
data modify storage djzc191:kb_rec api_label set from storage djzc191:api_dialog label
function djzc191:dialog/keybind_record_dialog with storage djzc191:kb_rec
