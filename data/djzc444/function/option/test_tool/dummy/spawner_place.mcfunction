# 宏入口：读取射线检测结果坐标，准备生成参数并在该位置生成假人
$data modify storage djzc:test_dummy spawn_x set value $(x)
$data modify storage djzc:test_dummy spawn_y set value $(y)
$data modify storage djzc:test_dummy spawn_z set value $(z)
function djzc444:option/test_tool/dummy/spawner_place_at with storage djzc:test_dummy