$dialog show @s \
{\
  "type": "multi_action",\
  "pause": false,\
  "columns": 3,\
  "title": [\
    {\
      "translate": "djzc.dialog.test_dummy.title",\
      "fallback": "测试假人控制台",\
      "color": "gold",\
      "bold": true\
    }\
  ],\
  "body": [\
    {\
      "type": "plain_message",\
      "width": 440,\
      "contents": {\
        "translate": "djzc.dialog.test_dummy.status.$(sel_state)",\
        "fallback": "当前目标：假人%1$s号  当前队伍：%2$s  当前兵种：%3$s",\
        "color": "gray",\
        "with": [\
          {"text": "$(uid)"},\
          {\
            "translate": "djzc.dialog.test_dummy.team.$(team)",\
            "fallback": "无队伍",\
            "color": "$(team_color)"\
          },\
          {\
            "translate": "djzc.type_$(type)",\
            "fallback": "无兵种"\
          },\
          {\
            "keybind": "key.use",\
            "color": "gold"\
          }\
        ]\
      }\
    },\
    {\
      "type": "plain_message",\
      "width": 440,\
      "contents": [\
        {\
          "translate": "djzc.dialog.test_dummy.hp",\
          "fallback": "生命值：%1$s.%2$s/%3$s",\
          "color": "yellow",\
          "with": ["$(hi)", "$(hd)", "$(hm)"]\
        },\
        {"text": "  "},\
        {"translate": "djzc.dialog.test_dummy.slot.head", "fallback": "头盔"},\
        {"text": "●", "color": "$(head_color)"},\
        {"text": "  "},\
        {"translate": "djzc.dialog.test_dummy.slot.chest", "fallback": "胸甲"},\
        {"text": "●", "color": "$(chest_color)"},\
        {"text": "  "},\
        {"translate": "djzc.dialog.test_dummy.slot.legs", "fallback": "护腿"},\
        {"text": "●", "color": "$(legs_color)"},\
        {"text": "  "},\
        {"translate": "djzc.dialog.test_dummy.slot.feet", "fallback": "靴子"},\
        {"text": "●", "color": "$(feet_color)"},\
        {"text": "  "},\
        {"translate": "djzc.dialog.test_dummy.slot.mainhand", "fallback": "主手"},\
        {"text": "●", "color": "$(mainhand_color)"},\
        {"text": "  "},\
        {"translate": "djzc.dialog.test_dummy.slot.offhand", "fallback": "副手"},\
        {"text": "●", "color": "$(offhand_color)"}\
      ]\
    },\
    {\
      "type": "plain_message",\
      "width": 440,\
      "contents": [\
        {\
          "translate": "djzc.dialog.test_dummy.spawner_mode.1",\
          "fallback": "模式1：复制玩家位置、视角、状态和皮肤，原地摆放假人",\
          "color": "yellow"\
        },\
        {"text": "  "},\
        {\
          "translate": "djzc.dialog.test_dummy.spawner_mode.2",\
          "fallback": "模式2：沿视线进行方块射线检测，在射线尽头摆放假人",\
          "color": "aqua"\
        },\
        {"text": "  "},\
        {\
          "translate": "djzc.dialog.test_dummy.spawner_mode.3",\
          "fallback": "模式3：沿视线3格内进行方块射线检测，在近距离凭空摆放假人",\
          "color": "green"\
        }\
      ]\
    },\
    {\
      "type": "plain_message",\
      "width": 440,\
      "contents": {\
        "translate": "djzc.msg.test_dummy.spawner_mode.$(mode_ini)",\
        "fallback": "假人召唤器模式%1$s",\
        "with": ["$(mode_ini)"],\
        "color": "yellow"\
      }\
    },\
    {\
      "type": "plain_message",\
      "width": 440,\
      "contents": {\
        "translate": "djzc.dialog.test_dummy.spawner_body",\
        "fallback": "拖动滑块选择生命值和模式，点「保存配置」应用到选中假人并保存模式；没有选中假人时，点兵种按钮会用当前生命值和召唤器模式放置假人并选中。%1$s召唤器会按选中假人的生命上限、兵种和装备生成假人。",\
        "color": "gray",\
        "with": [\
          {\
            "keybind": "key.attack",\
            "color": "gold"\
          }\
        ]\
      }\
    },\
    {\
      "type": "plain_message",\
      "width": 440,\
      "contents": {\
        "translate": "djzc.dialog.test_dummy.hint",\
        "fallback": "点击按钮执行操作，操作完成后自动刷新本界面。",\
        "color": "gray"\
      }\
    }\
$(test_dummy_body_api)\
  ],\
  "inputs": [\
    {\
      "type": "minecraft:number_range",\
      "key": "hp",\
      "label": {\
        "translate": "djzc.dialog.test_dummy.hp_range",\
        "fallback": "假人生命值"\
      },\
      "start": 10,\
      "end": 200,\
      "step": 20,\
      "initial": $(hp_ini)\
    },\
    {\
      "key": "team_sel",\
      "type": "single_option",\
      "label": {\
        "translate": "djzc.dialog.test_dummy.team_label",\
        "fallback": "假人队伍"\
      },\
      "options": [\
        {\
          "id": "0",\
          "display": {\
            "translate": "djzc.dialog.test_dummy.team.none",\
            "fallback": "无队伍",\
            "color": "gray"\
          },\
          "initial": $(team_none_ini)\
        },\
        {\
          "id": "1",\
          "display": {\
            "translate": "djzc.dialog.test_dummy.team.CT",\
            "fallback": "CT（蓝方）",\
            "color": "dark_aqua"\
          },\
          "initial": $(team_ct_ini)\
        },\
        {\
          "id": "2",\
          "display": {\
            "translate": "djzc.dialog.test_dummy.team.T",\
            "fallback": "T（红方）",\
            "color": "dark_red"\
          },\
          "initial": $(team_t_ini)\
        }\
      ]\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "mode",\
      "label": {\
        "translate": "djzc.dialog.test_dummy.spawner_mode_label",\
        "fallback": "假人召唤器模式"\
      },\
      "start": 1,\
      "end": 3,\
      "step": 1,\
      "initial": $(mode_ini)\
    }\
  ],\
  "actions": [\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.spawner_give", "fallback": "领取假人召唤器", "color": "gold"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 25"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.heal_all", "fallback": "回满全部假人", "color": "green"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 23"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.clear", "fallback": "清除全部假人", "color": "red"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 24"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.equip_from_hand", "fallback": "%1$s←主手", "with": [{"translate": "djzc.dialog.test_dummy.slot.head", "fallback": "头盔"}], "color": "$(head_color)"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.equip_from_hand.tip", "fallback": "将主手物品放入假人对应装备槽", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 1"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.equip_from_hand", "fallback": "%1$s←主手", "with": [{"translate": "djzc.dialog.test_dummy.slot.chest", "fallback": "胸甲"}], "color": "$(chest_color)"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.equip_from_hand.tip", "fallback": "将主手物品放入假人对应装备槽", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 2"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.equip_from_hand", "fallback": "%1$s←主手", "with": [{"translate": "djzc.dialog.test_dummy.slot.legs", "fallback": "护腿"}], "color": "$(legs_color)"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.equip_from_hand.tip", "fallback": "将主手物品放入假人对应装备槽", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 3"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.equip_from_hand", "fallback": "%1$s←主手", "with": [{"translate": "djzc.dialog.test_dummy.slot.feet", "fallback": "靴子"}], "color": "$(feet_color)"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.equip_from_hand.tip", "fallback": "将主手物品放入假人对应装备槽", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 4"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.equip_from_hand", "fallback": "%1$s←主手", "with": [{"translate": "djzc.dialog.test_dummy.slot.mainhand", "fallback": "主手"}], "color": "$(mainhand_color)"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.equip_from_hand.tip", "fallback": "将主手物品放入假人对应装备槽", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 5"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.equip_from_hand", "fallback": "%1$s←主手", "with": [{"translate": "djzc.dialog.test_dummy.slot.offhand", "fallback": "副手"}], "color": "$(offhand_color)"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.equip_from_hand.tip", "fallback": "将主手物品放入假人对应装备槽", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 6"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.copy_from_player", "fallback": "复制玩家装备", "color": "gold"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.copy_from_player.tip", "fallback": "将玩家当前的头盔、胸甲、护腿、靴子、主手、副手复制给假人", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 7"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.copy_to_player", "fallback": "假人装备给玩家", "color": "yellow"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.copy_to_player.tip", "fallback": "用假人对应槽位的装备覆盖玩家当前的装备槽", "color": "gray"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 8"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.clear_equip", "fallback": "清空假人装备", "color": "red"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 9"}\
    },\
    {\
      "label": {"translate": "djzc.type_none", "fallback": "无兵种", "color": "gray"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_0)"}\
    },\
    {\
      "label": {"translate": "djzc.type_jzb", "fallback": "近战兵", "color": "gold"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_1)"}\
    },\
    {\
      "label": {"translate": "djzc.type_jjs", "fallback": "狙击手", "color": "light_purple"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_2)"}\
    },\
    {\
      "label": {"translate": "djzc.type_fkb", "fallback": "防空兵", "color": "green"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_3)"}\
    },\
    {\
      "label": {"translate": "djzc.type_ltjd", "fallback": "航空兵", "color": "aqua"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_4)"}\
    },\
    {\
      "label": {"translate": "djzc.type_scj", "fallback": "三叉戟兵", "color": "gold"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_5)"}\
    },\
    {\
      "label": {"translate": "djzc.type_yqb", "fallback": "游骑兵", "color": "light_purple"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_6)"}\
    },\
    {\
      "label": {"translate": "djzc.type_ggne", "fallback": "干员·冈格尼尔", "color": "green"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_7)"}\
    },\
    {\
      "label": {"translate": "djzc.type_bzb", "fallback": "板载兵", "color": "aqua"},\
      "tooltip": {"translate": "djzc.dialog.test_dummy.type_tip", "fallback": "有选中假人时将其兵种改为该兵种；没有选中假人时用当前生命值和召唤器模式放置该兵种的假人并选中", "color": "gray"},\
      "action": {"type": "dynamic/run_command", "template": "$(template_type_8)"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.heal", "fallback": "回满假人血量", "color": "green"},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 10"}\
    },\
    {\
      "label": {"translate": "djzc.dialog.test_dummy.remove", "fallback": "移除该假人", "color": "red", "bold": true},\
      "action": {"type": "run_command", "command": "trigger djzc.test_dummy set 14"}\
    }\
$(test_dummy_label_api)\
  ],\
  "exit_action": {\
    "label": {"translate": "djzc.dialog.test_dummy.spawner_apply", "fallback": "保存配置", "color": "gold"},\
    "action": {"type": "dynamic/run_command", "template": "$(template_save_config)"}\
  }\
}
