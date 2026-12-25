# QBZ-191 真实外弹道开火入口（由 fire_single_round 调用，已放弃原版/直线玩具弹道）
# 直接调用基于 RK2 平方阻力 + 真实重力 + 分群系大气密度 + djzc555 分段射线的完整外弹道引擎
function djzc191:game/lib_ballistics_fire_round with storage djzc191:hand
