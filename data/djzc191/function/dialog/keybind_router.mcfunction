function djzc191:game/lib_keybind_resolve_gun
execute unless data storage djzc191:kb_ui slot run return 0
data modify storage djzc191:kb_ui gun_name set from storage djzc191:kb_ui def.name
data modify storage djzc191:kb_ui ext_short set from storage djzc191:kb_ui def.ext_short
data modify storage djzc191:kb_ui ext_key set from storage djzc191:kb_ui def.ext_short_key
data modify storage djzc191:kb_ui fm_short set from storage djzc191:kb_ui def.fm_short
data modify storage djzc191:kb_ui fm_key set from storage djzc191:kb_ui def.fm_short_key
function djzc191:game/lib_keybind_open_read_masks with storage djzc191:kb_ui
function djzc191:dialog/keybind_build
function djzc191:dialog/keybind_core with storage djzc191:kb_ui def
