$dialog show @s \
{\
    "type":"multi_action",\
    "pause": false,\
    "title":[\
    {\
    "translate": "djzc.dialog.op",\
    "fallback":"冬战管理用书",\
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
    "body":[\
    {\
        "type": "plain_message",\
        "contents": \
        {\
            "translate": "djzc.dialog.wiki.back_userbook",\
            "fallback": "返回%1$s",\
            "with": [{"translate":"djzc.book_userbook","fallback":"冬战成员用书","color":"aqua","italic":true}],\
            "click_event": {\
                "action": "run_command",\
                "command":"trigger djzc.option set 15"\
            }\
        }\
    },\
    {\
        "type": "plain_message",\
        "contents": \
        {\
            "translate": "djzc.dialog.tp_system",\
            "fallback": "点击访问%1$s",\
            "with": [\
                {\
                    "translate": "djzc.dialog.tp_system.title",\
                    "fallback": "传送系统"\
                }\
            ],\
            "color":"light_purple",\
            "underlined": true,\
            "click_event": {\
                "action": "run_command",\
                "command":"trigger djzc.option set 16"\
            }\
        }\
    },\
    {\
        "type": "plain_message",\
        "contents": \
        [\
        {\
            "translate":"djzc.dialog.type_manage.title",\
            "fallback": "兵种管理系统",\
            "underlined": true,\
            "click_event": {\
                "action": "run_command",\
                "command":"trigger djzc.option set 17"\
            }\
        },\
        {\
            "text": " | ",\
            "underlined": false,\
        },\
        {\
            "translate":"djzc.dialog.test_dummy.title",\
            "fallback": "测试假人控制台",\
            "underlined": true,\
            "click_event": {\
                "action": "run_command",\
                "command":"trigger djzc.option set 20"\
            }\
        },\
        {\
            "text": " | ",\
            "underlined": false\
        },\
        {\
            "translate":"djzc.dialog.op.simulator_191",\
            "fallback": "191模拟器",\
            "underlined": true,\
            "click_event": {\
                "action": "run_command",\
                "command":"function djzc191:dialog/panel_core"\
            }\
        }\
        ]\
    },\
    {\
        "type": "plain_message",\
        "contents": [\
        {\
            "translate": "djzc.dialog.op.status_bar.boost",\
            "fallback": "Boost",\
            "color":"$(boost_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.value.$(boost)",\
            "color":"$(boost_color)",\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.debug",\
            "fallback": "debug",\
            "color":"$(debug_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.value.$(debug)",\
            "color":"$(debug_color)",\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.api_mode",\
            "fallback": "API模式",\
            "color":"$(api_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.api_mode.$(api)",\
            "color":"$(api_color)",\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.gameflow",\
            "fallback": "游戏进程",\
            "color":"$(gameflow_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.value.$(gameflow)",\
            "color":"$(gameflow_color)",\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.harmony",\
            "fallback": "和谐冬战",\
            "color":"$(harmony_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.value.$(harmony)",\
            "color":"$(harmony_color)",\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.missile_mode",\
            "fallback": "导弹制导模式",\
            "color":"$(missile_mode_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.missile_mode.$(missile_mode)",\
            "color":"$(missile_mode_color)",\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.track_type",\
            "fallback": "导弹目标判定",\
            "color":"$(track_type_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.track_type.$(track_type)",\
            "color":"$(track_type_color)",\
        },\
        {\
            "text": " | "\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.ciallo_reply",\
            "fallback": "Ciallo回复",\
            "color":"$(ciallo_reply_color)",\
        },\
        {\
            "translate": "djzc.dialog.op.status_bar.ciallo_reply.$(ciallo_reply)",\
            "color":"$(ciallo_reply_color)",\
        }\
        ]\
    }\
$(op_body_api)\
    ],\
    "columns": 2,\
    "actions": [\
        {\
            "label":{\
                "translate": "djzc.dialog.op.boost",\
                "fallback": "启用Boost",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc444:option/boost"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.unboost",\
                "fallback": "关闭Boost",\
                "color":"red"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc444:option/unboost"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.debug",\
                "fallback": "启用debug",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "scoreboard players set debug djzc.option 1"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.undebug",\
                "fallback": "关闭debug",\
                "color":"red"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "scoreboard players set debug djzc.option 0"\
            }\
            \
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.ext_mode",\
                "fallback": "切换到扩展模式",\
                "color":"yellow"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc999:initialize"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.compat_mode",\
                "fallback": "切换到兼容模式",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "scoreboard players set api djzc.option 0"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.start",\
                "fallback": "强制启动冬战",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc444:game/start"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.stop",\
                "fallback": "中止冬战",\
                "color":"red"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc444:game/end_custom"\
            }\
            \
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.harmony",\
                "fallback": "和谐冬战",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc444:option/do_harmony"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.harmony",\
                "fallback": "和谐冬战",\
                "color":"red"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc444:option/no_harmony"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.missile_vector",\
                "fallback": "向量法制导",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc666:option/do_missile_vector"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.missile_tp",\
                "fallback": "TP瞬移制导",\
                "color":"yellow"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc666:option/do_missile_tp"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.track_predicate",\
                "fallback": "Predicate目标判定",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc666:option/do_track_predicate"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.track_tag",\
                "fallback": "Tag目标判定",\
                "color":"yellow"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "function djzc666:option/do_track_tag"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.ciallo_reply_param",\
                "fallback": "Ciallo回复：参数化(0721得分法)",\
                "color":"green"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "scoreboard players set ciallo_reply djzc.option 0"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.dialog.op.ciallo_reply_full",\
                "fallback": "Ciallo回复：100%%+21",\
                "color":"yellow"\
            },\
            "action": {\
                "type": "run_command",\
                "command": "scoreboard players set ciallo_reply djzc.option 1"\
            }\
        },\
        {\
            "label":{\
                "translate": "djzc.api.config.entry",\
                "fallback": "示例Addon设置",\
                "color":"white",\
                "bold":true,\
                "underlined":true\
            },\
            "action": {\
                "type": "show_dialog",\
                "dialog": "djzc999:op"\
            }\
        }\
$(op_label_api)\
    ]\
 }