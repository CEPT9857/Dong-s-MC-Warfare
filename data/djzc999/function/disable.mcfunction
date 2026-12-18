data modify storage djzc:api type_choose_api set value "djzc999:api/noop"
#恢复默认占位路由

data remove storage djzc:api addon_slots.djzc999
#清空示例Addon的分槽片段

function djzc999:api/build
#刷新聚合结果