# 材料不足提示
playsound djzc191:assembly.fail player @s ~ ~ ~ 0.55 1.0
title @s actionbar {"translate":"djzc191.msg.assembly.fail","fallback":"材料不足 | 请先在工作台备齐对应枪械的专属零件与弹匣","color":"red","bold":true}
function djzc191:game/lib_assembly_open
