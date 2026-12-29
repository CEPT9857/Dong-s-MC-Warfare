# QBU-201 退膛中段（帧8，with storage djzc191:q201_hand）：膛内那发一律退成1发弹药物品（弹匣余弹不变）；若枪上装有弹匣则卸下并置ch_mag=1供帧29插回，原先无弹匣的不动
function djzc191:game/lib_magazine_give_one_127
scoreboard players set @s djzc191.ch_mag 0
$execute unless items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set @s djzc191.ch_mag 1
execute if score @s djzc191.ch_mag matches 1 run function djzc191:game/lib_qbu201_set_nomag_on with storage djzc191:q201_hand
