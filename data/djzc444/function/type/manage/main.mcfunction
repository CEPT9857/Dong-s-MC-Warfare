#控件控制模式
$scoreboard players set jzb djzc.type $(type_jzb)
$scoreboard players set jjs djzc.type $(type_jjs)
$scoreboard players set fkb djzc.type $(type_fkb)
$scoreboard players set ltjd djzc.type $(type_ltjd)

$scoreboard players set scj djzc.type $(type_scj)
$scoreboard players set yqb djzc.type $(type_yqb)
$scoreboard players set ggne djzc.type $(type_ggne)
$scoreboard players set bzb djzc.type $(type_bzb)
#根据布尔值控件参数，控制兵种开关

$scoreboard players set 板载兵 djzc.type $(type_bzb_limit)
$scoreboard players set 航空兵 djzc.type $(type_hkb_limit)
#根据数值滑块控件参数，控制板载兵次数限制与航空兵解锁所需的分数阈值

$scoreboard players set 人手一把191 djzc.type $(always_191)
#人手一把191开关：所有兵种发完装备后通过生命周期钩子追加一套QBZ-191全套