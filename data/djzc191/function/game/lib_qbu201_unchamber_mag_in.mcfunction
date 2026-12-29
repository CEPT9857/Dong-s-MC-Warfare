# QBU-201 退膛后段（帧29）：把卸下的弹匣插回枪上（ch_mag=1时），原先无弹匣的不插
execute if score @s djzc191.ch_mag matches 1 run function djzc191:game/lib_qbu201_set_nomag_off with storage djzc191:q201_hand
execute if score @s djzc191.ch_mag matches 1 run scoreboard players set @s djzc191.ch_mag 0
