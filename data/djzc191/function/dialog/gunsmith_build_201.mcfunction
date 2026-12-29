# QBU-201枪匠台对话框差异组装
function djzc191:dialog/gunsmith_frag_201 with storage djzc191:q201_ui
execute if score #is_smart_scope djzc191.tmp matches 1 unless entity @s[gamemode=creative] run function djzc191:dialog/gunsmith_frag_201_zm with storage djzc191:q201_ui
execute if score #is_smart_scope djzc191.tmp matches 1 if entity @s[gamemode=creative] run function djzc191:dialog/gunsmith_frag_201_creative_zm with storage djzc191:q201_ui
execute unless score #is_smart_scope djzc191.tmp matches 1 if entity @s[gamemode=creative] run function djzc191:dialog/gunsmith_frag_201_creative with storage djzc191:q201_ui
