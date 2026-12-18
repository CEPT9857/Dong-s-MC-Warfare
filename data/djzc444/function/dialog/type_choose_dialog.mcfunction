 $dialog show @s \
 {\
    type:"multi_action",\
    "pause": false,\
    title:[\
    {\
    "translate":"djzc.dialog.type_choose.title",\
    "fallback":"兵种选择系统",\
    "hover_event": {\
    "action": "show_text",\
    "value": {\
        "translate": "djzc.dialog.author_make",\
        "fallback": "%1$s 制作",\
        "with":[\
            {\
            "translate":"djzc.dialog.author1",\
            "fallback":"冬战制作组"\
            }\
        ]\
    }\
    }\
    }\
    ],\
    body:[\
    {\
        "type": "plain_message",\
        "width": 300,\
        "contents":[\
            {\
                "translate": "djzc.dialog.type_choose.body1",\
                "fallback": "兵种定位：",\
                "hover_event": {\
                    "action": "show_text",\
                    "value": {\
                        "translate": "djzc.dialog.type_choose.body1.desc",\
                        "fallback":"仅供参考喵～(∠・ω< )⌒★",\
                        "color": "light_purple"\
                    }\
                }\
            },\
            {\
                "text": "     "\
            },\
            {\
                "translate": "djzc.type_tjb",\
                "fallback": "突击兵",\
                "color": "gold",\
                "hover_event": {\
                    "action": "show_text",\
                    "value": {\
                        "translate": "djzc.type_tjb.desc",\
                        "fallback": "突击兵有厚重的装甲和强大的近战能力"\
                    }\
                }\
            },\
            {\
                "text": "     "\
            },\
            {\
                "translate": "djzc.type_zcb",\
                "fallback": "侦察兵",\
                "color": "light_purple",\
                "hover_event": {\
                    "action": "show_text",\
                    "value": {\
                        "translate": "djzc.type_zcb.desc",\
                        "fallback": "侦察兵可以对敌人进行强有力的远程火力打击"\
                    }\
                }\
            },\
            {\
                "text": "     "\
            },\
            {\
                "translate": "djzc.type_zyb",\
                "fallback": "支援兵",\
                "color": "green",\
                "hover_event": {\
                    "action": "show_text",\
                    "value": {\
                        "translate": "djzc.type_zyb.desc",\
                        "fallback": "适合新手：给队友回血，给敌人扣血，就这么简单。"\
                    }\
                }\
            },\
            {\
                "text": "     "\
            },\
            {\
                "translate": "djzc.type_hkb",\
                "fallback": "航空兵",\
                "color": "aqua",\
                "hover_event": {\
                    "action": "show_text",\
                    "value": {\
                        "translate": "djzc.type_hkb.desc",\
                        "fallback": "航空兵可以飞，也可以被防空兵打下来"\
                    }\
                }\
            }\
        ]\
    },\
    {\
    type:"plain_message",\
    contents:[\
        {\
            "translate": "djzc.dialog.time",\
            "fallback":"剩余时间："\
        },\
        {\
            "text":"$(minute)"\
        },\
        {\
            "translate": "djzc.dialog.time_minute",\
            "fallback":"分"\
        },\
        {\
            "text":"$(second)"\
        },\
        {\
            "translate": "djzc.dialog.time_second",\
            "fallback":"秒"\
        }\
    ]\
    },\
    {\
        "type": "plain_message",\
        "contents": [\
        {\
            "translate": "djzc.type_jzb",\
            "fallback": "近战兵",\
            "color":"$(jzb_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(jzb)",\
            "color":"$(jzb_color)"\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.type_jjs",\
            "fallback": "狙击手",\
            "color":"$(jjs_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(jjs)",\
            "color":"$(jjs_color)"\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.type_fkb",\
            "fallback": "防空兵",\
            "color":"$(fkb_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(fkb)",\
            "color":"$(fkb_color)"\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.type_ltjd",\
            "fallback": "航空兵",\
            "color":"$(ltjd_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(ltjd)",\
            "color":"$(ltjd_color)"\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.type_scj",\
            "fallback": "三叉戟兵",\
            "color":"$(scj_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(scj)",\
            "color":"$(scj_color)"\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.type_yqb",\
            "fallback": "游骑兵",\
            "color":"$(yqb_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(yqb)",\
            "color":"$(yqb_color)"\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.type_ggne",\
            "fallback": "干员·冈格尼尔",\
            "color":"$(ggne_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(ggne)",\
            "color":"$(ggne_color)"\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.type_bzb",\
            "fallback": "板载兵",\
            "color":"$(bzb_color)"\
        },\
        {\
            "translate": "djzc.dialog.type_manage.status_bar.value.$(bzb)",\
            "color":"$(bzb_color)"\
        }\
$(type_choose_status_bar_api)\
        ]\
    },\
    {\
        "type": "plain_message",\
        "contents": \
        {\
            "translate": "djzc.dialog.tp_system",\
            "fallback": "点击访问传送系统",\
            "color": "light_purple",\
            "underlined": true,\
            "click_event": {\
                "action": "run_command",\
                "command":"trigger djzc.option set 16"\
            }\
        }\
    }\
$(type_choose_body_api)\
    ],\
    "columns": 4,\
    "actions": [\
        {\
            "label":{\
                "translate": "djzc.type_jzb",\
                "fallback": "近战兵",\
                "color": "gold"\
            },\
            "tooltip": {\
                "translate": "djzc.type_jzb.desc",\
                "fallback": "传统的盾斧剑兵种，适合热血的狂战士"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 1"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.type_jjs",\
                "fallback": "狙击手",\
                "color":"light_purple"\
            },\
            "tooltip": {\
                "translate": "djzc.type_jjs.desc",\
                "fallback": "配备大威力弓箭，一箭一个小朋友"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 2"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.type_fkb",\
                "fallback": "防空兵",\
                "color":"green"\
            },\
            "tooltip": {\
                "translate": "djzc.type_fkb.desc",\
                "fallback": "拥有%1$s和%2$s，也可以对着地面扫射",\
                "with": [\
                    {\
                        "translate": "djzc.sanlian3",\
                        "fallback": "一键三连·MKIII",\
                        "color": "aqua",\
                        "italic": true\
                    },\
                    {\
                        "translate": "djzc.missile_ga",\
                        "fallback": "地空导弹发射器",\
                        "color": "aqua",\
                        "italic": true\
                    }\
                ]\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 3"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.type_ltjd",\
                "fallback": "航空兵",\
                "color":"aqua"\
            },\
            "tooltip": {\
                "translate": "djzc.type_ltjd.desc",\
                "fallback": "可以飞起来，并使用导弹进行战斗"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 4"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.type_scj",\
                "fallback": "三叉戟兵",\
                "color":"gold"\
            },\
            "tooltip": {\
                "translate": "djzc.type_scj.desc",\
                "fallback": "可能只是拿着%1$s的近战兵而已",\
                "with": [\
                    {\
                        "translate": "entity.minecraft.trident"\
                    }\
                ]\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 5"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.type_yqb",\
                "fallback": "游骑兵",\
                "color": "light_purple"\
            },\
            "tooltip": {\
                "translate": "djzc.type_yqb.desc",\
                "fallback": "拥有特色武器%1$s，重要的是，他很快",\
                "with": [\
                    {\
                        "translate": "djzc.spear_yqb",\
                        "fallback": "骑兵枪MK.IV",\
                        "color": "aqua",\
                        "italic": true\
                    }\
                ]\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 6"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.type_ggne",\
                "fallback": "干员·冈格尼尔",\
                "color":"green"\
            },\
            "tooltip": {\
                "translate": "djzc.type_ggne.desc",\
                "fallback": "%1$s",\
                "with": [\
                    {\
                        "translate": "djzc.trident_ggne.desc",\
                        "fallback": "贯穿一切，抵抗命运",\
                        "color": "aqua",\
                        "italic": true\
                    }\
                ],\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 7"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.type_bzb",\
                "fallback": "板载兵",\
                "color":"aqua"\
            },\
            "tooltip":{\
                "translate": "djzc.type_bzb.desc",\
                "fallback": "他的历史原型不太光彩，你会变成一只萤火虫。"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "trigger djzc.type_choose set 8"\
            }\
        }\
$(type_choose_label_api)\
    ]\
 }