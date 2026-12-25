# ISA 分段线性插值单层（with storage djzc191:const isa.tN）：p_isa = p0 - round((dh - base) * dp_num / dp_den)；alt_f = r0 - round((dh - base) * dr_num / dr_den)
$scoreboard players set #isa_base djzc191.tmp $(base)
$scoreboard players set #isa_p0 djzc191.tmp $(p0)
$scoreboard players set #isa_r0 djzc191.tmp $(r0)
$scoreboard players set #isa_dp_num djzc191.tmp $(dp_num)
$scoreboard players set #isa_dp_den djzc191.tmp $(dp_den)
$scoreboard players set #isa_dr_num djzc191.tmp $(dr_num)
$scoreboard players set #isa_dr_den djzc191.tmp $(dr_den)
scoreboard players operation #isa_dp_half djzc191.tmp = #isa_dp_den djzc191.tmp
scoreboard players operation #isa_dp_half djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #isa_dr_half djzc191.tmp = #isa_dr_den djzc191.tmp
scoreboard players operation #isa_dr_half djzc191.tmp /= #c2 djzc191.tmp
scoreboard players operation #tmp_dh djzc191.tmp = #dh djzc191.tmp
scoreboard players operation #tmp_dh djzc191.tmp -= #isa_base djzc191.tmp
scoreboard players operation #tmp_af djzc191.tmp = #tmp_dh djzc191.tmp
scoreboard players operation #tmp_dh djzc191.tmp *= #isa_dp_num djzc191.tmp
scoreboard players operation #tmp_dh djzc191.tmp += #isa_dp_half djzc191.tmp
scoreboard players operation #tmp_dh djzc191.tmp /= #isa_dp_den djzc191.tmp
scoreboard players operation #p_isa djzc191.tmp = #isa_p0 djzc191.tmp
scoreboard players operation #p_isa djzc191.tmp -= #tmp_dh djzc191.tmp
scoreboard players operation #tmp_af djzc191.tmp *= #isa_dr_num djzc191.tmp
scoreboard players operation #tmp_af djzc191.tmp += #isa_dr_half djzc191.tmp
scoreboard players operation #tmp_af djzc191.tmp /= #isa_dr_den djzc191.tmp
scoreboard players operation #alt_f djzc191.tmp = #isa_r0 djzc191.tmp
scoreboard players operation #alt_f djzc191.tmp -= #tmp_af djzc191.tmp
