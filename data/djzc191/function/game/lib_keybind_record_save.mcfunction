function djzc191:game/lib_keybind_resolve_gun
execute unless data storage djzc191:kb_ui slot run return 0
execute if score @s djzc191.kb_rec_mask matches ..0 run data modify storage djzc191:kb_rec rec_fb set value "请至少勾选1个按键后再写入枪身！"
execute if score @s djzc191.kb_rec_mask matches ..0 run data modify storage djzc191:kb_rec rec_fb_key set value "djzc191.ui.kb.rec.need_key"
execute if score @s djzc191.kb_rec_mask matches ..0 run data modify storage djzc191:kb_rec rec_fb_col set value "#F87171"
execute if score @s djzc191.kb_rec_mask matches ..0 at @s run playsound djzc191:ui.gunsmith.deny player @s ~ ~ ~ 0.7 1.0
execute if score @s djzc191.kb_rec_mask matches ..0 run function djzc191:dialog/keybind_record_core
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:kb_rec api_body set from storage djzc191:api_dialog body
data modify storage djzc191:kb_rec api_label set from storage djzc191:api_dialog label
execute if score @s djzc191.kb_rec_mask matches ..0 run return run function djzc191:dialog/keybind_record_dialog with storage djzc191:kb_rec
execute unless score @s djzc191.kb_rec_mask matches 1..127 run return 0

execute if score @s djzc191.kb_rec_act matches 1 run data modify storage djzc191:kb_ui field set value "kbm_rel"
execute if score @s djzc191.kb_rec_act matches 2 run data modify storage djzc191:kb_ui field set value "kbm_ins"
execute if score @s djzc191.kb_rec_act matches 3 run data modify storage djzc191:kb_ui field set value "kbm_gs"
execute if score @s djzc191.kb_rec_act matches 4 run data modify storage djzc191:kb_ui field set value "kbm_ext"
execute if score @s djzc191.kb_rec_act matches 5 run data modify storage djzc191:kb_ui field set value "kbm_fm"
execute store result storage djzc191:kb_ui val int 1 run scoreboard players get @s djzc191.kb_rec_mask
function djzc191:game/lib_keybind_write_mask_macro with storage djzc191:kb_ui
execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.8 1.15
advancement grant @s only djzc191:he_chenguang
# 统计 7 位掩码按键数量，>= 5 个键授予挑战进度 combo_master
scoreboard players operation #pm djzc191.tmp = @s djzc191.kb_rec_mask
scoreboard players set #pcnt djzc191.tmp 0
scoreboard players operation #pbit djzc191.tmp = #pm djzc191.tmp
scoreboard players operation #pbit djzc191.tmp %= #two djzc191.const
scoreboard players operation #pcnt djzc191.tmp += #pbit djzc191.tmp
scoreboard players operation #pm djzc191.tmp /= #two djzc191.const
scoreboard players operation #pbit djzc191.tmp = #pm djzc191.tmp
scoreboard players operation #pbit djzc191.tmp %= #two djzc191.const
scoreboard players operation #pcnt djzc191.tmp += #pbit djzc191.tmp
scoreboard players operation #pm djzc191.tmp /= #two djzc191.const
scoreboard players operation #pbit djzc191.tmp = #pm djzc191.tmp
scoreboard players operation #pbit djzc191.tmp %= #two djzc191.const
scoreboard players operation #pcnt djzc191.tmp += #pbit djzc191.tmp
scoreboard players operation #pm djzc191.tmp /= #two djzc191.const
scoreboard players operation #pbit djzc191.tmp = #pm djzc191.tmp
scoreboard players operation #pbit djzc191.tmp %= #two djzc191.const
scoreboard players operation #pcnt djzc191.tmp += #pbit djzc191.tmp
scoreboard players operation #pm djzc191.tmp /= #two djzc191.const
scoreboard players operation #pbit djzc191.tmp = #pm djzc191.tmp
scoreboard players operation #pbit djzc191.tmp %= #two djzc191.const
scoreboard players operation #pcnt djzc191.tmp += #pbit djzc191.tmp
scoreboard players operation #pm djzc191.tmp /= #two djzc191.const
scoreboard players operation #pbit djzc191.tmp = #pm djzc191.tmp
scoreboard players operation #pbit djzc191.tmp %= #two djzc191.const
scoreboard players operation #pcnt djzc191.tmp += #pbit djzc191.tmp
scoreboard players operation #pm djzc191.tmp /= #two djzc191.const
scoreboard players operation #pbit djzc191.tmp = #pm djzc191.tmp
scoreboard players operation #pbit djzc191.tmp %= #two djzc191.const
scoreboard players operation #pcnt djzc191.tmp += #pbit djzc191.tmp
scoreboard players operation #pm djzc191.tmp /= #two djzc191.const
execute if score #pcnt djzc191.tmp matches 5.. run advancement grant @s only djzc191:combo_master
function djzc191:game/lib_keybind_update_lore

function djzc191:dialog/keybind_router
