#重置聚合结果
data modify storage djzc:api op_body_api set value ""
data modify storage djzc:api op_label_api set value ""
data modify storage djzc:api userbook_body_api set value ""
data modify storage djzc:api userbook_label_api set value ""
data modify storage djzc:api tp_system_body_api set value ""
data modify storage djzc:api tp_system_label_api set value ""
data modify storage djzc:api map_selection_body_api set value ""
data modify storage djzc:api map_selection_label_api set value ""
data modify storage djzc:api type_choose_body_api set value ""
data modify storage djzc:api type_choose_label_api set value ""
data modify storage djzc:api type_choose_status_bar_api set value ""
data modify storage djzc:api type_manage_body_api set value ""
data modify storage djzc:api type_manage_label_api set value ""
data modify storage djzc:api test_dummy_body_api set value ""
data modify storage djzc:api test_dummy_label_api set value ""
#重置宏临时键
data modify storage djzc:api name set value ""
data modify storage djzc:api frag_op_body_api set value ""
data modify storage djzc:api frag_op_label_api set value ""
data modify storage djzc:api frag_userbook_body_api set value ""
data modify storage djzc:api frag_userbook_label_api set value ""
data modify storage djzc:api frag_tp_system_body_api set value ""
data modify storage djzc:api frag_tp_system_label_api set value ""
data modify storage djzc:api frag_map_selection_body_api set value ""
data modify storage djzc:api frag_map_selection_label_api set value ""
data modify storage djzc:api frag_type_choose_body_api set value ""
data modify storage djzc:api frag_type_choose_label_api set value ""
data modify storage djzc:api frag_type_choose_status_bar_api set value ""
data modify storage djzc:api frag_type_manage_body_api set value ""
data modify storage djzc:api frag_type_manage_label_api set value ""
data modify storage djzc:api frag_test_dummy_body_api set value ""
data modify storage djzc:api frag_test_dummy_label_api set value ""
#复制Addon名单队列
data modify storage djzc:api _queue set value []
execute if data storage djzc:api addons run data modify storage djzc:api _queue set from storage djzc:api addons
#队列非空时开始递归聚合
execute if data storage djzc:api _queue[0] run function djzc999:api/build_pop