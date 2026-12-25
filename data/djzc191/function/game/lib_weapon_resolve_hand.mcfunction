# 统一持握解析：多把已注册武器各自独立解析主/副手槽，双持互不干扰（注册表条目白名单校验）
execute if data storage djzc191:reg wpn.qbz191{ctx:"djzc191:hand",id:"qbz191",gun_flag:"djzc191_gun"} run function djzc191:game/lib_weapon_resolve with storage djzc191:reg wpn.qbz191
execute if data storage djzc191:reg wpn.qbu201{ctx:"djzc191:q201_hand",id:"qbu201",gun_flag:"djzc191_qbu201"} run function djzc191:game/lib_weapon_resolve with storage djzc191:reg wpn.qbu201
