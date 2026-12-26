#提示用户启动成功
tellraw @a [{text:"[djzc999] ",color:"aqua"},{translate:"djzc.api.load",fallback:"冬季战场-API加载成功",color:"green"}]
execute if score debug djzc.option matches 1 run tellraw @a [{text:"[djzc999] ",color:"aqua"},{translate:"djzc.api.load_addon",fallback:"冬季战场-API示例Addon加载成功",color:"green"}]

# 旧存档兼容：示例Addon已启用但缺少djzc191对话框分槽时按op分槽补齐
execute if data storage djzc:api addon_registered.djzc999 unless data storage djzc:api addon_slots.djzc999.djzc191_body_api if data storage djzc:api addon_slots.djzc999.op_body_api run data modify storage djzc:api addon_slots.djzc999.djzc191_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
execute if data storage djzc:api addon_registered.djzc999 unless data storage djzc:api addon_slots.djzc999.djzc191_label_api if data storage djzc:api addon_slots.djzc999.op_label_api run data modify storage djzc:api addon_slots.djzc999.djzc191_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
