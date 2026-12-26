$dialog show @s \
 {\
    type:"minecraft:multi_action",\
    pause:false,\
    columns:2,\
    can_close_with_escape:true,\
    title:{\
        translate:"djzc191.ui.manual.qbu201.title",\
        fallback:"191模拟器说明书 · QBU-201",\
        color:"#F8FAFC",\
        bold:true\
    },\
    body:[\
        {\
            type:"minecraft:plain_message",\
            width:480,\
            contents:{\
                translate:"djzc191.ui.manual.qbu201.intro",\
                fallback:"QBU-201栓动反器材狙击步枪\n12.7×108mm DBT-201 · 初速825 m/s · \
5发弹匣 · 智能加热双倍镜（2× / 10×） · 默认保险开启",\
                color:"#FBBF24",\
                bold:true\
            }\
        },\
        {\
            type:"minecraft:plain_message",\
            width:480,\
            contents:[\
                "",\
                {\
                    translate:"djzc191.ui.manual.qbu201.basic1",\
                    fallback:"【基本操作（主副手通用）】\n· 新发/合成默认处于保险状态，请先按 ",\
                    color:"#CBD5E1"\
                },\
                $(fm_comp),\
                {\
                    translate:"djzc191.ui.manual.qbu201.safety_key",\
                    fallback:" 切换保险，或按 ",\
                    color:"#CBD5E1"\
                },\
                $(gs_comp),\
                {\
                    translate:"djzc191.ui.manual.qbu201.basic2",\
                    fallback:" 打开改枪台解除保险\n· ",\
                    color:"#CBD5E1"\
                },\
                {\
                    keybind:"key.attack",\
                    color:"#38BDF8",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.manual.qbu201.basic3",\
                    fallback:" 腰射击发 · ",\
                    color:"#CBD5E1"\
                },\
                {\
                    keybind:"key.use",\
                    color:"#38BDF8",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.manual.qbu201.basic4",\
                    fallback:" 按住瞄准（智能镜10× / 2×上沿导轨 / QMK-171A 3× / 裸导轨）\n· \
瞄准期间按 ",\
                    color:"#CBD5E1"\
                },\
                $(ext201_comp),\
                {\
                    translate:"djzc191.ui.manual.qbu201.basic5",\
                    fallback:" 击发 · ",\
                    color:"#CBD5E1"\
                },\
                $(rel_comp),\
                {\
                    translate:"djzc191.ui.manual.qbu201.basic6",\
                    fallback:" 换弹（无备匣时拔下并返还弹匣） · ",\
                    color:"#CBD5E1"\
                },\
                $(ins_comp),\
                {\
                    translate:"djzc191.ui.manual.qbu201.basic7",\
                    fallback:" 检视",\
                    color:"#CBD5E1"\
                }\
            ]\
        },\
        {\
            type:"minecraft:plain_message",\
            width:480,\
            contents:{\
                translate:"djzc191.ui.manual.qbu201.ballistics",\
                fallback:"【外弹道积分与连续归零算法】\n· RK2中点法双子步积分（dt = 0.5 tick），\
叠加发射者伽利略动量、重力g ≈ 9.8 m/s²与二次空气阻力\n· 0.4m/步分段射线，最长追踪80秒；/trigger \
djzc191_telemetry开关命中遥测\n· 100m–1500m表尺归零采用29档仰角查表（50m一档），按档位补偿超远程下坠\n· \
满初速末动能伤害48.0 HP，按GA 141-2010 1–7级防弹甲分层结算，最高减伤38%",\
                color:"#CBD5E1"\
            }\
        },\
        {\
            type:"minecraft:plain_message",\
            width:480,\
            contents:{\
                translate:"djzc191.ui.manual.qbu201.atmos",\
                fallback:"【ISA大气密度与流体阻力】\n· 基准：1格=1m海拔差；1976 ISA标准海平面1013.25 \
hPa、ρ = 1.225 kg/m³，42段拟合在y=63输出约1012.5 hPa、ρ≈1.224 kg/m³（每升高100m气压约降11.5 hPa、\
密度降~0.93%）；地下y<63增压致密\n· 群系/天气修正：雪原 ×1.05、雨林/沼泽 ×1.15、沙漠 ×0.95；降雨 ρ×1.10、雷暴 \
ρ×1.15\n· 入水（1000 kg/m³）与熔岩（2800 kg/m³）触发高阻骤停",\
                color:"#CBD5E1"\
            }\
        },\
        {\
            type:"minecraft:plain_message",\
            width:480,\
            contents:{\
                translate:"djzc191.ui.manual.qbu201.mag",\
                fallback:"【弹匣压弹与专属键位】\n· 12.7mm弹匣配狙击弹长按右键逐发压弹，配空手长按右键逐发退弹；\
所有键位焊在枪身NBT上",\
                color:"#94A3B8"\
            }\
        }\
        $(api_body)\
    ],\
    actions:[\
        {\
            label:{\
                translate:"djzc191.ui.kb.back",\
                fallback:"返回枪匠台",\
                color:"#38BDF8"\
            },\
            action:{\
                type:"run_command",\
                command:"/trigger djzc191_q201_ui set 5"\
            }\
        },\
        {\
            label:{\
                translate:"djzc191.ui.asm.close",\
                fallback:"关闭",\
                color:"#94A3B8"\
            },\
            action:{\
                type:"run_command",\
                command:"/trigger djzc191_q201_ui set 8"\
            }\
        }\
        $(api_label)\
    ]\
 }
