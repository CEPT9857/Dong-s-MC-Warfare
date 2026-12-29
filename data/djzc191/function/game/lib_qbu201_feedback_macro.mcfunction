# QBU-201枪匠台反馈宏入口（通用实现见 game/lib_weapon_feedback_macro）
$data modify storage djzc191:macro set value {context:"djzc191:q201_ui",text:"$(text)",key:"$(key)",color:"$(color)"}
function djzc191:game/lib_weapon_feedback_macro with storage djzc191:macro
