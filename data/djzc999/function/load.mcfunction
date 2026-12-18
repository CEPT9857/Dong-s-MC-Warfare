#提示用户启动成功
tellraw @a [{text:"[djzc999] ",color:"aqua"},{translate:"djzc.api.load",fallback:"冬季战场-API加载成功",color:"green"}]
execute if score debug djzc.option matches 1 run tellraw @a [{text:"[djzc999] ",color:"aqua"},{translate:"djzc.api.load_addon",fallback:"冬季战场-API示例Addon加载成功",color:"green"}]