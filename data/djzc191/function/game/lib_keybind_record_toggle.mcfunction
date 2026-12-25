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
data modify storage djzc191:kb_rec rec_fb_col set value "#34D399"
function djzc191:game/lib_keybind_record_prepare
function djzc191:game/lib_keybind_record_show_macro with storage djzc191:kb_rec
