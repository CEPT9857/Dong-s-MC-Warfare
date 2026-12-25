execute unless data storage djzc191:hand slot run return 0
data modify storage djzc191:qbz_nm_args slot set from storage djzc191:hand slot
execute if data storage djzc191:hand {slot:"weapon.mainhand"} run data modify storage djzc191:qbz_nm_args nbt_path set value "SelectedItem"
execute if data storage djzc191:hand {slot:"weapon.offhand"} run data modify storage djzc191:qbz_nm_args nbt_path set value "equipment.offhand"
data modify storage djzc191:qbz_nm_args nm_byte set value 0
data modify storage djzc191:qbz_nm_args nm_bool set value "false"
function djzc191:game/lib_magazine_sync_qbz_nomag_macro with storage djzc191:qbz_nm_args
