# 刷新djzcAPI聚合结果并把djzc191对话框专用注入片段复制到djzc191:api_dialog（body/label）；仅扩展模式且宿主存在API存储时生效
data modify storage djzc191:api_dialog body set value ""
data modify storage djzc191:api_dialog label set value ""
execute if data storage djzc:api addons if score api djzc.option matches 1 run function djzc999:api/build
execute if data storage djzc:api addons if score api djzc.option matches 1 if data storage djzc:api djzc191_body_api run data modify storage djzc191:api_dialog body set from storage djzc:api djzc191_body_api
execute if data storage djzc:api addons if score api djzc.option matches 1 if data storage djzc:api djzc191_label_api run data modify storage djzc191:api_dialog label set from storage djzc:api djzc191_label_api
