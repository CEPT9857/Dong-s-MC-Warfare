$data modify storage djzc191:q201_ui toggle set value {slot:"$(slot)",flag:"stock_fold",modifier_on:"djzc191:q201_stock_fold",modifier_off:"djzc191:q201_stock_open",sound_on:"detach",pitch_on:"0.9",sound_off:"attach",pitch_off:"1.15"}
function djzc191:game/lib_qbu201_toggle_flag_macro with storage djzc191:q201_ui toggle
execute if score #tog_cur djzc191.tmp matches 0 run function djzc191:game/lib_qbu201_feedback_macro {text:"枪托已折叠：移速提升+12%，但挡住拉机柄且后坐增大",key:"djzc191.ui.q201.fb.stock_fold",color:"#FBBF24"}
execute if score #tog_cur djzc191.tmp matches 1 run function djzc191:game/lib_qbu201_feedback_macro {text:"枪托已展开：恢复抵肩稳定与正常拉栓",key:"djzc191.ui.q201.fb.stock_open",color:"green"}
data modify storage djzc191:q201_ui keep_feedback set value 1b
# 展开枪托时若有待拉栓（击发后枪托挡住），立即自动拉栓退壳上膛；未挡栓时不改动上膛状态
scoreboard players operation #st_unb djzc191.tmp = @s djzc191.q201_unbolted
execute if score #tog_cur djzc191.tmp matches 1 if score #st_unb djzc191.tmp matches 1 run scoreboard players set @s djzc191.q201_unbolted 0
execute if score #tog_cur djzc191.tmp matches 1 if score #st_unb djzc191.tmp matches 1 if score @s djzc191.q201_bolt matches ..0 run scoreboard players set @s djzc191.ch_act 0
execute if score #tog_cur djzc191.tmp matches 1 if score #st_unb djzc191.tmp matches 1 if score @s djzc191.q201_bolt matches ..0 run scoreboard players set @s djzc191.q201_bolt 1
function djzc191:dialog/qbu201_gunsmith_router
