# QBZ-191实体命中处理
# 执行上下文：@s = 受击实体，位于目标处；开枪者带有djzc191.shooter标签

# 在射线精确命中坐标(x,y,z)播放精微打击粒子反馈
execute if data storage djzc555:raycast result{hit:1b,hit_type:"entity"} run function djzc191:game/lib_combat_bullet_hit_dispatch with storage djzc555:raycast result

# 调用枪击伤害与防弹保护附魔结算接口(子代理2实现)
function djzc191:game/lib_combat_apply_gunshot
