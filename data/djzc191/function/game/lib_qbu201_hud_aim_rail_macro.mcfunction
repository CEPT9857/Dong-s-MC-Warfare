# QBU-201 状态栏模式段（裸导轨瞄准）：快慢机徽标 + 击发键位组件（with storage djzc191:hud）
$data modify storage djzc191:hud hud_mode set value {text:"$(q201_sf_badge)",color:"$(q201_sf_col)",bold:true,extra:[{text:"  ·  ",color:"dark_gray",bold:false},{"translate":"djzc191.hud.q201_rail_fire","fallback":"裸导轨瞄准 [%1$s 击发]","color":"gold","bold":false,"with":[$(ext201_comp)]}]}
