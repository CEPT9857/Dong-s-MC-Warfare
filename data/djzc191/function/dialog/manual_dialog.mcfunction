$dialog show @s \
 {\
    type:"minecraft:notice",\
    title:{\
        translate:"djzc191.ui.manual.title",\
        fallback:"191模拟器说明书 · QBZ-191",\
        color:"#F8FAFC",\
        bold:true\
    },\
    pause:false,\
    after_action:"close",\
    can_close_with_escape:true,\
    body:[\
        {\
            type:"minecraft:plain_message",\
            width:480,\
            contents:{\
                translate:"djzc191.ui.manual.body",\
                fallback:"【基础操作与枪身键位】\n  %1$s 开火 · %2$s 瞄准 · %3$s 换弹 · %4$s \
改装台\n  %5$s 快慢机（新发默认保险） · %6$s 检视\n  · 所有键位写入枪身NBT，\
武器掉落后仍沿用原配置\n\n【外弹道积分引擎（32位定点·对称取整）】\n  · 采用RK2中点法双子步积分（dt = 0.5 tick），\
定点对称取整降低负向整除偏置\n  · 叠加发射者伽利略动量（v = v0 + v_shooter）、重力g ≈ 9.8 m/s²与二次空气阻力\n  · \
由分段射线（0.4m/步）判定实体与掩体，最长追踪80秒（支持朝天射击落回）\n  · 伤害随末速动能平方衰减，并按GA 141-2010 \
1–7级防弹甲分层结算穿甲与减伤\n\n【ISA大气密度与流体阻力模型】\n  · 基准：1格=1m海拔差；1976 ISA标准海平面1013.25 hPa、\
ρ = 1.225 kg/m³，42段拟合在y=63输出约1012.5 hPa、ρ≈1.224 kg/m³\n  · \
高度分段：以1976美国标准大气分42段线性插值（地下段至-127m、0–11km每1000m、11–20km每500m、20–32km每1000m），\
dh≥32000沿用末段外推，真空仅太空群系\n  · 环境修正：雪原 ×1.05 / 雨林沼泽 ×1.15 / 沙漠 ×0.95；降雨低压 ρ×1.10 \
/ 雷暴 ρ×1.15\n  · 流体分支：入水（1000 kg/m³）约2.4m内失速，入熔岩（2800 kg/m³）约1.0m内骤停\n\n【弹匣、导气、\
刺刀与遥测】\n  · 耐久条即余弹，换弹优先：副手 > 背包余弹多 > 余弹少；无备匣时拔下当前弹匣并返还\n  · 三档导气：常规750 RPM / \
闭气半自动 / 高流800 RPM；表尺归零100–400m生效\n  · 手持QKC-191匕首形刺刀按 %4$s 快速上刺刀（装后禁射）；\
/trigger djzc191_telemetry 开关遥测",\
                color:"#CBD5E1",\
                with:[\
                    $(fire_comp),\
                    $(ads_comp),\
                    $(rel_comp),\
                    $(gs_comp),\
                    $(ext_comp),\
                    $(ins_comp)\
                ]\
            }\
        }\
        $(api_body)\
    ],\
    action:{\
        label:{\
            translate:"djzc191.ui.close",\
            fallback:"返回",\
            color:"#E2E8F0"\
        },\
        width:120\
    }\
 }
