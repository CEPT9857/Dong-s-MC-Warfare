$data modify storage djzc191:weapon_iter cur set from storage djzc191:reg wpn.$(id)
$function djzc191:game/$(handler) with storage djzc191:weapon_iter cur
data remove storage djzc191:weapon_iter queue[0]
data modify storage djzc191:weapon_iter id set from storage djzc191:weapon_iter queue[0]
execute if data storage djzc191:weapon_iter queue[0] run function djzc191:game/lib_weapon_each_pop with storage djzc191:weapon_iter
