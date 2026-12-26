#根据计分板，选择地图
#然后读取地图命令存储，然后抄送到主游戏的命令存储中
execute if score map djzc.map matches 1 run function djzc888:dz_djzc/main
execute if score map djzc.map matches 101 run function djzc888:jc_basic/main
#显示地图名字
function djzc888:map_name with storage djzc:map map_data