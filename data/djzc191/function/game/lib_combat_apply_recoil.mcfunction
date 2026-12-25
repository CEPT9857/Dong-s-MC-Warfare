# QBZ-191 直线向后后坐力联动：极低枪口上跳 + 水平反向动量（卧姿趴下进一步降低后坐系数）
scoreboard players set #rk djzc191.tmp 2
execute if score @s djzc191.gas matches 1 run scoreboard players set #rk djzc191.tmp 1
execute if score @s djzc191.gas matches 2 run scoreboard players set #rk djzc191.tmp 3
$execute if items entity @s $(slot) *[minecraft:custom_data~{grip:1b}] if score #rk djzc191.tmp matches 2.. run scoreboard players remove #rk djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b,grip:1b}] run scoreboard players set #rk djzc191.tmp 1
# 卧姿趴下进一步降低一档后坐（最低至 0 档超稳态）
execute if score @s djzc191.prone matches 1 if score #rk djzc191.tmp matches 1.. run scoreboard players remove #rk djzc191.tmp 1

# 按档位 (rk 0~3) 调用统一后坐力执行模块：物理后推等级 = rk，视角按其上跳/水平偏移（贴合 QBZ-191 直线式枪托与制退器特性，主要为向后而非向上）
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 0 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.04",yaw:"-0.015",tier:0}
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 0 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.04",yaw:"0.015",tier:0}
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 1 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.08",yaw:"-0.03",tier:1}
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 1 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.08",yaw:"0.03",tier:1}
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 2 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.14",yaw:"-0.05",tier:2}
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 2 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.14",yaw:"0.05",tier:2}
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 3 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.22",yaw:"-0.08",tier:3}
execute if score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 3 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.22",yaw:"0.08",tier:3}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 0 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.07",yaw:"-0.025",tier:0}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 0 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.07",yaw:"0.025",tier:0}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 1 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.14",yaw:"-0.05",tier:1}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 1 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.14",yaw:"0.05",tier:1}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 2 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.24",yaw:"-0.08",tier:2}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 2 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.24",yaw:"0.08",tier:2}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 3 if score @s djzc191.parity matches 0 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.36",yaw:"-0.12",tier:3}
execute unless score @s djzc191.aim_lock matches 1 if score #rk djzc191.tmp matches 3 if score @s djzc191.parity matches 1 run function djzc191:game/lib_core_apply_recoil {pitch:"-0.36",yaw:"0.12",tier:3}
