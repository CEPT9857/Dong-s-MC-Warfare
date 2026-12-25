# 公共数据驱动后坐力执行模块（191/201 及后续所有枪械共用）
# 入参: $(yaw) 水平偏移角度(可为 0), $(pitch) 视角上跳角度(负数), $(tier) 物理后推等级(0~5)
$rotate @s ~$(yaw) ~$(pitch)
$scoreboard players set @s djzc191.recoil_kick $(tier)
