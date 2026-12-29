# QBU-201主副手通用操作入口（通用实现见 game/lib_weapon_hand_op_macro）
$data modify storage djzc191:macro set value {context:"djzc191:q201_hand",prefix:"lib_qbu201",handler:"$(handler)"}
function djzc191:game/lib_weapon_hand_op_macro with storage djzc191:macro
