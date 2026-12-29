$data modify storage djzc191:qbz_ch_args slot set value "$(slot)"
$data modify storage djzc191:qbz_ch_args nbt_path set value "$(nbt_path)"
data modify storage djzc191:qbz_ch_args ch_byte set value 0
data modify storage djzc191:qbz_ch_args ch_bool set value "true"
function djzc191:game/lib_magazine_sync_qbz_chamber_macro with storage djzc191:qbz_ch_args
