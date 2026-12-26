# 兵工装配台原生 Dialog 面板（20 式枪族全拆分组件）
$dialog show @s \
 {\
    type:"minecraft:multi_action",\
    pause:false,\
    columns:2,\
    can_close_with_escape:true,\
    title:{\
        translate:"djzc191.ui.asm.title",\
        fallback:"191模拟器 | 兵工装配台",\
        color:"#F8FAFC",\
        bold:true\
    },\
    body:[\
        {\
            type:"minecraft:plain_message",\
            width:540,\
            contents:{\
                translate:"djzc191.ui.asm.intro",\
                fallback:"手持任意20式枪族组件或弹匣右键锻造台即可打开本面板  仅消耗自定义组件与弹匣",\
                color:"#94A3B8"\
            }\
        },\
        {\
            type:"minecraft:plain_message",\
            width:540,\
            contents:[\
                "",\
                {\
                    translate:"djzc191.ui.asm.qbz191_hdr",\
                    fallback:"【QBZ-191自动步枪】  ",\
                    color:"#FBBF24",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.assemble",\
                    fallback:"[ 装配 ]",\
                    color:"$(ok191_c)",\
                    bold:true,\
                    click_event:{\
                        action:"run_command",\
                        command:"/trigger djzc191_asm set 2"\
                    },\
                    hover_event:{\
                        action:"show_text",\
                        value:{\
                            translate:"djzc191.ui.asm.assemble_191.hover",\
                            fallback:"点击装配QBZ-191自动步枪",\
                            color:"#FBBF24"\
                        }\
                    }\
                },\
                {\
                    translate:"djzc191.ui.asm.p191.barrel",\
                    fallback:"\n  191枪管 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(b191_n)",\
                    color:"$(b191_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p191.handguard",\
                    fallback:"/1)  |  191护木 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(hg191_n)",\
                    color:"$(hg191_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p191.upper",\
                    fallback:"/1)\n  191上机匣 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(u191_n)",\
                    color:"$(u191_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p191.lower",\
                    fallback:"/1)  |  191下机匣(含缓冲管) ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(l191_n)",\
                    color:"$(l191_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p191.bolt",\
                    fallback:"/1)\n  191自动机 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(bl191_n)",\
                    color:"$(bl191_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p191.stock",\
                    fallback:"/1)  |  191伸缩枪托 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(s191_n)",\
                    color:"$(s191_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p191.mag",\
                    fallback:"/1)\n  5.8mm30发弹匣 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(m58_n)",\
                    color:"$(m58_c)",\
                    bold:true\
                },\
                {\
                    text:"/1)",\
                    color:"#CBD5E1"\
                }\
            ]\
        },\
        {\
            type:"minecraft:plain_message",\
            width:540,\
            contents:[\
                "",\
                {\
                    translate:"djzc191.ui.asm.qbu201_hdr",\
                    fallback:"【QBU-201反器材狙击步枪】  ",\
                    color:"#C084FC",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.assemble",\
                    fallback:"[ 装配 ]",\
                    color:"$(ok201_c)",\
                    bold:true,\
                    click_event:{\
                        action:"run_command",\
                        command:"/trigger djzc191_asm set 3"\
                    },\
                    hover_event:{\
                        action:"show_text",\
                        value:{\
                            translate:"djzc191.ui.asm.assemble_201.hover",\
                            fallback:"点击装配QBU-201反器材狙击步枪",\
                            color:"#C084FC"\
                        }\
                    }\
                },\
                {\
                    translate:"djzc191.ui.asm.p201.barrel",\
                    fallback:"\n  201重型枪管 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(b201_n)",\
                    color:"$(b201_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p201.bolt",\
                    fallback:"/1)  |  201旋转后拉枪机 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(bl201_n)",\
                    color:"$(bl201_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p201.receiver",\
                    fallback:"/1)\n  201重型机匣 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(r201_n)",\
                    color:"$(r201_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p201.stock",\
                    fallback:"/1)  |  201侧折枪托 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(s201_n)",\
                    color:"$(s201_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p201.mag",\
                    fallback:"/1)\n  12.7mm5发弹匣 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(m127_n)",\
                    color:"$(m127_c)",\
                    bold:true\
                },\
                {\
                    translate:"djzc191.ui.asm.p201.spyglass",\
                    fallback:"/1)  |  望远镜 ×1 (",\
                    color:"#CBD5E1"\
                },\
                {\
                    text:"$(spy_n)",\
                    color:"$(spy_c)",\
                    bold:true\
                },\
                {\
                    text:"/1)",\
                    color:"#CBD5E1"\
                }\
            ]\
        }\
        $(api_body)\
    ],\
    actions:[\
        {\
            label:{\
                translate:"djzc191.ui.asm.refresh",\
                fallback:"刷新材料计数",\
                color:"#38BDF8"\
            },\
            action:{\
                type:"run_command",\
                command:"/trigger djzc191_asm set 1"\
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
                command:"/trigger djzc191_asm set 0"\
            }\
        }\
        $(api_label)\
    ]\
 }
