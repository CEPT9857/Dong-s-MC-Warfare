# QBU-201 状态栏模式段（开镜）：快慢机徽标 + 倍率与击发键位组件（with storage djzc191:hud）
$data modify storage djzc191:hud hud_mode set value {text:"$(q201_sf_badge)",color:"$(q201_sf_col)",bold:true,extra:[{text:"  ·  ",color:"dark_gray",bold:false},{"translate":"djzc191.hud.q201_scope_fire","fallback":"%1$s 瞄准 [%2$s 击发]","color":"gold","bold":false,"with":[{"text":"$(q201_sc_lbl)"},$(ext201_comp)]}]}
