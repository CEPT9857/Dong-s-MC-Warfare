scoreboard players set @s djzc191.kb_rec_mask 0
execute at @s run playsound djzc191:ui.gunsmith.detach player @s ~ ~ ~ 0.6 1.1
data modify storage djzc191:kb_rec rec_fb set value "已清空，请依次点击上方按键录入组合键"
data modify storage djzc191:kb_rec rec_fb_key set value "djzc191.ui.kb.rec.cleared"
data modify storage djzc191:kb_rec rec_fb_col set value "#94A3B8"
function djzc191:dialog/keybind_record_core
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:kb_rec api_body set from storage djzc191:api_dialog body
data modify storage djzc191:kb_rec api_label set from storage djzc191:api_dialog label
function djzc191:dialog/keybind_record_dialog with storage djzc191:kb_rec
