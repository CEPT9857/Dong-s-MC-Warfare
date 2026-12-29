#射线检测 - 躺平姿态分部位（玩家与假人：睡觉/滑翔/爬行），由check_part在命中后调用
#@s = 命中实体（player或mannequin），storage djzc555:raycast result 已写入命中点x/y/z
#命中躺平姿态时写result.part并把#part_lying置1；非躺平直接返回，#part_lying保持0，主函数继续垂直阈值
#几何口径：
#  睡觉：实体在床头方块中心，0.2碰撞箱落在头肩交界，沿床facing投影s>=-0.07格判头、其余躯干，腿在碰撞箱外
#  玩家鞘翅滑翔：模型以脚为轴向前伸展，0.6碰撞箱全部落在腿部，直接判腿
#  爬行/游泳（假人pose为swimming/fall_flying）：0.6碰撞箱沿朝向投影三等分，s>=+0.1格判头、s<-0.1格判腿、其余躯干

#姿态识别：1睡觉、2滑翔（玩家）、3爬行/游泳
scoreboard players set #part_pose djzc555.ray_uid 0
execute if entity @s[type=minecraft:player] if data entity @s sleeping_pos run scoreboard players set #part_pose djzc555.ray_uid 1
execute if entity @s[type=minecraft:mannequin,nbt={pose:"sleeping"}] run scoreboard players set #part_pose djzc555.ray_uid 1
execute if score #part_pose djzc555.ray_uid matches 0 if entity @s[type=minecraft:player] if predicate djzc444:is_fall_flying run scoreboard players set #part_pose djzc555.ray_uid 2
execute if score #part_pose djzc555.ray_uid matches 0 if entity @s[type=minecraft:mannequin,nbt={pose:"swimming"}] run scoreboard players set #part_pose djzc555.ray_uid 3
execute if score #part_pose djzc555.ray_uid matches 0 if entity @s[type=minecraft:mannequin,nbt={pose:"fall_flying"}] run scoreboard players set #part_pose djzc555.ray_uid 3
#玩家爬行/水中游泳：眼高≤0.6（同dummy/tick的爬行检测，卧姿同样命中）；睡觉与滑翔已在上方拦截
execute if score #part_pose djzc555.ray_uid matches 0 if entity @s[type=minecraft:player] at @s anchored eyes positioned ^ ^ ^ if entity @s[distance=..0.6] run scoreboard players set #part_pose djzc555.ray_uid 3
execute if score #part_pose djzc555.ray_uid matches 0 run return 0

#命中点相对实体脚底的水平偏移（0.001格）
execute store result score #part_hx djzc555.ray_uid run data get storage djzc555:raycast result.x 1000
execute store result score #part_hz djzc555.ray_uid run data get storage djzc555:raycast result.z 1000
execute store result score #part_px djzc555.ray_uid run data get entity @s Pos[0] 1000
execute store result score #part_pz djzc555.ray_uid run data get entity @s Pos[2] 1000
scoreboard players operation #part_dx djzc555.ray_uid = #part_hx djzc555.ray_uid
scoreboard players operation #part_dx djzc555.ray_uid -= #part_px djzc555.ray_uid
scoreboard players operation #part_dz djzc555.ray_uid = #part_hz djzc555.ray_uid
scoreboard players operation #part_dz djzc555.ray_uid -= #part_pz djzc555.ray_uid

#滑翔（玩家）：碰撞箱落在脚部，判腿
execute if score #part_pose djzc555.ray_uid matches 2 run data modify storage djzc555:raycast result.part set value "legs"
execute if score #part_pose djzc555.ray_uid matches 2 run scoreboard players set #part_lying djzc555.ray_uid 1
execute if score #part_pose djzc555.ray_uid matches 2 run return 0

#睡觉：读脚下床方块的facing（床头方向），按朝向取水平投影s
scoreboard players set #part_fd djzc555.ray_uid 0
execute if score #part_pose djzc555.ray_uid matches 1 at @s if block ~ ~ ~ #minecraft:beds[facing=south] run scoreboard players set #part_fd djzc555.ray_uid 1
execute if score #part_pose djzc555.ray_uid matches 1 at @s if block ~ ~ ~ #minecraft:beds[facing=north] run scoreboard players set #part_fd djzc555.ray_uid 2
execute if score #part_pose djzc555.ray_uid matches 1 at @s if block ~ ~ ~ #minecraft:beds[facing=east] run scoreboard players set #part_fd djzc555.ray_uid 3
execute if score #part_pose djzc555.ray_uid matches 1 at @s if block ~ ~ ~ #minecraft:beds[facing=west] run scoreboard players set #part_fd djzc555.ray_uid 4
scoreboard players set #part_s djzc555.ray_uid 0
execute if score #part_fd djzc555.ray_uid matches 1 run scoreboard players operation #part_s djzc555.ray_uid = #part_dz djzc555.ray_uid
execute if score #part_fd djzc555.ray_uid matches 2 run scoreboard players operation #part_s djzc555.ray_uid -= #part_dz djzc555.ray_uid
execute if score #part_fd djzc555.ray_uid matches 3 run scoreboard players operation #part_s djzc555.ray_uid = #part_dx djzc555.ray_uid
execute if score #part_fd djzc555.ray_uid matches 4 run scoreboard players operation #part_s djzc555.ray_uid -= #part_dx djzc555.ray_uid
execute if score #part_pose djzc555.ray_uid matches 1 run data modify storage djzc555:raycast result.part set value "body"
execute if score #part_pose djzc555.ray_uid matches 1 if score #part_fd djzc555.ray_uid matches 1..4 if score #part_s djzc555.ray_uid matches -70.. run data modify storage djzc555:raycast result.part set value "head"
execute if score #part_pose djzc555.ray_uid matches 1 run scoreboard players set #part_lying djzc555.ray_uid 1
execute if score #part_pose djzc555.ray_uid matches 1 run return 0

#爬行/游泳：以实体为原点、只取yaw（pitch归零）向前1格放探针，读出水平朝向向量
execute at @s rotated ~ 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {Tags:["djzc555.ray_marker","djzc555.ray_part_probe"]}
execute store result score #part_qx djzc555.ray_uid run data get entity @e[tag=djzc555.ray_part_probe,limit=1] Pos[0] 1000
execute store result score #part_qz djzc555.ray_uid run data get entity @e[tag=djzc555.ray_part_probe,limit=1] Pos[2] 1000
kill @e[tag=djzc555.ray_part_probe]
scoreboard players operation #part_vx djzc555.ray_uid = #part_qx djzc555.ray_uid
scoreboard players operation #part_vx djzc555.ray_uid -= #part_px djzc555.ray_uid
scoreboard players operation #part_vz djzc555.ray_uid = #part_qz djzc555.ray_uid
scoreboard players operation #part_vz djzc555.ray_uid -= #part_pz djzc555.ray_uid
#s=dx*vx+dz*vz（0.001格×0.001格），与阈值×1000比较：头≥100000、腿<-100000
scoreboard players operation #part_s djzc555.ray_uid = #part_dx djzc555.ray_uid
scoreboard players operation #part_s djzc555.ray_uid *= #part_vx djzc555.ray_uid
scoreboard players operation #part_t djzc555.ray_uid = #part_dz djzc555.ray_uid
scoreboard players operation #part_t djzc555.ray_uid *= #part_vz djzc555.ray_uid
scoreboard players operation #part_s djzc555.ray_uid += #part_t djzc555.ray_uid
data modify storage djzc555:raycast result.part set value "body"
execute if score #part_s djzc555.ray_uid matches 100000.. run data modify storage djzc555:raycast result.part set value "head"
execute if score #part_s djzc555.ray_uid matches ..-100001 run data modify storage djzc555:raycast result.part set value "legs"
scoreboard players set #part_lying djzc555.ray_uid 1
