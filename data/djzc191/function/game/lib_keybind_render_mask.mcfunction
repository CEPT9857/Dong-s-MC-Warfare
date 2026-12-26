# 将 7 位掩码 #rm_mask 同时渲染为 Actionbar 文本组件（storage djzc191:hud cur）与物品 Lore 组件数组（storage djzc191:lore_tmp cur）
data modify storage djzc191:hud cur set value {text:"",extra:[]}
data modify storage djzc191:lore_tmp cur set value [""]
scoreboard players set #rm_first djzc191.tmp 1
# 位5（潜行/左Shift）优先渲染，使组合键中左Shift排在首位
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp /= #c32 djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:hud cur.extra append value {text:"+",color:"dark_gray"}
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:lore_tmp cur append value {text:"+",color:"dark_gray",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:hud cur.extra append value {keybind:"key.sneak",color:"gold",bold:1b}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:lore_tmp cur append value {keybind:"key.sneak",color:"white",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players set #rm_first djzc191.tmp 0
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players remove #rm_mask djzc191.tmp 32
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rm_mask djzc191.tmp /= #two djzc191.const
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:hud cur.extra append value {text:"+",color:"dark_gray"}
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:lore_tmp cur append value {text:"+",color:"dark_gray",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:hud cur.extra append value {keybind:"key.forward",color:"gold",bold:1b}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:lore_tmp cur append value {keybind:"key.forward",color:"white",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players set #rm_first djzc191.tmp 0
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rm_mask djzc191.tmp /= #two djzc191.const
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:hud cur.extra append value {text:"+",color:"dark_gray"}
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:lore_tmp cur append value {text:"+",color:"dark_gray",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:hud cur.extra append value {keybind:"key.back",color:"gold",bold:1b}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:lore_tmp cur append value {keybind:"key.back",color:"white",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players set #rm_first djzc191.tmp 0
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rm_mask djzc191.tmp /= #two djzc191.const
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:hud cur.extra append value {text:"+",color:"dark_gray"}
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:lore_tmp cur append value {text:"+",color:"dark_gray",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:hud cur.extra append value {keybind:"key.left",color:"gold",bold:1b}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:lore_tmp cur append value {keybind:"key.left",color:"white",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players set #rm_first djzc191.tmp 0
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rm_mask djzc191.tmp /= #two djzc191.const
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:hud cur.extra append value {text:"+",color:"dark_gray"}
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:lore_tmp cur append value {text:"+",color:"dark_gray",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:hud cur.extra append value {keybind:"key.right",color:"gold",bold:1b}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:lore_tmp cur append value {keybind:"key.right",color:"white",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players set #rm_first djzc191.tmp 0
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rm_mask djzc191.tmp /= #two djzc191.const
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:hud cur.extra append value {text:"+",color:"dark_gray"}
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:lore_tmp cur append value {text:"+",color:"dark_gray",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:hud cur.extra append value {keybind:"key.jump",color:"gold",bold:1b}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:lore_tmp cur append value {keybind:"key.jump",color:"white",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players set #rm_first djzc191.tmp 0
# 位5已提前渲染并清零，此处仅消耗该位，保持位6（疾跑）的读取位置
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rm_mask djzc191.tmp /= #two djzc191.const
scoreboard players operation #rm_bit djzc191.tmp = #rm_mask djzc191.tmp
scoreboard players operation #rm_bit djzc191.tmp %= #two djzc191.const
scoreboard players operation #rm_mask djzc191.tmp /= #two djzc191.const
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:hud cur.extra append value {text:"+",color:"dark_gray"}
execute if score #rm_bit djzc191.tmp matches 1 if score #rm_first djzc191.tmp matches 0 run data modify storage djzc191:lore_tmp cur append value {text:"+",color:"dark_gray",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:hud cur.extra append value {keybind:"key.sprint",color:"gold",bold:1b}
execute if score #rm_bit djzc191.tmp matches 1 run data modify storage djzc191:lore_tmp cur append value {keybind:"key.sprint",color:"white",italic:false}
execute if score #rm_bit djzc191.tmp matches 1 run scoreboard players set #rm_first djzc191.tmp 0
