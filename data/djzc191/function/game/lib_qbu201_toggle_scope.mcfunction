# QBU-201 三态瞄具循环：10×智能加热镜 (1b) -> QMK-171A 3×光镜 (2b) -> 裸导轨 (0b) -> 10×镜
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
function djzc191:game/lib_qbu201_toggle_scope_hand with storage djzc191:q201_hand
