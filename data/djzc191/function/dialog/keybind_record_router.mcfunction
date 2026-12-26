function djzc191:game/lib_keybind_resolve_gun
execute unless data storage djzc191:kb_ui slot run return 0
scoreboard players operation @s djzc191.kb_rec_act = #rec_act djzc191.tmp
data modify storage djzc191:kb_rec gun_name set from storage djzc191:kb_ui def.name
execute if score #rec_act djzc191.tmp matches 1 run data modify storage djzc191:kb_rec act_name set value "换弹"
execute if score #rec_act djzc191.tmp matches 1 run data modify storage djzc191:kb_rec act_key set value "djzc191.ui.kb.act.reload"
execute if score #rec_act djzc191.tmp matches 2 run data modify storage djzc191:kb_rec act_name set value "检视"
execute if score #rec_act djzc191.tmp matches 2 run data modify storage djzc191:kb_rec act_key set value "djzc191.ui.kb.act.inspect"
execute if score #rec_act djzc191.tmp matches 3 run data modify storage djzc191:kb_rec act_name set value "改枪台"
execute if score #rec_act djzc191.tmp matches 3 run data modify storage djzc191:kb_rec act_key set value "djzc191.ui.kb.act.gunsmith"
execute if score #rec_act djzc191.tmp matches 4 run data modify storage djzc191:kb_rec act_name set from storage djzc191:kb_ui def.ext_short
execute if score #rec_act djzc191.tmp matches 4 run data modify storage djzc191:kb_rec act_key set from storage djzc191:kb_ui def.ext_short_key
execute if score #rec_act djzc191.tmp matches 5 run data modify storage djzc191:kb_rec act_name set from storage djzc191:kb_ui def.fm_short
execute if score #rec_act djzc191.tmp matches 5 run data modify storage djzc191:kb_rec act_key set from storage djzc191:kb_ui def.fm_short_key
data modify storage djzc191:kb_rec rec_fb set value ""
data modify storage djzc191:kb_rec rec_fb_key set value "djzc191.ui.kb.rec.empty"
data modify storage djzc191:kb_rec rec_fb_col set value "#94A3B8"
function djzc191:game/lib_keybind_record_load_mask with storage djzc191:kb_ui
function djzc191:dialog/keybind_record_core
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:kb_rec api_body set from storage djzc191:api_dialog body
data modify storage djzc191:kb_rec api_label set from storage djzc191:api_dialog label
function djzc191:dialog/keybind_record_dialog with storage djzc191:kb_rec
