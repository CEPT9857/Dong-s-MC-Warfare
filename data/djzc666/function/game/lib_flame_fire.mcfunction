# 喷火器 · 每 tick 火焰结算（djzc666）
# 由成就 djzc666:tool/flame_thrower（minecraft:using_item 触发器）在玩家长按喷火器时每 tick 调用
# @s = 长按喷火器的玩家
#
# 流程：撤销成就 → 清命中标记 → 分配唯一 uid 并打标记 → 记录队伍 → 40 段笔直火柱扫射 → 移除标记
# 数值：射程 20 格（40 段 × 0.5 格），每段命中半径 2.2 格，伤害 15 点/tick，点燃 3 秒
# 友伤：排除施法者自己（唯一 uid tag）；同队按 caster_team 豁免
# 多人：uid 保证多人同时喷火时只排除自己，不会互相被 tag 误排除

# 撤销成就，使下一 tick 的 using_item 能再次触发
advancement revoke @s only djzc666:tool/flame_thrower

# 喷射音效：与 lib_fly 一致（同音效、默认音量与音调，每 tick 一次）
execute at @s run playsound entity.creeper.primed

# 清空本 tick 命中标记：每实体每 tick 只结算一次，近段先命中 → 天然近强远弱
tag @e[tag=flame_hit] remove flame_hit

# 分配唯一 uid（多人并存时区分各自的施法者标记）
scoreboard players add #uid djzc666.flame_uid 1
scoreboard players operation @s djzc666.flame_uid = #uid djzc666.flame_uid
execute store result storage djzc666:flame uid int 1 run scoreboard players get @s djzc666.flame_uid
function djzc666:game/lib_flame_tag_add with storage djzc666:flame

# 队伍记录：无队伍玩家存空串（Team 标签不存在），burn 里用 unless data {caster_team:""} 判定
# 空串时不做任何豁免，避免 @s[team=]（匹配无队伍）把所有普通生物误豁免
data modify storage djzc666:flame caster_team set value ""
execute if data entity @s Team run data modify storage djzc666:flame caster_team set from entity @s Team

# 笔直火柱扫射：seg = 1..40（被方块挡住时自动终止）
scoreboard players set #seg djzc666.flame_calc 1
function djzc666:game/lib_flame_sweep

# 收尾
function djzc666:game/lib_flame_tag_remove with storage djzc666:flame
