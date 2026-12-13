#单次雷枪发射（由 consume_item 成就 djzc444:tool/rocket_ltjd 触发）
#@s = 消耗雷枪的玩家
#数量机制：物品消耗由 consumable 处理，无需扣除耐久

#执行射线检测并在落点引爆
function djzc444:game/lib_rocket_fire

#撤销成就，允许下一次发射
advancement revoke @s only djzc444:tool/rocket_ltjd
