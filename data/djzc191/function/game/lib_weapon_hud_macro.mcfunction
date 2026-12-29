# 统一 Actionbar 状态栏模板（with storage djzc191:hud）：标题/弹药/模式/归零/低弹提示五段由各枪 tick 写入
$title @s actionbar ["",$(hud_title),{"text":"  ","color":"dark_gray"},$(hud_ammo),{"text":"  ·  ","color":"dark_gray"},$(hud_mode),{"text":"  ·  ","color":"dark_gray"},$(hud_zero),$(hud_hint)]
