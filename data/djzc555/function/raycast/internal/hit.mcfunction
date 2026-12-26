#射线检测 - 命中处理
#@s = 射线标记实体，位于命中位置
#将命中结果写入 storage djzc555:raycast result

#写入命中结果
data modify storage djzc555:raycast result set value {hit:1b}

#记录命中坐标（保留3位小数精度）
execute store result storage djzc555:raycast result.x double 0.001 run data get entity @s Pos[0] 1000
execute store result storage djzc555:raycast result.y double 0.001 run data get entity @s Pos[1] 1000
execute store result storage djzc555:raycast result.z double 0.001 run data get entity @s Pos[2] 1000

#记录命中距离与步数
execute store result storage djzc555:raycast result.distance double 0.1 run scoreboard players get @s djzc555.ray_dist
execute if score @s djzc555.ray_type matches 3..4 run scoreboard players operation #dist djzc555.ray_dist = @s djzc555.ray_dist
execute if score @s djzc555.ray_type matches 3..4 run scoreboard players add #dist djzc555.ray_dist 1
execute if score @s djzc555.ray_type matches 3..4 run scoreboard players operation #dist djzc555.ray_dist *= @s djzc555.ray_step
execute if score @s djzc555.ray_type matches 3..4 store result storage djzc555:raycast result.distance double 0.1 run scoreboard players get #dist djzc555.ray_dist
execute store result storage djzc555:raycast result.steps int 1 run scoreboard players get @s djzc555.ray_dist
execute store result storage djzc555:raycast result.uid int 1 run scoreboard players get @s djzc555.ray_uid

#实体命中：UUID由check判定时写进marker的data.hit_entity，这里直接读，不再二次选择
execute if score @s djzc555.ray_type matches 1.. if data entity @s data.hit_entity run data modify storage djzc555:raycast result.entity set from entity @s data.hit_entity
execute if score @s djzc555.ray_type matches 1.. if data entity @s data.hit_entity run data modify storage djzc555:raycast result.hit_type set value "entity"

#分部位判定：枪械弹头（ray_type 3..4）命中实体时计算命中部位并写入result.part
execute if score @s djzc555.ray_type matches 3..4 if entity @e[tag=djzc555.ray_target,limit=1] as @e[tag=djzc555.ray_target,limit=1] run function djzc555:raycast/internal/check_part

#方块命中：type=0，或type=2/3但没命中实体时写方块状态与hit_type
execute unless score @s djzc555.ray_type matches 1 unless data entity @s data.hit_entity run data modify storage djzc555:raycast result.block set from block ~ ~ ~
execute unless score @s djzc555.ray_type matches 1 unless data entity @s data.hit_entity run data modify storage djzc555:raycast result.hit_type set value "block"

#把结果复制进本条射线自己的 NBT，回调读副本，不受后续射线覆盖影响
data modify entity @s data.result set from storage djzc555:raycast result

#按 uid 分槽，ray_keep=1 时启用，供跨 tick 或事后查询
execute if score @s djzc555.ray_keep matches 1.. store result storage djzc555:raycast tmp.uid int 1 run scoreboard players get @s djzc555.ray_uid
execute if score @s djzc555.ray_keep matches 1.. run function djzc555:raycast/internal/store_result with storage djzc555:raycast tmp

#结果回调，sleep 模式的后续逻辑挂在这里，参数是本条自己的 result 副本
function djzc555:raycast/internal/on_result with entity @s data.result

#按 UID 移除本条射线施法者的标签，不误伤同时飞的其他射线
scoreboard players operation #cur_uid djzc555.ray_uid = @s djzc555.ray_uid
execute unless score @s djzc555.ray_type matches 4 as @e[tag=djzc555.ray_caster] if score @s djzc555.ray_uid = #cur_uid djzc555.ray_uid run tag @s remove djzc555.ray_caster

#清理：清除射线标记实体
kill @s
