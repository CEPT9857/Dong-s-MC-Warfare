#地图元数据示例：陆战-冬季战场
#向storage djzc:map中写入地图元数据
#地图名字
data merge storage djzc:map {map_data:{name:dz_djzc}}
#POI坐标
data merge storage djzc:map {a_point:{x:-309,y:63,z:-857,dx:28,dy:7,dz:5,glass_x:-304,glass_y:68,glass_z:-855,NAME:A,name:a,gameflow:1}}
data merge storage djzc:map {b_point:{x:-257,y:57,z:-784,dx:-16,dy:8,dz:15,glass_x:-259,glass_y:61,glass_z:-772,NAME:B,name:b,gameflow:1}}
data merge storage djzc:map {c_point:{x:-385,y:66,z:-768,dx:16,dy:7,dz:15,glass_x:-366,glass_y:65,glass_z:-759,NAME:C,name:c,gameflow:2}}
data merge storage djzc:map {d_point:{x:-477,y:66,z:-741,dx:14,dy:-3,dz:-46,glass_x:-458,glass_y:60,glass_z:-761,NAME:D,name:d,gameflow:2}}
data merge storage djzc:map {airport_ct:{x:-445,y:73,z:-535,dx:-6,dy:3,dz:-13,name:airport_ct,TEAM:CT,team:ct,ENEMY_TEAM:T,enemy_team:t}}
data merge storage djzc:map {airport_t:{x:-36,y:68,z:-844,dx:-12,dy:3,dz:6,name:airport_t,TEAM:T,team:t,ENEMY_TEAM:CT,enemy_team:ct}}
data merge storage djzc:map {c1:{x:-386,y:63,z:-690,NAME:C1,name:c1,frame_facing:3b}}
data merge storage djzc:map {c2:{x:-351,y:58,z:-768,NAME:C2,name:c2,frame_facing:2b}}
data merge storage djzc:map {c3:{x:-378,y:81,z:-873,NAME:C3,name:c3,frame_facing:3b}}
data merge storage djzc:map {d1:{x:-447,y:73,z:-729,NAME:D1,name:d1,frame_facing:2b}}
data merge storage djzc:map {d2:{x:-433,y:66,z:-761,NAME:D2,name:d2,frame_facing:5b}}
data merge storage djzc:map {d3:{x:-462,y:63,z:-813,NAME:D3,name:d3,frame_facing:4b}}
#传送点坐标
data merge storage djzc:map {tp_a:{x:-303,y:64,z:-855}}
data merge storage djzc:map {tp_b:{x:-259,y:60,z:-783}}
data merge storage djzc:map {tp_c:{x:-372,y:73,z:-764}}
data merge storage djzc:map {tp_c1:{x:-387,y:67,z:-661}}
data merge storage djzc:map {tp_c2:{x:-351,y:58,z:-772}}
data merge storage djzc:map {tp_c3:{x:-380,y:83,z:-866}}
data merge storage djzc:map {tp_d:{x:-473,y:69,z:-764}}
data merge storage djzc:map {tp_d1:{x:-447,y:72,z:-730}}
data merge storage djzc:map {tp_d2:{x:-433,y:72,z:-760}}
data merge storage djzc:map {tp_d3:{x:-469,y:65,z:-816}}
data merge storage djzc:map {tp_ct1:{x:-469,y:65,z:-817}}
data merge storage djzc:map {tp_ct2:{x:-445,y:73,z:-693}}
data merge storage djzc:map {tp_t1:{x:-265,y:63,z:-910}}
data merge storage djzc:map {tp_t2:{x:-181,y:70,z:-829}}
data merge storage djzc:map {tp_af1:{x:-445,y:189,z:-693}}
data merge storage djzc:map {tp_af2:{x:-448,y:73,z:-535}}
data merge storage djzc:map {tp_af3:{x:-181,y:189,z:-829}}
data merge storage djzc:map {tp_af4:{x:-36,y:68,z:-841}}
#板载兵的隐藏传送点
data merge storage djzc:map {tp_ct_bzb:{x:-434,y:68,z:-761}}
data merge storage djzc:map {tp_t_bzb:{x:-168,y:70,z:-823}}

#向storage djzc:game中写入地图元数据
data merge storage djzc:game {map_name:dz_djzc}

execute as @a[team=CT] run spawnpoint @s -405 30 -809
execute as @a[team=T] run spawnpoint @s -397 30 -809
#重置出生点到配装处