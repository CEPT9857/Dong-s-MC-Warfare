# 翻转单个输入键位 (入参 $(bit) = 1/2/4/8/16/32/64) 并立即刷新逐键录入对话框
scoreboard players operation #t_tmp djzc191.tmp = @s djzc191.kb_rec_mask
$scoreboard players set #t_div djzc191.tmp $(bit)
scoreboard players operation #t_tmp djzc191.tmp /= #t_div djzc191.tmp
scoreboard players operation #t_tmp djzc191.tmp %= #two djzc191.const
$execute if score #t_tmp djzc191.tmp matches 1 run scoreboard players remove @s djzc191.kb_rec_mask $(bit)
$execute if score #t_tmp djzc191.tmp matches 0 run scoreboard players add @s djzc191.kb_rec_mask $(bit)
execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.55 1.25
data modify storage djzc191:kb_rec rec_fb set value "已更新按键勾选，继续点选其他键或点「完成并写入枪身」"
data modify storage djzc191:kb_rec rec_fb_key set value "djzc191.ui.kb.rec.toggled"
data modify storage djzc191:kb_rec rec_fb_col set value "green"
function djzc191:dialog/keybind_record_core
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:kb_rec api_body set from storage djzc191:api_dialog body
data modify storage djzc191:kb_rec api_label set from storage djzc191:api_dialog label
function djzc191:dialog/keybind_record_dialog with storage djzc191:kb_rec
