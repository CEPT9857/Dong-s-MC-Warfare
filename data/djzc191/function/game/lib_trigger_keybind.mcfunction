scoreboard players operation #kb_cmd djzc191.tmp = @s djzc191_kb
scoreboard players set @s djzc191_kb 0
scoreboard players enable @s djzc191_kb
execute if score #kb_cmd djzc191.tmp matches 1 run function djzc191:game/lib_keybind_open
execute if score #kb_cmd djzc191.tmp matches 6 run function djzc191:game/lib_keybind_reset
execute if score #kb_cmd djzc191.tmp matches 7 run function djzc191:game/lib_keybind_back_to_gunsmith
execute if score #kb_cmd djzc191.tmp matches 8 run function djzc191:game/lib_keybind_toggle_ctrl_mode
execute if score #kb_cmd djzc191.tmp matches 9 run dialog clear @s
execute if score #kb_cmd djzc191.tmp matches 11 run scoreboard players set #rec_act djzc191.tmp 1
execute if score #kb_cmd djzc191.tmp matches 12 run scoreboard players set #rec_act djzc191.tmp 2
execute if score #kb_cmd djzc191.tmp matches 13 run scoreboard players set #rec_act djzc191.tmp 3
execute if score #kb_cmd djzc191.tmp matches 14 run scoreboard players set #rec_act djzc191.tmp 4
execute if score #kb_cmd djzc191.tmp matches 15 run scoreboard players set #rec_act djzc191.tmp 5
execute if score #kb_cmd djzc191.tmp matches 11..15 run function djzc191:game/lib_keybind_record_start
execute if score #kb_cmd djzc191.tmp matches 20 run function djzc191:game/lib_keybind_record_toggle {bit:1}
execute if score #kb_cmd djzc191.tmp matches 21 run function djzc191:game/lib_keybind_record_toggle {bit:2}
execute if score #kb_cmd djzc191.tmp matches 22 run function djzc191:game/lib_keybind_record_toggle {bit:4}
execute if score #kb_cmd djzc191.tmp matches 23 run function djzc191:game/lib_keybind_record_toggle {bit:8}
execute if score #kb_cmd djzc191.tmp matches 24 run function djzc191:game/lib_keybind_record_toggle {bit:16}
execute if score #kb_cmd djzc191.tmp matches 25 run function djzc191:game/lib_keybind_record_toggle {bit:32}
execute if score #kb_cmd djzc191.tmp matches 26 run function djzc191:game/lib_keybind_record_toggle {bit:64}
execute if score #kb_cmd djzc191.tmp matches 31 run function djzc191:game/lib_keybind_record_save
execute if score #kb_cmd djzc191.tmp matches 32 run function djzc191:game/lib_keybind_record_clear
execute if score #kb_cmd djzc191.tmp matches 33 run function djzc191:game/lib_keybind_record_default
execute if score #kb_cmd djzc191.tmp matches 40 run function djzc191:game/lib_keybind_set_ctrl_mode {im:"djzc191:kb/ctrl_mode_left"}
execute if score #kb_cmd djzc191.tmp matches 41 run function djzc191:game/lib_keybind_set_ctrl_mode {im:"djzc191:kb/ctrl_mode_classic"}
execute if score #kb_cmd djzc191.tmp matches 42 run function djzc191:game/lib_keybind_set_ctrl_mode {im:"djzc191:kb/ctrl_mode_ie"}
execute if score #kb_cmd djzc191.tmp matches 50 run function djzc191:game/lib_keybind_set_ctrl_mode_close {im:"djzc191:kb/ctrl_mode_left"}
execute if score #kb_cmd djzc191.tmp matches 51 run function djzc191:game/lib_keybind_set_ctrl_mode_close {im:"djzc191:kb/ctrl_mode_classic"}
execute if score #kb_cmd djzc191.tmp matches 52 run function djzc191:game/lib_keybind_set_ctrl_mode_close {im:"djzc191:kb/ctrl_mode_ie"}
