# QBU-201 枪匠台快慢机应用（with storage djzc191:q201_hand；#q201_new_sf 0=保险 1=击发）
$execute if score #q201_new_sf djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:q201_safety_off
$execute if score #q201_new_sf djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:q201_safety_on
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
