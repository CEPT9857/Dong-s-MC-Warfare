$dialog show @s \
 {\
    type:"minecraft:multi_action",\
    pause:false,\
    columns:$(kb_columns),\
    can_close_with_escape:true,\
    title:{\
        translate:"djzc191.ui.kb.title",\
        fallback:"$(gun_name) · 专属键位自定义",\
        with:[\
            {\
                "text":"$(gun_name)"\
            }\
        ],\
        color:"#F8FAFC",\
        bold:true\
    },\
    body:[\
        {\
            type:"minecraft:plain_message",\
            width:500,\
            contents:{\
                translate:"djzc191.ui.kb.desc",\
                fallback:"所有键位焊在枪上了，敌人捡起也得按你的键位！",\
                color:"#94A3B8"\
            }\
        },\
        {\
            type:"minecraft:plain_message",\
            width:500,\
            contents:[\
                {\
                    translate:"djzc191.ui.kb.row.reload",\
                    fallback:"换弹    ",\
                    color:"#E2E8F0",\
                    bold:true\
                },\
                {\
                    keybind:"key.forward",\
                    color:"$(r_f_c)",\
                    bold:$(r_f_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.back",\
                    color:"$(r_b_c)",\
                    bold:$(r_b_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.left",\
                    color:"$(r_l_c)",\
                    bold:$(r_l_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.right",\
                    color:"$(r_r_c)",\
                    bold:$(r_r_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.jump",\
                    color:"$(r_j_c)",\
                    bold:$(r_j_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sneak",\
                    color:"$(r_s_c)",\
                    bold:$(r_s_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sprint",\
                    color:"$(r_c_c)",\
                    bold:$(r_c_b)\
                },\
                {\
                    text:"   ",\
                    color:"#334155"\
                },\
                {\
                    translate:"djzc191.ui.kb.rebind",\
                    fallback:"[ 换个键位 ]",\
                    color:"#38BDF8",\
                    bold:true,\
                    click_event:{\
                        action:"run_command",\
                        command:"/trigger djzc191_kb set 11"\
                    },\
                    hover_event:{\
                        action:"show_text",\
                        value:{\
                            translate:"djzc191.ui.kb.rebind.hover",\
                            fallback:"点击进入组合键录入界面",\
                            color:"#BAE6FD"\
                        }\
                    }\
                }\
            ]\
        },\
        {\
            type:"minecraft:plain_message",\
            width:500,\
            contents:[\
                {\
                    translate:"djzc191.ui.kb.row.inspect",\
                    fallback:"检视    ",\
                    color:"#E2E8F0",\
                    bold:true\
                },\
                {\
                    keybind:"key.forward",\
                    color:"$(i_f_c)",\
                    bold:$(i_f_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.back",\
                    color:"$(i_b_c)",\
                    bold:$(i_b_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.left",\
                    color:"$(i_l_c)",\
                    bold:$(i_l_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.right",\
                    color:"$(i_r_c)",\
                    bold:$(i_r_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.jump",\
                    color:"$(i_j_c)",\
                    bold:$(i_j_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sneak",\
                    color:"$(i_s_c)",\
                    bold:$(i_s_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sprint",\
                    color:"$(i_c_c)",\
                    bold:$(i_c_b)\
                },\
                {\
                    text:"   ",\
                    color:"#334155"\
                },\
                {\
                    translate:"djzc191.ui.kb.rebind",\
                    fallback:"[ 换个键位 ]",\
                    color:"#38BDF8",\
                    bold:true,\
                    click_event:{\
                        action:"run_command",\
                        command:"/trigger djzc191_kb set 12"\
                    },\
                    hover_event:{\
                        action:"show_text",\
                        value:{\
                            translate:"djzc191.ui.kb.rebind.hover",\
                            fallback:"点击进入组合键录入界面",\
                            color:"#BAE6FD"\
                        }\
                    }\
                }\
            ]\
        },\
        {\
            type:"minecraft:plain_message",\
            width:500,\
            contents:[\
                {\
                    translate:"djzc191.ui.kb.row.gunsmith",\
                    fallback:"改枪台  ",\
                    color:"#E2E8F0",\
                    bold:true\
                },\
                {\
                    keybind:"key.forward",\
                    color:"$(g_f_c)",\
                    bold:$(g_f_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.back",\
                    color:"$(g_b_c)",\
                    bold:$(g_b_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.left",\
                    color:"$(g_l_c)",\
                    bold:$(g_l_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.right",\
                    color:"$(g_r_c)",\
                    bold:$(g_r_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.jump",\
                    color:"$(g_j_c)",\
                    bold:$(g_j_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sneak",\
                    color:"$(g_s_c)",\
                    bold:$(g_s_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sprint",\
                    color:"$(g_c_c)",\
                    bold:$(g_c_b)\
                },\
                {\
                    text:"   ",\
                    color:"#334155"\
                },\
                {\
                    translate:"djzc191.ui.kb.rebind",\
                    fallback:"[ 换个键位 ]",\
                    color:"#38BDF8",\
                    bold:true,\
                    click_event:{\
                        action:"run_command",\
                        command:"/trigger djzc191_kb set 13"\
                    },\
                    hover_event:{\
                        action:"show_text",\
                        value:{\
                            translate:"djzc191.ui.kb.rebind.hover",\
                            fallback:"点击进入组合键录入界面",\
                            color:"#BAE6FD"\
                        }\
                    }\
                }\
            ]\
        },\
        {\
            type:"minecraft:plain_message",\
            width:500,\
            contents:[\
                {\
                    translate:"$(ext_key)",\
                    fallback:"$(ext_short)  ",\
                    color:"#E2E8F0",\
                    bold:true\
                },\
                {\
                    keybind:"key.forward",\
                    color:"$(e_f_c)",\
                    bold:$(e_f_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.back",\
                    color:"$(e_b_c)",\
                    bold:$(e_b_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.left",\
                    color:"$(e_l_c)",\
                    bold:$(e_l_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.right",\
                    color:"$(e_r_c)",\
                    bold:$(e_r_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.jump",\
                    color:"$(e_j_c)",\
                    bold:$(e_j_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sneak",\
                    color:"$(e_s_c)",\
                    bold:$(e_s_b)\
                },\
                {\
                    text:"  ",\
                    color:"#334155"\
                },\
                {\
                    keybind:"key.sprint",\
                    color:"$(e_c_c)",\
                    bold:$(e_c_b)\
                },\
                {\
                    text:"   ",\
                    color:"#334155"\
                },\
                {\
                    translate:"djzc191.ui.kb.rebind",\
                    fallback:"[ 换个键位 ]",\
                    color:"#38BDF8",\
                    bold:true,\
                    click_event:{\
                        action:"run_command",\
                        command:"/trigger djzc191_kb set 14"\
                    },\
                    hover_event:{\
                        action:"show_text",\
                        value:{\
                            translate:"djzc191.ui.kb.rebind.hover",\
                            fallback:"点击进入组合键录入界面",\
                            color:"#BAE6FD"\
                        }\
                    }\
                }\
            ]\
        }\
        $(kb_extra)\
        $(api_body)\
    ],\
    $(kb_inputs)\
    actions:[\
        {\
            label:{\
                translate:"djzc191.ui.kb.reset",\
                fallback:"恢复出厂默认",\
                color:"#F87171"\
            },\
            $(kb_action_width)\
            tooltip:{\
                translate:"djzc191.ui.kb.reset.hover",\
                fallback:"重置此枪所有自定义组合键为出厂设置",\
                color:"#FECACA"\
            },\
            action:{\
                type:"run_command",\
                command:"/trigger djzc191_kb set 6"\
            }\
        },\
        {\
            label:{\
                translate:"djzc191.ui.kb.back",\
                fallback:"返回枪匠台",\
                color:"#38BDF8"\
            },\
            $(kb_action_width)\
            tooltip:{\
                translate:"djzc191.ui.kb.back.hover",\
                fallback:"回到当前枪械的枪匠改装台",\
                color:"#BAE6FD"\
            },\
            action:{\
                type:"run_command",\
                command:"/trigger djzc191_kb set 7"\
            }\
        },\
        $(kb_done)\
        $(api_label)\
    ]\
 }
