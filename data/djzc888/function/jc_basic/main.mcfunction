#地图元数据：教程-基础教程
#向storage djzc:map中写入地图元数据
#地图名字
data merge storage djzc:map {map_data:{name:jc_basic}}
#POI坐标
data merge storage djzc:map {a_point:{x:-424,y:41,z:-724,dx:4,dy:2,dz:-4,glass_x:-422,glass_y:42,glass_z:-726,NAME:A,name:a,gameflow:1}}
data merge storage djzc:map {b_point:{x:-399,y:41,z:-744,dx:4,dy:2,dz:-4,glass_x:-397,glass_y:42,glass_z:-746,NAME:B,name:b,gameflow:1}}
data merge storage djzc:map {c_point:{x:-411,y:18,z:-737,dx:6,dy:2,dz:-6,glass_x:-408,glass_y:19,glass_z:-740,NAME:C,name:c,gameflow:2}}
data merge storage djzc:map {d_point:{x:-424,y:18,z:-759,dx:6,dy:2,dz:-6,glass_x:-421,glass_y:19,glass_z:-762,NAME:D,name:d,gameflow:2}}
data merge storage djzc:map {airport_ct:{x:-385,y:20,z:-770,dx:-4,dy:3,dz:13,name:airport_ct,TEAM:CT,team:ct,ENEMY_TEAM:T,enemy_team:t}}
data merge storage djzc:map {airport_t:{x:-389,y:20,z:-731,dx:4,dy:3,dz:-13,name:airport_t,TEAM:T,team:t,ENEMY_TEAM:CT,enemy_team:ct}}
data merge storage djzc:map {c1:{x:-408,y:19,z:-744,NAME:C1,name:c1,frame_facing:3b}}
data merge storage djzc:map {c2:{x:-404,y:19,z:-740,NAME:C2,name:c2,frame_facing:4b}}
data merge storage djzc:map {c3:{x:-408,y:19,z:-736,NAME:C3,name:c3,frame_facing:3b}}
data merge storage djzc:map {d1:{x:-431,y:19,z:-754,NAME:D1,name:d1,frame_facing:5b}}
data merge storage djzc:map {d2:{x:-431,y:23,z:-761,NAME:D2,name:d2,frame_facing:5b}}
data merge storage djzc:map {d3:{x:-408,y:21,z:-763,NAME:D3,name:d3,frame_facing:4b}}
#传送点坐标
data merge storage djzc:map {tp_a:{x:-424,y:41,z:-723}}
data merge storage djzc:map {tp_b:{x:-399,y:41,z:-744}}
data merge storage djzc:map {tp_c:{x:-411,y:18,z:-737}}
data merge storage djzc:map {tp_c1:{x:-408,y:18,z:-744}}
data merge storage djzc:map {tp_c2:{x:-404,y:18,z:-740}}
data merge storage djzc:map {tp_c3:{x:-408,y:18,z:-736}}
data merge storage djzc:map {tp_d:{x:-424,y:18,z:-759}}
data merge storage djzc:map {tp_d1:{x:-431,y:18,z:-754}}
data merge storage djzc:map {tp_d2:{x:-431,y:22,z:-761}}
data merge storage djzc:map {tp_d3:{x:-408,y:21,z:-763}}
data merge storage djzc:map {tp_ct1:{x:-430,y:41,z:-709}}
data merge storage djzc:map {tp_ct2:{x:-380,y:20,z:-762}}
data merge storage djzc:map {tp_t1:{x:-434,y:41,z:-709}}
data merge storage djzc:map {tp_t2:{x:-380,y:20,z:-741}}
#该地图没有空中出生点，映射到板载兵出生点
data merge storage djzc:map {tp_af1:{x:-383,y:20,z:-764}}
data merge storage djzc:map {tp_af2:{x:-387,y:20,z:-769}}
data merge storage djzc:map {tp_af3:{x:-383,y:20,z:-737}}
data merge storage djzc:map {tp_af4:{x:-387,y:20,z:-732}}
#板载兵的隐藏传送点
data merge storage djzc:map {tp_ct_bzb:{x:-383,y:20,z:-764}}
data merge storage djzc:map {tp_t_bzb:{x:-383,y:20,z:-737}}

#向storage djzc:game中写入地图元数据
data merge storage djzc:game {map_name:jc_basic}

execute as @a[team=CT] run spawnpoint @s -405 30 -809
execute as @a[team=T] run spawnpoint @s -397 30 -809
#重置出生点到配装处