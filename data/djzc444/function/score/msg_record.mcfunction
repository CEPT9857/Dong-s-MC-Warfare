#按广播频道把当前消息记为频道最近一条指令：type=消息类型，time=时间戳，id=消息编号，uid=发送者编号
$scoreboard players operation $(team).type djzc.score_state = #msg_type djzc.score_state
$scoreboard players operation $(team).time djzc.score_state = #clock djzc.score_state
$scoreboard players operation $(team).id djzc.score_state = #msg_id djzc.score_state
$scoreboard players operation $(team).uid djzc.score_state = @s djzc.score_uid