# 宏：把击杀者UUID（u0..u3）追加进 djzc:test_dummy_death 的击杀记录队列，供阵亡播报按队首匹配击杀者
$data modify storage djzc:test_dummy_death queue append value {u0:$(u0),u1:$(u1),u2:$(u2),u3:$(u3)}