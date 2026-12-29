# 注册表武器遍历入口：按 reg.order 顺序逐个以注册条目为宏参数调用 $(handler)
data modify storage djzc191:weapon_iter queue set from storage djzc191:reg order
data modify storage djzc191:weapon_iter id set from storage djzc191:weapon_iter queue[0]
$data modify storage djzc191:weapon_iter handler set value "$(handler)"
function djzc191:game/lib_weapon_each_pop with storage djzc191:weapon_iter
