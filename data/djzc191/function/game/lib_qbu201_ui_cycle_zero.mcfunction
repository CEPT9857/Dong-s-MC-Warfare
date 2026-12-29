function djzc191:game/lib_qbu201_hand_op {handler:"cycle_zero_hand"}
data modify storage djzc191:q201_ui feedback_text set value "✔ 瞄具表尺归零已标定更新"
data modify storage djzc191:q201_ui feedback_key set value "djzc191.ui.q201.fb.zero"
data modify storage djzc191:q201_ui feedback_color set value "green"
data modify storage djzc191:q201_ui keep_feedback set value 1b
function djzc191:dialog/qbu201_gunsmith_router
