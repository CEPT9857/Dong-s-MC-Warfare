$data modify storage djzc191:q201_ui toggle set value {slot:"$(slot)",flag:"safety",modifier_on:"djzc191:q201_safety_on",modifier_off:"djzc191:q201_safety_off",sound_on:"detach",pitch_on:"0.95",sound_off:"attach",pitch_off:"1.35"}
function djzc191:game/lib_qbu201_toggle_flag_macro with storage djzc191:q201_ui toggle
execute if score #tog_cur djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_feedback_macro {text:"已解除保险：拨杆切换至击发位",key:"djzc191.ui.q201.fb.safety_off",color:"green"}
execute if score #tog_cur djzc191.tmp matches 0 run function djzc191:game/lib_qbu201_feedback_macro {text:"已开启保险：拨杆锁定在保险位",key:"djzc191.ui.q201.fb.safety_on",color:"#F87171"}
data modify storage djzc191:q201_ui keep_feedback set value 1b
function djzc191:dialog/qbu201_gunsmith_router
