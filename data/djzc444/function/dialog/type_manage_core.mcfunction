#传入兵种开关状态和字体颜色
execute store result storage djzc:type_manage jzb int 1 run scoreboard players get jzb djzc.type
execute if score jzb djzc.type matches 0 run data modify storage djzc:type_manage jzb_color set value "red"
execute if score jzb djzc.type matches 1 run data modify storage djzc:type_manage jzb_color set value "green"
#近战兵的参数
execute store result storage djzc:type_manage jjs int 1 run scoreboard players get jjs djzc.type
execute if score jjs djzc.type matches 0 run data modify storage djzc:type_manage jjs_color set value "red"
execute if score jjs djzc.type matches 1 run data modify storage djzc:type_manage jjs_color set value "green"
#狙击手的参数
execute store result storage djzc:type_manage fkb int 1 run scoreboard players get fkb djzc.type
execute if score fkb djzc.type matches 0 run data modify storage djzc:type_manage fkb_color set value "red"
execute if score fkb djzc.type matches 1 run data modify storage djzc:type_manage fkb_color set value "green"
#防空兵的参数
execute store result storage djzc:type_manage ltjd int 1 run scoreboard players get ltjd djzc.type
execute if score ltjd djzc.type matches 0 run data modify storage djzc:type_manage ltjd_color set value "red"
execute if score ltjd djzc.type matches 1 run data modify storage djzc:type_manage ltjd_color set value "green"
#航空兵的参数
execute store result storage djzc:type_manage scj int 1 run scoreboard players get scj djzc.type
execute if score scj djzc.type matches 0 run data modify storage djzc:type_manage scj_color set value "red"
execute if score scj djzc.type matches 1 run data modify storage djzc:type_manage scj_color set value "green"
#三叉戟兵的参数
execute store result storage djzc:type_manage yqb int 1 run scoreboard players get yqb djzc.type
execute if score yqb djzc.type matches 0 run data modify storage djzc:type_manage yqb_color set value "red"
execute if score yqb djzc.type matches 1 run data modify storage djzc:type_manage yqb_color set value "green"
#游骑兵的参数
execute store result storage djzc:type_manage ggne int 1 run scoreboard players get ggne djzc.type
execute if score ggne djzc.type matches 0 run data modify storage djzc:type_manage ggne_color set value "red"
execute if score ggne djzc.type matches 1 run data modify storage djzc:type_manage ggne_color set value "green"
#干员·冈格尼尔的参数
execute store result storage djzc:type_manage bzb int 1 run scoreboard players get bzb djzc.type
execute if score bzb djzc.type matches 0 run data modify storage djzc:type_manage bzb_color set value "red"
execute if score bzb djzc.type matches 1 run data modify storage djzc:type_manage bzb_color set value "green"
#板载兵的参数
#传入两个数值滑块的初始分数
execute store result storage djzc:type_manage bzb_limit_ini int 1 run scoreboard players get 板载兵 djzc.type
execute store result storage djzc:type_manage hkb_limit_ini int 1 run scoreboard players get 航空兵 djzc.type
#人手一把191开关参数
execute store result storage djzc:type_manage always_191 int 1 run scoreboard players get 人手一把191 djzc.type
execute if score 人手一把191 djzc.type matches 0 run data modify storage djzc:type_manage always_191_color set value "red"
execute if score 人手一把191 djzc.type matches 1 run data modify storage djzc:type_manage always_191_color set value "green"
execute if score 人手一把191 djzc.type matches 0 run data modify storage djzc:type_manage always_191_ini set value false
execute if score 人手一把191 djzc.type matches 1 run data modify storage djzc:type_manage always_191_ini set value true

#处理布尔值控件是否初始勾选
# 近战兵
execute if score jzb djzc.type matches 0 run data modify storage djzc:type_manage jzb_ini set value false
execute if score jzb djzc.type matches 1 run data modify storage djzc:type_manage jzb_ini set value true
# 狙击手
execute if score jjs djzc.type matches 0 run data modify storage djzc:type_manage jjs_ini set value false
execute if score jjs djzc.type matches 1 run data modify storage djzc:type_manage jjs_ini set value true
# 防空兵
execute if score fkb djzc.type matches 0 run data modify storage djzc:type_manage fkb_ini set value false
execute if score fkb djzc.type matches 1 run data modify storage djzc:type_manage fkb_ini set value true
# 航空兵
execute if score ltjd djzc.type matches 0 run data modify storage djzc:type_manage ltjd_ini set value false
execute if score ltjd djzc.type matches 1 run data modify storage djzc:type_manage ltjd_ini set value true
# 三叉戟兵
execute if score scj djzc.type matches 0 run data modify storage djzc:type_manage scj_ini set value false
execute if score scj djzc.type matches 1 run data modify storage djzc:type_manage scj_ini set value true
# 游骑兵
execute if score yqb djzc.type matches 0 run data modify storage djzc:type_manage yqb_ini set value false
execute if score yqb djzc.type matches 1 run data modify storage djzc:type_manage yqb_ini set value true
# 干员·冈格尼尔
execute if score ggne djzc.type matches 0 run data modify storage djzc:type_manage ggne_ini set value false
execute if score ggne djzc.type matches 1 run data modify storage djzc:type_manage ggne_ini set value true
# 板载兵
execute if score bzb djzc.type matches 0 run data modify storage djzc:type_manage bzb_ini set value false
execute if score bzb djzc.type matches 1 run data modify storage djzc:type_manage bzb_ini set value true

#处理预设值记忆
#预设1
execute unless score preset djzc.type matches 1 run data modify storage djzc:type_manage preset1 set value false
execute if score preset djzc.type matches 1 run data modify storage djzc:type_manage preset1 set value true
#预设2
execute unless score preset djzc.type matches 2 run data modify storage djzc:type_manage preset2 set value false
execute if score preset djzc.type matches 2 run data modify storage djzc:type_manage preset2 set value true
#预设3
execute unless score preset djzc.type matches 3 run data modify storage djzc:type_manage preset3 set value false
execute if score preset djzc.type matches 3 run data modify storage djzc:type_manage preset3 set value true
#预设4
execute unless score preset djzc.type matches 4 run data modify storage djzc:type_manage preset4 set value false
execute if score preset djzc.type matches 4 run data modify storage djzc:type_manage preset4 set value true
#预设5
execute unless score preset djzc.type matches 5 run data modify storage djzc:type_manage preset5 set value false
execute if score preset djzc.type matches 5 run data modify storage djzc:type_manage preset5 set value true
#预设6
execute unless score preset djzc.type matches 6 run data modify storage djzc:type_manage preset6 set value false
execute if score preset djzc.type matches 6 run data modify storage djzc:type_manage preset6 set value true
#预设7
execute unless score preset djzc.type matches 7 run data modify storage djzc:type_manage preset7 set value false
execute if score preset djzc.type matches 7 run data modify storage djzc:type_manage preset7 set value true
#预设8
execute unless score preset djzc.type matches 8 run data modify storage djzc:type_manage preset8 set value false
execute if score preset djzc.type matches 8 run data modify storage djzc:type_manage preset8 set value true

data modify storage djzc:type_manage template_preset set value 'function djzc444:type/manage/preset$(preset)'
#动态指令模板作为参数，传入对话框中

data modify storage djzc:type_manage template_confirm set value 'function djzc444:type/manage/main {type_jzb: $(type_jzb),type_jjs: $(type_jjs),type_fkb: $(type_fkb),type_ltjd: $(type_ltjd),type_scj: $(type_scj),type_yqb: $(type_yqb),type_ggne: $(type_ggne),type_bzb: $(type_bzb),type_bzb_limit: $(type_bzb_limit),type_hkb_limit: $(type_hkb_limit),always_191: $(always_191)}'
#动态指令模板作为参数，传入对话框中

execute if score api djzc.option matches 1 run function djzc999:api/build
#聚合多Addon注入片段
#准备type_manage_body_api片段：api=1时从djzc:api读取，否则用空串（不注入）
data modify storage djzc:type_manage type_manage_body_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api type_manage_body_api run data modify storage djzc:type_manage type_manage_body_api set from storage djzc:api type_manage_body_api

#准备type_manage_label_api片段：api=1时从djzc:api读取，否则用空串（不注入）
data modify storage djzc:type_manage type_manage_label_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api type_manage_label_api run data modify storage djzc:type_manage type_manage_label_api set from storage djzc:api type_manage_label_api

#为对话框塞入参数
function djzc444:dialog/type_manage_dialog with storage djzc:type_manage