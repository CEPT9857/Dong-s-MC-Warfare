# 动态构建当前持枪的原生 keybind 文本组件到 storage djzc191:hud（同步至 Actionbar / 枪匠台 / 说明书）
function djzc191:game/lib_keybind_resolve_gun
execute if data storage djzc191:kb_ui slot run return run function djzc191:game/lib_keybind_build_hud_strings_macro with storage djzc191:kb_ui

# 未持枪时写入出厂默认键位组件
scoreboard players set #rm_mask djzc191.tmp 12
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud rel_comp set from storage djzc191:hud cur
scoreboard players set #rm_mask djzc191.tmp 45
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud ins_comp set from storage djzc191:hud cur
scoreboard players set #rm_mask djzc191.tmp 44
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud gs_comp set from storage djzc191:hud cur
scoreboard players set #rm_mask djzc191.tmp 46
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud ext_comp set from storage djzc191:hud cur
scoreboard players set #rm_mask djzc191.tmp 64
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud ext201_comp set from storage djzc191:hud cur
scoreboard players set #rm_mask djzc191.tmp 46
function djzc191:game/lib_keybind_render_mask
data modify storage djzc191:hud fm_comp set from storage djzc191:hud cur
data modify storage djzc191:hud fire_comp set value {keybind:"key.use",color:"#38BDF8",bold:1b}
data modify storage djzc191:hud ads_comp set value {keybind:"key.attack",color:"#38BDF8",bold:1b}
