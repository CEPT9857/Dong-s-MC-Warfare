# 命中结算（宏：caster_team 来自 storage djzc666:flame）
# @s = 被火焰扫到的实体
#
# 同队豁免：仅当施法者有队伍（caster_team 非空串）且目标同队时返回。
# caster_team 为空串时 unless data {caster_team:""} 不成立，整条守卫跳过 → 不做任何豁免，
# 因此无队伍的 mob / 玩家都能被正常点燃（@s[team=] 会匹配无队伍，不能直接拿来当"无队伍"用）。
$execute unless data storage djzc666:flame {caster_team:""} if entity @s[team=$(caster_team)] run return fail
# 每 tick 5 点火焰伤害
# 伤害类型 djzc444:flame：带 #is_fire / #bypasses_cooldown / #no_knockback / #bypasses_shield
# / #panic_environmental_causes / #burns_armor_stands / #ignites_armor_stands 标签，
# 标签定义见 data/minecraft/tags/damage_type/
# by 施法者（flame_caster_$(uid)）：击杀记在喷火者头上，死亡消息走 .item 变体显示手中"喷火器"的名称
$damage @s 5 djzc444:flame by @e[tag=flame_caster_$(uid),limit=1]
# 点燃 3 秒（60 tick）；Fire 是 short，必须写 60s，写 60（int）会因类型不符失败
data merge entity @s {Fire:60s}
# 标记本 tick 已结算，后续段不再重复命中
tag @s add flame_hit
