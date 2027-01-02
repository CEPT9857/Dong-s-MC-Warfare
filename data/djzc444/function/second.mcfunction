#每秒执行一次的命令
kill @e[type=minecraft:item,tag=]
#清理没有tag的掉落物，兼顾防止互换装备的游戏机制和数据包开发的客观需要

#把标准分秒塞进命令存储，供对话框与剩余时间 BossBar 标题调用
function djzc444:game/time_display

#机场补给系统
execute as @a run function djzc444:points/airport_x with storage djzc:map airport_ct
execute as @a run function djzc444:points/airport_x with storage djzc:map airport_t

function djzc444:game/lib_armor_sync
#护甲纹饰按队伍同步，每秒兜底一次
#换队 / 发装备 / 切和谐模式时会主动请求一次，这里防的是漏调和手动给的白板

#化学防护：按“非头部”规则兜底，头槽以外的面具每秒统一回单独模型
#头槽由 _mask/_full 用 item replace 管，item modify 刷不动身上正在穿的渲染
execute as @a run function djzc444:game/lib_chemical_protection_mask_items

#自动修复展示框
function djzc444:game/lib_item_frame_fix with storage djzc:map c1
function djzc444:game/lib_item_frame_fix with storage djzc:map c2
function djzc444:game/lib_item_frame_fix with storage djzc:map c3
function djzc444:game/lib_item_frame_fix with storage djzc:map d1
function djzc444:game/lib_item_frame_fix with storage djzc:map d2
function djzc444:game/lib_item_frame_fix with storage djzc:map d3

#防止时间条被按掉
execute if score game djzc.gameflow matches 1 run bossbar set djzc_game:time visible true

#分数制：有效战区圈内攻防双方每秒得分
execute if score game djzc.gameflow matches 1 unless score map djzc.map matches 101..200 if score A djzc.gameflow matches 0 run function djzc444:score/occupy with storage djzc:map a_point
execute if score game djzc.gameflow matches 1 unless score map djzc.map matches 101..200 if score B djzc.gameflow matches 0 run function djzc444:score/occupy with storage djzc:map b_point
execute if score game djzc.gameflow matches 1 unless score map djzc.map matches 101..200 if score C djzc.gameflow matches 1 run function djzc444:score/occupy with storage djzc:map c_point
execute if score game djzc.gameflow matches 1 unless score map djzc.map matches 101..200 if score D djzc.gameflow matches 1 run function djzc444:score/occupy with storage djzc:map d_point

#djzc888的second
function djzc888:second

function #djzc999:on_second
#运行一些其他该运行的函数