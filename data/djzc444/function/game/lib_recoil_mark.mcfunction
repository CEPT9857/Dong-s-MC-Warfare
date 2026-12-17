# 后坐力：弹射物刚发射时由 projectile_spawned 触发，@s 为弹射物
# 用 on origin 取到发射者（玩家），挂上临时标签，交给同魔咒的 tick 组件施加冲量
# 多支弹射物同 tick 生成只打一次标签，tick 组件只推一次
execute on origin run tag @s add djzc.recoil_fire