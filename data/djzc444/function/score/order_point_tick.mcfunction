#进攻/防守点位：合并点位坐标与进攻/防守指令类型后检测己方玩家进入
data modify storage djzc:score point set from storage djzc:map a_point
data modify storage djzc:score point.o1 set value 9
data modify storage djzc:score point.o2 set value 13
function djzc444:score/order_point with storage djzc:score point
data modify storage djzc:score point set from storage djzc:map b_point
data modify storage djzc:score point.o1 set value 10
data modify storage djzc:score point.o2 set value 14
function djzc444:score/order_point with storage djzc:score point
data modify storage djzc:score point set from storage djzc:map c_point
data modify storage djzc:score point.o1 set value 11
data modify storage djzc:score point.o2 set value 15
function djzc444:score/order_point with storage djzc:score point
data modify storage djzc:score point set from storage djzc:map d_point
data modify storage djzc:score point.o1 set value 12
data modify storage djzc:score point.o2 set value 16
function djzc444:score/order_point with storage djzc:score point