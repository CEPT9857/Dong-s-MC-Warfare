# QBZ-191(djzc191)初始化与计分板注册
scoreboard objectives add djzc191.init dummy
scoreboard objectives add djzc191.state dummy
scoreboard objectives add djzc191.frame dummy
scoreboard objectives add djzc191.ammo dummy
scoreboard objectives add djzc191.aim_lock dummy
scoreboard objectives add djzc191.ad_held dummy
scoreboard objectives add djzc191.gas dummy
scoreboard objectives add djzc191.firemode dummy
# firemode: 0=保险, 1=单点, 2=全自动
scoreboard objectives add djzc191.burst_rem dummy
scoreboard objectives add djzc191.ie_auto dummy
scoreboard objectives add djzc191.rpm_cd dummy
scoreboard objectives add djzc191.rpm_step dummy
scoreboard objectives add djzc191.parity dummy
scoreboard objectives add djzc191.warn_cd dummy
scoreboard objectives add djzc191.rc_tick dummy
scoreboard objectives add djzc191.semi_lock dummy
scoreboard objectives add djzc191.tmp dummy
# v8新增：刺刀原子化装卸、3倍光学缩放状态与甲弹对抗计分板
scoreboard objectives add djzc191.has_space dummy
scoreboard objectives add djzc191.bayo_cnt dummy
scoreboard objectives add djzc191.cur_bayo dummy
scoreboard objectives add djzc191.zoom_mode dummy
scoreboard objectives add djzc191_apply trigger
scoreboard objectives add djzc191_gas trigger
scoreboard objectives add djzc191_firemode trigger
scoreboard objectives add djzc191_inspect trigger
# 真实外弹道引擎计分板、归零表尺、后坐力魔咒与定点数常量
scoreboard objectives add djzc191.zero dummy
scoreboard objectives add djzc191_zero trigger
scoreboard objectives add djzc191_bayo trigger
scoreboard objectives add djzc191_supp trigger
scoreboard objectives add djzc191_grip trigger
scoreboard objectives add djzc191_scope trigger
scoreboard objectives add djzc191.recoil_kick dummy
scoreboard objectives add djzc191.p_uid dummy
scoreboard objectives add djzc191.telemetry dummy
scoreboard objectives add djzc191_telemetry trigger
scoreboard objectives add djzc191.b_vx dummy
scoreboard objectives add djzc191.b_vy dummy
scoreboard objectives add djzc191.b_vz dummy
scoreboard objectives add djzc191.b_owner dummy
scoreboard objectives add djzc191.b_age dummy
scoreboard objectives add djzc191.b_dist dummy
scoreboard objectives add djzc191.b_water dummy
scoreboard objectives add djzc191.target_t dummy
# 定点数运算常量池（供 RK2 中点积分与牛顿开方复用）
scoreboard players set #cm1 djzc191.tmp -1
scoreboard players set #c2 djzc191.tmp 2
scoreboard players set #c10 djzc191.tmp 10
scoreboard players set #c20 djzc191.tmp 20
scoreboard players set #c25 djzc191.tmp 25
scoreboard players set #c32 djzc191.tmp 32
scoreboard players set #c42 djzc191.tmp 42
scoreboard players set #c50 djzc191.tmp 50
scoreboard players set #c100 djzc191.tmp 100
scoreboard players set #c110 djzc191.tmp 110
scoreboard players set #c115 djzc191.tmp 115
scoreboard players set #c117 djzc191.tmp 117
scoreboard players set #c200 djzc191.tmp 200
scoreboard players set #c1000 djzc191.tmp 1000
scoreboard players set #c10000 djzc191.tmp 10000
scoreboard players set #c1 djzc191.tmp 1
scoreboard players set #c5 djzc191.tmp 5
scoreboard players set #c500 djzc191.tmp 500
scoreboard players set #c5000 djzc191.tmp 5000
# 发射者运动速度追踪（伽利略动量叠加）与创造模式枪匠工具触发器
scoreboard objectives add djzc191.px dummy
scoreboard objectives add djzc191.py dummy
scoreboard objectives add djzc191.pz dummy
scoreboard objectives add djzc191.pvx dummy
scoreboard objectives add djzc191.pvy dummy
scoreboard objectives add djzc191.pvz dummy
scoreboard objectives add djzc191.pos_init dummy
scoreboard objectives add djzc191_util trigger
scoreboard objectives add djzc191_manual trigger
scoreboard objectives add djzc191.armor_wt dummy
# 按需状态栏计时器、切枪检测、双手压弹状态与流体阻力常量
scoreboard objectives add djzc191.hud_cd dummy
scoreboard objectives add djzc191.prev_hold dummy
scoreboard objectives add djzc191.prev_bayo_hold dummy
scoreboard objectives add djzc191.ml_hold dummy
scoreboard objectives add djzc191.ml_frame dummy
scoreboard players set #c15 djzc191.tmp 15
scoreboard players set #c22 djzc191.tmp 22
scoreboard players set #c45 djzc191.tmp 45
scoreboard players set #c52 djzc191.tmp 52

# ISA 指数大气常量、弹头口径标记与 QBU-201 栓动狙击计分板
scoreboard objectives add djzc191.b_cal dummy
scoreboard objectives add djzc191.q201_ammo dummy
scoreboard objectives add djzc191.q201_bolt dummy
scoreboard objectives add djzc191.q201_rel dummy
scoreboard objectives add djzc191.prev_q201 dummy
scoreboard players set #c26 djzc191.tmp 26
scoreboard players set #c35 djzc191.tmp 35
scoreboard players set #c53 djzc191.tmp 53
scoreboard players set #c61 djzc191.tmp 61
scoreboard players set #c73 djzc191.tmp 73
scoreboard players set #c90 djzc191.tmp 90

# 弹匣压弹/退弹模式锁与 QBU-201 开镜击发/检视动画计分板
scoreboard objectives add djzc191.ml_mode dummy
scoreboard objectives add djzc191.q201_ins dummy
scoreboard objectives add djzc191.q201_scoping dummy
scoreboard objectives add djzc191.q201_rail_ads dummy
scoreboard objectives add djzc191.q201_sp_held dummy

# 按枪械动态改键位边沿锁与 QBU-201 改装台触发器
scoreboard objectives add djzc191_kb trigger
scoreboard objectives add djzc191_q201_ui trigger
scoreboard objectives add djzc191_q201_zm trigger
scoreboard objectives add djzc191_asm trigger
scoreboard objectives add djzc191.use_smith minecraft.custom:minecraft.interact_with_smithing_table
scoreboard objectives add djzc191.kb_e_rel dummy
scoreboard objectives add djzc191.kb_e_ins dummy
scoreboard objectives add djzc191.kb_e_gs dummy
scoreboard objectives add djzc191.kb_e_ext dummy
scoreboard objectives add djzc191.kb_e_fm dummy

# 加载提示（与冬战本体同款格式：青蓝前缀 + 绿色文案）
tellraw @a [{text:"[djzc191] ",color:"aqua"},{translate:"djzc191.msg.load",fallback:"冬季战场-枪械与大气模拟系统加载成功！",color:green}]

scoreboard objectives add djzc191.const dummy
scoreboard players set #two djzc191.const 2
# 弹道与射线常量池（djzc191.const）：空气重力 RK2 两步子增量（合计 245 = 0.0245）、0.4m 采样步长（500 单位制 200）、步数上限、弹头寿命与水中失速阈值
scoreboard players set #g_air_a djzc191.const 122
scoreboard players set #g_air_b djzc191.const 123
scoreboard players set #ray_step_500 djzc191.const 200
scoreboard players set #ray_max_steps djzc191.const 160
scoreboard players set #bullet_max_age djzc191.const 1600
scoreboard players set #water_stall_spd djzc191.const 1500
# 卧姿孤儿清扫降频计时：load 初始化为 19，使首 tick 即触发一次 sweep_orphans，此后每 20 tick 执行一次
scoreboard players set #prone_sweep_tick djzc191.const 19
# 穿戴防弹魔咒成就检查计时：每 20 tick 一次，load 初始化为 19 使首 tick 即检查一次
scoreboard players set #armor_adv_cd djzc191.const 19
scoreboard objectives add djzc191.kb_rec_act dummy
scoreboard objectives add djzc191.kb_rec_mask dummy
function djzc191:game/lib_weapon_registry
function djzc191:game/lib_ballistics_const_isa

# 统一数据驱动外弹道参数计分板
scoreboard objectives add djzc191.b_drag_k dummy
scoreboard objectives add djzc191.b_ref_v2 dummy
scoreboard objectives add djzc191.b_dmg0 dummy
scoreboard objectives add djzc191.b_ap_div dummy
scoreboard objectives add djzc191.b_ap_cap dummy

scoreboard objectives add djzc191.load_cnt dummy

scoreboard objectives add djzc191.ins_cnt dummy

# 卧姿趴下与 QBU-201 枪托移速/挡栓计分板
scoreboard objectives add djzc191.prone dummy
scoreboard objectives add djzc191.prone_edge dummy
scoreboard objectives add djzc191.prone_air dummy
scoreboard objectives add djzc191.prone_jump_edge dummy
scoreboard objectives add djzc191.q201_mob dummy
scoreboard objectives add djzc191.q201_unbolted dummy
# 上膛/未上膛状态与弹药显示：ch_auto=191开火上膛触发标记，ch_act=201拉栓动作类型(0拉栓上膛/1手动上膛/2退膛)，ch_ui=201枪匠台上膛点击即生效标记，ch_mag=退膛已卸弹匣待插回标记，ammo_disp/q201_ammo_disp=弹匣余弹+膛内1发显示值
scoreboard objectives add djzc191.ammo_disp dummy
scoreboard objectives add djzc191.q201_ammo_disp dummy
scoreboard objectives add djzc191.ch_auto dummy
scoreboard objectives add djzc191.ch_act dummy
scoreboard objectives add djzc191.ch_ui dummy
scoreboard objectives add djzc191.ch_mag dummy
scoreboard objectives add djzc191_chamber trigger
team add djzc191_prone
team modify djzc191_prone seeFriendlyInvisibles false
team modify djzc191_prone collisionRule never
