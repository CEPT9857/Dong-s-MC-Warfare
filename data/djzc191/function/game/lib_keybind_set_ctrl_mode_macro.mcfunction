execute unless data storage djzc191:kb_ui {slot:"weapon.mainhand"} unless data storage djzc191:kb_ui {slot:"weapon.offhand"} run return 0
execute unless data storage djzc191:kb_ui {target_im:"djzc191:kb/ctrl_mode_left"} unless data storage djzc191:kb_ui {target_im:"djzc191:kb/ctrl_mode_classic"} unless data storage djzc191:kb_ui {target_im:"djzc191:kb/ctrl_mode_ie"} run return 0
$item modify entity @s $(slot) $(target_im)
