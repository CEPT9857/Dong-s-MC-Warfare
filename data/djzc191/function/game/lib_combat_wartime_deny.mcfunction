# 对局进行中的非战斗功能拦截提示，并让调用函数立即返回
tellraw @s {"translate":"djzc191.msg.combat_denied","fallback":"系统拒绝了你的要求，因为敌人已经打到家门口了","color":"red"}
return 0
