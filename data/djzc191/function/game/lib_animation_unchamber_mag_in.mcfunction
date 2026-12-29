# QBZ-191 退膛后段（帧29）：把卸下的弹匣插回枪上（ch_mag=1时），原先无弹匣的不插
execute if score @s djzc191.ch_mag matches 1 run function djzc191:game/lib_magazine_nomag_off_macro with storage djzc191:hand
execute if score @s djzc191.ch_mag matches 1 run scoreboard players set @s djzc191.ch_mag 0
