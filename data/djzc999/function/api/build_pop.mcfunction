#取当前Addon名并出队
data modify storage djzc:api name set from storage djzc:api _queue[0]
data remove storage djzc:api _queue[0]
#清空分槽临时值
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
data modify storage djzc:api frag_djzc191_body_api set value ""
data modify storage djzc:api frag_djzc191_label_api set value ""
function djzc999:api/build_gather with storage djzc:api
function djzc999:api/build_one with storage djzc:api
#队列还有Addon则继续递归
execute if data storage djzc:api _queue[0] run function djzc999:api/build_pop