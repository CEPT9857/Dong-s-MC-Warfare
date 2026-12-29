$data modify storage djzc191:q201_ui toggle set value {slot:"$(slot)",flag:"bipod",modifier_on:"djzc191:q201_bipod_open",modifier_off:"djzc191:q201_bipod_fold",sound_on:"attach",pitch_on:"1.1",sound_off:"detach",pitch_off:"0.95"}
function djzc191:game/lib_qbu201_toggle_flag_macro with storage djzc191:q201_ui toggle
execute if score #tog_cur djzc191.tmp matches 0 run function djzc191:game/lib_qbu201_feedback_macro {text:"两脚架已展开：架枪瞄准/潜行时进一步降低后坐",key:"djzc191.ui.q201.fb.bipod_open",color:"green"}
execute if score #tog_cur djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_feedback_macro {text:"两脚架已折叠收拢",key:"djzc191.ui.q201.fb.bipod_fold",color:"#94A3B8"}
data modify storage djzc191:q201_ui keep_feedback set value 1b
function djzc191:dialog/qbu201_gunsmith_router
