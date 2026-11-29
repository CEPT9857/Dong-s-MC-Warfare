#由各个地图的unique系列函数引用，陆军单位在界外自动提示+扣血
tellraw @s {"translate":"djzc.msg.tutorial.area_locked","fallback":"前面的区域，占点以后再来探索吧！","color":"yellow"}
damage @s 20