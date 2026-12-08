#每秒执行一次的命令
kill @e[type=minecraft:item]
#清理掉落物

#把时间塞进命令存储，在对话框里可以调用
execute store result storage djzc:game minute int 1 run scoreboard players get 分 djzc.time
execute store result storage djzc:game second int 1 run scoreboard players get 秒 djzc.time
#时间的存储
execute store result storage djzc:type_manage minute int 1 run scoreboard players get 分 djzc.time
execute store result storage djzc:type_manage second int 1 run scoreboard players get 秒 djzc.time
#兵种管理系统的存储

#机场补给系统
execute as @a run function djzc444:points/airport_x with storage djzc:map airport_ct
execute as @a run function djzc444:points/airport_x with storage djzc:map airport_t

function djzc444:game/lib_armor_sync
#护甲纹饰按队伍同步，每秒兜底一次
#换队 / 发装备 / 切和谐模式时会主动请求一次，这里防的是漏调和手动给的白板

#自动修复展示框
function djzc444:game/lib_item_frame_fix with storage djzc:map c1
function djzc444:game/lib_item_frame_fix with storage djzc:map c2
function djzc444:game/lib_item_frame_fix with storage djzc:map c3
function djzc444:game/lib_item_frame_fix with storage djzc:map d1
function djzc444:game/lib_item_frame_fix with storage djzc:map d2
function djzc444:game/lib_item_frame_fix with storage djzc:map d3

#djzc888的second
function djzc888:second