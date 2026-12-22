#冬季战场-陆战-随机兵种
$scoreboard players set jzb djzc.type $(jzb)
$scoreboard players set jjs djzc.type $(jjs)
$scoreboard players set fkb djzc.type $(fkb)
$scoreboard players set ltjd djzc.type $(ltjd)

$scoreboard players set scj djzc.type $(scj)
$scoreboard players set yqb djzc.type $(yqb)
$scoreboard players set ggne djzc.type $(ggne)
$scoreboard players set bzb djzc.type $(bzb)
#通过计分板操作，控制兵种开关
scoreboard players set 板载兵 djzc.type 1
scoreboard players set 航空兵 djzc.type 500
#通过计分板操作，控制板载兵次数限制与航空兵解锁所需分数阈值

scoreboard players set preset djzc.type 7
#通过计分板操作，控制预设

function djzc444:dialog/type_manage_router
#回到对话框