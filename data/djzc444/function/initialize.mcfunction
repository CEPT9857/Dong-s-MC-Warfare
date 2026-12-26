function djzc444:option/boost
#启用boost

scoreboard players set debug djzc.option 0
#复位debug模式

scoreboard players add api djzc.option 0
#初始化扩展模式总开关（默认0=兼容模式）

scoreboard players add addon_init djzc.option 0
#初始化示例addon加载标记

scoreboard players set missile_mode djzc.option 1
#复位导弹制导模式（1=向量制导）

scoreboard players set track_type djzc.option 0
#复位导弹目标判定模式（0=Tag判定）

scoreboard players set ciallo_reply djzc.option 0
#复位Ciallo敌方回复模式（0=参数化0721得分法）

function djzc444:option/do_harmony
#复位和谐冬战

scoreboard players set jzb djzc.type 1
scoreboard players set jjs djzc.type 1
scoreboard players set fkb djzc.type 1
scoreboard players set ltjd djzc.type 1
scoreboard players set scj djzc.type 1
scoreboard players set yqb djzc.type 1
scoreboard players set ggne djzc.type 1
scoreboard players set bzb djzc.type 1
#复位兵种禁用系统

scoreboard players set preset djzc.type 1
#复位兵种预设

scoreboard players set 人手一把191 djzc.type 0
#复位人手一把191开关（默认关闭）

function djzc444:second
#运行一次second函数，输入初始数值

function djzc444:game/time_initialize
#运行一次时间初始化函数，输入初始数值

scoreboard players set map djzc.map 1
#设置初始地图为冬季战场

function djzc444:game/start
function djzc444:game/end_custom
function djzc444:game/music_stop
#启动一次游戏，然后关掉,输入必要参数

scoreboard objectives setdisplay below_name djzc.hp
#启动血量显示

data modify storage djzc:api type_choose_api set value "djzc999:api/noop"
data modify storage djzc:api type_manage_api set value "djzc999:api/noop"
data modify storage djzc:api op_api set value "djzc999:api/noop"
data modify storage djzc:api userbook_api set value "djzc999:api/noop"
data modify storage djzc:api tp_system_api set value "djzc999:api/noop"
data modify storage djzc:api map_selection_api set value "djzc999:api/noop"
data modify storage djzc:api test_dummy_api set value "djzc999:api/noop"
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
data modify storage djzc:api djzc191_body_api set value ""
data modify storage djzc:api djzc191_label_api set value ""
data modify storage djzc:api addons set value []
data modify storage djzc:api addon_slots set value {}
data modify storage djzc:api addon_registered set value {}
#初始化扩展接口槽位、多Addon注册表与分槽

tellraw @a {translate:"djzc.msg.initialize",fallback:"检测到该冬季战场副本首次启动，请按%1$s打开%2$s，或打开README.md阅读详细信息",color:green,"with":[{"keybind": "key.quickActions","color": "gold","bold": true},{"translate":"djzc.book_userbook","fallback":"冬战成员用书","color":"aqua","italic":true}]}

scoreboard players set initialize djzc.option 1
#退出初始化状态

function djzc191:game/lib_api_register
#重新注册191模拟器到冬季战场API（本体常驻，初始化会清空扩展接口分槽）