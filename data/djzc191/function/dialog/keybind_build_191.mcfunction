# QBZ-191键位总览差异化片段：三列布局、鼠标布局选项与动态布局完成动作
data modify storage djzc191:kb_ui kb_columns set value 3
data modify storage djzc191:kb_ui kb_action_width set value "width:120,"
data modify storage djzc191:kb_ui kb_extra set value ""
$data modify storage djzc191:kb_ui kb_inputs set value 'inputs:[{type:"minecraft:single_option",key:"cm",width:380,label:{translate:"djzc191.ui.kb.layout",fallback:"鼠标布局",color:"green"},options:[{id:"51",display:{translate:"djzc191.ui.kb.ctrl.classic",fallback:"右键连射 / 左键开镜",color:"green"},initial:$(cm_i1)},{id:"50",display:{translate:"djzc191.ui.kb.ctrl.left",fallback:"左键开火 / 右键开镜",color:"#FBBF24"},initial:$(cm_i0)},{id:"52",display:{translate:"djzc191.ui.kb.ctrl_ie_hint",fallback:"交互实体左键全自动（实验性：点击启停，出BUG概不负责）",color:"#F97316"},initial:$(cm_i2)}]}],'
$data modify storage djzc191:kb_ui kb_done set value '{label:{translate:"djzc191.ui.kb.done",fallback:"完成",color:"green",bold:true},width:120,tooltip:{translate:"djzc191.ui.kb.done.hover",fallback:"保存所选鼠标布局并关闭面板",color:"#A7F3D0"},action:{type:"minecraft:dynamic/run_command",template:"$(command_template)"}}'
