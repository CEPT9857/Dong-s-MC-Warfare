# QBU-201 归零循环（主副手通用：100m -> 300m -> 600m -> 1000m -> 1500m）
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
function djzc191:game/lib_qbu201_cycle_zero_hand with storage djzc191:q201_hand
