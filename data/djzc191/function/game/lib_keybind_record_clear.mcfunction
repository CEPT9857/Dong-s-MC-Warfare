scoreboard players set @s djzc191.kb_rec_mask 0
execute at @s run playsound djzc191:ui.gunsmith.detach player @s ~ ~ ~ 0.6 1.1
data modify storage djzc191:kb_rec rec_fb set value "已清空，请依次点击上方按键录入组合键"
data modify storage djzc191:kb_rec rec_fb_key set value "djzc191.ui.kb.rec.cleared"
data modify storage djzc191:kb_rec rec_fb_col set value "#94A3B8"
function djzc191:game/lib_keybind_record_prepare
function djzc191:game/lib_keybind_record_show_macro with storage djzc191:kb_rec
