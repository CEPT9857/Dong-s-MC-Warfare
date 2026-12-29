# 打开QBZ-191枪匠改装台（极简标题 + 4语言本地化 + 创造模式快捷工具栏）
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
data modify storage djzc191:ui slot set from storage djzc191:hand slot
data modify storage djzc191:ui command_template set value "/trigger djzc191_apply set 1$(gas)$(fm)$(zero_m)"
execute unless data storage djzc191:ui keep_feedback run data modify storage djzc191:ui feedback_key set value "djzc191.ui.hint_default"
execute unless data storage djzc191:ui keep_feedback run data modify storage djzc191:ui feedback_text set value "点击两侧槽位切换配件 · 下方调节归零与火控"
execute unless data storage djzc191:ui keep_feedback run data modify storage djzc191:ui feedback_color set value "#94A3B8"
data remove storage djzc191:ui keep_feedback
function djzc191:game/lib_keybind_build_hud_strings
data modify storage djzc191:ui rel_comp set from storage djzc191:hud rel_comp
data modify storage djzc191:ui ext_comp set from storage djzc191:hud ext_comp
data modify storage djzc191:ui ins_comp set from storage djzc191:hud ins_comp
function djzc191:dialog/gunsmith_core with storage djzc191:ui
