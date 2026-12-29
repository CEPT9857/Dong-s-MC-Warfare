$data modify storage djzc191:qbz_nm_args slot set value "$(slot)"
$data modify storage djzc191:qbz_nm_args nbt_path set value "$(nbt_path)"
data modify storage djzc191:qbz_nm_args nm_byte set value 1
data modify storage djzc191:qbz_nm_args nm_bool set value "true"
function djzc191:game/lib_magazine_sync_qbz_nomag_macro with storage djzc191:qbz_nm_args
