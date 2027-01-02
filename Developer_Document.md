# 冬季战场数据包接口文档

这份文档对着 `datapacks/djzc444/` 里现在跑的代码写。菜单、对话框和 `trigger` 交互算玩家能碰到的接口，其余函数按内部实现看，改的时候别当稳定 API 用。

## 1. 基本信息

| 项目 | 内容 |
| --- | --- |
| 数据包 | 冬季战场（Dong's MC Warfare） |
| 当前文档对象 | 工作区当前代码 |
| 版本名 | `1.0.7.2`（含191模拟器整合模块；版本号保持1.0.7.2） |
| Git HEAD | 本次整合提交（`1.0.7.2-1229-by-CE_PT/Deepseek v4.1 flash/Hy4.1 flash`） |
| Minecraft 版本 | Java 版 1.21.11 |
| 数据包格式 | `min_format` `94.1`，`max_format` `101.1` |
| 主要命名空间 | `djzc444` |
| 相关命名空间 | `djzc191`、`djzc555`、`djzc666`、`djzc777`、`djzc888`、`djzc999` |
| 整合模块 | `djzc191`为191模拟器（QBZ-191/QBU-201枪械与弹道），`djzc555`为冬战旧射线入口与191高精度弹道分段共用的超集库，详见[第15节](#15-191模拟器模块djzc191--djzc555) |
| 函数目录 | `data/<namespace>/function/` |
| 函数调用格式 | `function <namespace>:<路径>` |
| 数据包根目录 | `datapacks/djzc444/` |

## 2. 目录树

整包长这样。每个节点后面那句就是它干的事。

```
datapacks/djzc444/
├── pack.mcmeta                    数据包格式、版本范围、菜单里显示的描述
├── pack.png                       数据包图标
├── README.md                      面向玩家和维护者的说明
├── CHANGELOG.md                   版本更新日志
├── Developer_Document.md          这份接口文档
├── assets/                        数据包自带的备用翻译（djzc444、djzc777、djzc191、minecraft 四语言）
└── data/
    ├── minecraft/
    │   └── tags/
    │       ├── function/
    │       │   ├── load.json      加载时跑的函数清单（含 djzc191:load）
    │       │   └── tick.json      每 tick 跑的函数清单（含 djzc191:tick）
    │       ├── block/
    │       │   └── raycast.json   射线穿透方块清单（定义了，目前没接线）
    │       ├── damage_type/       伤害类型标签：bypasses_cooldown（冬战两项与 djzc191:gunshot 并集）、bypasses_armor、bypasses_enchantments（后两项供191枪械伤害）
    │       ├── enchantment/       附魔标签：djzc191:ballistic_protection 的可附魔台/非宝藏/随机战利品/可交易池
    │       ├── timeline/in_overworld.json  昼夜云高时间轴（djzc191:diurnal_cloud_height）
    │       └── dialog/
    │           ├── quick_actions.json        G 键快捷入口
    │           └── pause_screen_actions.json ESC 暂停菜单入口
    ├── djzc191/                   191模拟器模块，QBZ-191/QBU-201枪械、外弹道、配件、配装与界面
    │   ├── advancement/           武器/配件/组装/遥测相关成就与隐藏配方进度（djzc191:*）
    │   ├── damage_type/           gunshot 伤害类型
    │   ├── enchantment/           防弹保护、左键交互、后坐冲量、刺刀突刺附魔
    │   ├── item_modifier/         配件/弹匣/键位等物品修饰器（kb/ 子目录为旧键位串）
    │   ├── predicate/             输入、环境与准星判定谓词（env/in_overworld、input/* 等）
    │   ├── recipe/                枪械零件、弹药、弹匣与防弹附魔书配方（26项）
    │   ├── tags/                  子弹可穿透/可贯穿方块与实体类型标签（djzc191:*）
    │   ├── timeline/              昼夜云高时间轴 diurnal_cloud_height
    │   └── function/
    │       ├── load.mcfunction    建计分板与常量池、写武器注册表与ISA表、建队，打加载提示
    │       ├── tick.mcfunction    每 tick 调 player/tick、game/lib_ballistics_tick_all、卧姿孤儿清扫与村民交易
    │       ├── player/            玩家调度：tick（每tick状态机与触发器）、init（首次初始化）
    │       ├── weapon/            发放入口：qbz191_kit、qbu201、qbz191_mag、qbu201_mag、ammo_58、ammo_127、ballistic_armor、ballistic_armor_special、qkc191
    │       ├── dialog/            界面与对话框三层：assembly/gunsmith/qbu201_gunsmith/keybind/keybind_record/panel/manual/qbu201_manual 的 *_router、*_core、*_dialog 模板；键位与枪匠台共用模板 keybind_weapon_dialog/gunsmith_weapon_dialog 及差异组装 keybind_build*/gunsmith_build_*/gunsmith_frag_*
    │       ├── game/              其余逻辑统一为 lib_<领域>_<名称>.mcfunction 平铺（263个）：lib_animation_*（动画帧与阵亡停火清理）、lib_api_*（冬季战场API接入：注册、生命周期钩子、残留清理、七框透传路由与对话框注入片段获取）、lib_assembly_*（兵工装配）、lib_attachment_*（刺刀装卸）、lib_ballistics_*（外弹道、ISA大气、发射、弹头推进与命中结算、遥测）、lib_bayonet_*（刺刀动作）、lib_combat_*（伤害、防弹结算与后坐力）、lib_core_*（公共后坐力执行与基础）、lib_keybind_*（可自定义键位）、lib_magazine_*（弹匣压弹/退弹、统一换弹与拔匣、无弹匣同步）、lib_prone_*（卧姿）、lib_qbu201_*（QBU-201 专属状态机、归零、开镜、状态栏段组装与枪匠台状态辅助）、lib_test_*（手动测试入口）、lib_trigger_*（玩家trigger分发）、lib_weapon_*（注册表与遍历、统一持握解析/调度与主控挑选、统一状态栏模板、qbz191与qbu201各自动作）
    │       └── test_tool/         手动测试工具：unlock_recipes（为执行者解锁26项配方）、chamber_diag（QBZ-191上膛系统只读诊断）、chamber_macro_test（上膛同步宏实测）
    ├── djzc444/                   主命名空间，流程、占点、兵种、传送、对话框、武器、统计
    │   ├── advancement/
    │   │   ├── fight/             可见战绩、兵种与武器成就，root 在加载和开局时发，含「唯有和平无价」挑战
    │   │   ├── intro/             增益介绍成就
    │   │   ├── score/             隐藏分数进度：普通击杀、高威胁击杀与高威胁目标标记
    │   │   └── tool/              隐藏工具成就，航空兵解锁、刺雷、测试假人右键交互与击杀追踪
    │   ├── damage_type/           missile / mine / flame 伤害类型
    │   ├── dialog/
    │   │   ├── *.json             静态对话框（协议、阵营、步话机、统计、管理用书等）
    │   │   └── wiki/              百科全书页面，含两张地图的分页
    │   ├── enchantment/           burstshot、chemical_protection、ggne_impact、recoil、dummy_spawner 附魔
    │   ├── item_modifier/         轰炸/雷枪耐久，以及护甲纹饰同步的修饰器
    │   ├── predicate/             位置、装备、按键、状态谓词
    │   └── function/
    │       ├── load.mcfunction    建计分板、队伍、BossBar，做首次启动配置
    │       ├── tick.mcfunction    每 tick 的主调度，按顺序调下面各模块
    │       ├── advancement/       成就检测
    │       ├── buff/              增益效果与清理
    │       ├── dialog/            动态对话框统一三层：*_router 路由入口、*_core 核心准备、*_dialog 宏模板
    │       ├── game/              对局流程、时钟与剩余时间显示（`time_game`/`time_display`/`time_bossbar_name`/`time_custom`）、输入分发、双阵营步话机消息（`ctmsg/`、`tmsg/`）、战斗、支援、护甲同步、化学防护和空战曲 `music_af`
    │       ├── option/            管理选项、阵营、统计、测试工具
    │       ├── points/            A-D 战区、启动器、机场
    │       ├── score/             分数制：配置、得分事件、步话机计分、结算、高威胁标记与和平挑战
    │       ├── support/           手动支援工具函数，没接进主 tick
    │       ├── tp/                传送目的地处理
    │       ├── type/              兵种选择、配装（含统一护甲发放）、兵种管理预设
    │       └── weapon/            武器、装备、盾牌和成书发放
    ├── djzc555/                   射线检测（冬战旧入口 + 191高精度弹道共用的超集库）
    │   ├── tags/
    │   │   ├── block/bullet_passable.json、bullet_penetrable_metal.json、bullet_penetrable_soft.json  枪械子弹可穿透/可贯穿方块
    │   │   └── entity_type/big_target.json、tall_target.json、wide_target.json、non_living.json、humanoid.json  大型目标、人形实体与不参与弹道命中的实体类型
    │   └── function/
    │       ├── load.mcfunction    建 ray_* 计分板，写默认粒子配置
    │       ├── tick.mcfunction    每 tick 驱动 sleep 模式的射线
    │       └── raycast/
    │           ├── block.mcfunction         通用方块检测入口（ray_type=0）
    │           ├── entity.mcfunction        通用实体检测入口（ray_type=1）
    │           ├── ground.mcfunction        轰炸指示器入口，固定即时 + end_rod
    │           ├── rocket.mcfunction        雷枪入口，固定即时 + campfire_cosy_smoke
    │           ├── spawn_at_result.mcfunction 在落点生成 mark3 并设倒计时
    │           ├── segment.mcfunction       191枪械外弹道分段入口（ray_type=4），由191弹道每段调用
    │           ├── particle/
    │           │   ├── end_rod.mcfunction              粒子预设，白色末地烛
    │           │   ├── campfire_cosy_smoke.mcfunction   粒子预设，营火烟雾
    │           │   └── bullet_tracer.mcfunction         粒子预设，亮金曳光弹
    │           └── internal/
    │               ├── start.mcfunction    建 marker、复制参数、分即时/异步两条路（冬战旧入口用）
    │               ├── step.mcfunction     宏步长前进，调粒子和碰撞检测
    │               ├── step_segment.mcfunction 基于双精度实体坐标的0.4格分段步进（191分段用）
    │               ├── particle.mcfunction 宏粒子命令，全包唯一一条 particle
    │               ├── particle_bullet.mcfunction  ray_type=3 曳光节流
    │               ├── particle_segment.mcfunction ray_type=4 每2步(0.8格)亮金曳光
    │               ├── check.mcfunction    方块/实体碰撞判定，sleep 时断递归；ray_type 3..4 转 check_bullet
    │               ├── check_large.mcfunction 大型目标分层采样
    │               ├── check_part.mcfunction 分部位判定（仅枪械弹头命中实体，写result.part）
    │               ├── check_part_lying.mcfunction 玩家/假人躺平姿态分部位（睡觉/滑翔/爬行，按身体长轴投影）
    │               ├── check_bullet.mcfunction 191枪械方块穿透/不可加载保护/空域放行与实体检测调度
    │               ├── check_bullet_entity.mcfunction 191枪械双dx=0真实AABB实体命中判定（局部盒查询）
    │               ├── pen_dedup.mcfunction 贯穿单格去重、火花与冰块标记（#djzc555_pen_ice）
    │               ├── hit.mcfunction      写结果（含hit_type、191分段距离换算、分部位result.part）、复制副本、回调、按UID清施法者标签
    │               ├── miss.mcfunction     同上，结果是未命中（含hit_type:"miss"）
    │               ├── store_result.mcfunction   按 uid 把结果写进独立槽（ray_keep=1）
    │               ├── consume_result.mcfunction 按 uid 取出并删除结果槽
    │               ├── tick_one.mcfunction 单条异步射线的每 tick 计时器
    │               └── on_result.mcfunction 结果回调挂钩，参数是本条结果副本
    ├── djzc666/                   导弹武器、制导、近炸引信、扫描、配置与喷火器
    │   ├── advancement/tool/      隐藏发射/扫描/喷火触发器
    │   ├── predicate/             导弹锁定状态
    │   └── function/              game/ 导弹与喷火器逻辑（lib_*），option/ 模式开关，weapon/ 发放
    ├── djzc777/                   新手教程
    │   ├── dialog/tutorial/       教程主页、实境提示、成员用书说明、结束页
    │   └── function/tutorial/     `start`、`end`、`advance`、`d_wait`（占 D 点时的滚动提示），以及 `option.mcfunction` + `option/` 按钮子函数
    ├── djzc888/                   地图系统
    │   └── function/
    │       ├── map_swich.mcfunction    按 map djzc.map 选地图
    │       ├── game_map_selection.mcfunction 读玩家提交的地图编号
    │       ├── tick.mcfunction         每 tick 处理地图选择
    │       ├── dz_djzc/               冬季战场地图的 main 与 unique
    │       └── jc_basic/              基础教程地图的 main、unique（事件触发）与 unique_tick（区域检测）
    └── djzc999/                   冬季战场API，并自带一个扩展开发示例 addon
        ├── dialog/
        │   ├── api_tutorial.json  扩展开发微教程对话框（ID：djzc999:api_tutorial）
        │   └── op.json            示例 addon 配置对话框（ID：djzc999:op）
        ├── tags/function/
        │   ├── on_game_start.json 开局钩子标签，当前登记 djzc191:game/lib_api_on_game_start
        │   ├── on_game_end.json   对局结束钩子标签，当前登记 djzc191:game/lib_api_on_game_end
        │   ├── on_class_change.json 选/换兵种钩子标签，当前登记 djzc191:game/lib_api_on_class_change
        │   └── on_second.json     每秒钩子标签（当前为空）
        └── function/
            ├── api/
            │   ├── build.mcfunction      多Addon注入聚合入口
            │   ├── build_gather.mcfunction 宏函数，按name把分槽片段读入frag_*
            │   ├── build_one.mcfunction  宏函数，把frag_*拼进根级聚合槽
            │   ├── build_pop.mcfunction  递归出队遍历Addon列表
            │   ├── map_selection.mcfunction 地图选择扩展接口宏隔离层
            │   ├── noop.mcfunction       扩展接口默认占位函数
            │   ├── op.mcfunction         管理用书扩展接口宏隔离层
            │   ├── tp_system.mcfunction  传送系统扩展接口宏隔离层
            │   ├── type_choose.mcfunction 兵种选择扩展接口宏隔离层
            │   ├── type_manage.mcfunction 兵种管理扩展接口宏隔离层
            │   └── userbook.mcfunction   成员用书扩展接口宏隔离层
            ├── disable.mcfunction        关闭示例Addon：恢复默认占位并移除分槽片段
            ├── enable.mcfunction         开启示例Addon：注册name并写入分槽片段
            ├── initialize.mcfunction     示例 addon 初始化，切扩展模式、刷新槽位、开 debug、弹教程
            ├── load.mcfunction           加载提示（debug=1时追加示例Addon加载提示）
            └── type_choose_api_handler.mcfunction 示例 type_choose_api 路由处理
```

命名空间各管一摊。

| 命名空间 | 职责 |
| --- | --- |
| `djzc444` | 主数据包，流程、占点、兵种、传送、对话框、武器、统计 |
| `djzc191` | 191模拟器模块：QBZ-191/QBU-201枪械与外弹道、配件与兵工装配、武器注册表与统一调度、枪匠台与键位界面、管理用书中的「191模拟器」面板，详见[第15节](#15-191模拟器模块djzc191--djzc555) |
| `djzc555` | 射线检测超集库。冬战旧入口：`game/lib_boom_single` 调 `raycast/ground`，`game/lib_rocket_fire` 调 `raycast/rocket`，假人放置调 `raycast/block`，`raycast/spawn_at_result` 生成落点标记；191高精度弹道：191 `game/lib_ballistics_tick_bullet_ray` 调 `raycast/segment`（ray_type=4）并经 `check_bullet`/`check_bullet_entity` 结算 |
| `djzc666` | 导弹武器、制导、近炸引信、扫描和配置，以及喷火器系统。机场、兵种、管理菜单会调它的函数；喷火器由 `weapon/flame_thrower` 发放，逻辑走隐藏成就 `djzc666:tool/flame_thrower` |
| `djzc777` | 新手教程，主页 `tutorial/root` 由暂停菜单或各入口直接打开，`tutorial/start` 和 `tutorial/end` 控制实境教程 |
| `djzc888` | 地图系统，`map_swich` 按 `djzc.map` 选 `dz_djzc` 或 `jc_basic`，地图 `main.mcfunction` 把战区、启动器、机场和传送点写进 `storage djzc:map` |
| `djzc999` | 冬季战场API与扩展开发示例 addon，提供 `initialize`、`enable`、`disable`、`load`、`type_choose_api_handler`、`api/*` 宏隔离函数，以及 `api_tutorial` 教程对话框和 `op` 配置对话框，演示 `djzc.api` 扩展模式接入方式；还提供 `on_game_start`、`on_game_end`、`on_class_change`、`on_second` 四个生命周期函数标签，当前191模拟器在开局、结束与换兵种三个标签登记了钩子函数 |

## 3. 接口约定

- 函数用命名空间 ID 调用，比如 `function djzc444:option/boost`。
- 函数会读当前的执行者、位置、维度上下文。调用前先看清它要不要玩家执行者（`@s`）、队伍、实体标签或者特定坐标。
- 玩家菜单把选项写进 `trigger` 计分板，tick 函数再读出来分发。
- `djzc.*` 这些目标装着游戏流程、玩家统计和内部计算状态。除了[第 5 节](#5-玩家输入接口trigger)列的 `trigger` 入口，外部别直接改。
- 对话框、物品和记分板显示属于交互接口，按钮和使用行为执行的命令也算在里面。

### 3.1 代码范式

按领域拆函数。命名空间区分组件，`game/`、`points/`、`tp/`、`type/`、`weapon/`、`dialog/` 再按职责分文件。入口负责编排，具体动作丢给子函数。

调度靠 `load` 和 `tick` 标签。`tick` 每个游戏刻查一次对局阶段、玩家分数和谓词，然后调对应处理函数。菜单请求写进 `trigger` 目标，也是 tick 来收。

高频路径用 Guard Clause 提前返回：`execute if <条件> run return fail` / `return run function` 挡在开头，后面的命令就不必每条再挂同一个 `if/unless`。`game/lib_books`（右键成书分发）、`game/time_custom`（常驻时钟）、`djzc666:game/lib_missile_track_do`（导弹制导分发）已这么改。低频函数（60 秒调度、按钮触发）不必为结构改动冒风险，保持原样。

状态放计分板。玩家状态、统计、对局流程、战区进度、菜单请求都在里面，函数用 `execute if/unless score` 判断和推进。结构化参数和动态界面数据走 Storage。

执行上下文是隐式输入。函数不收显式参数，靠执行者、位置、队伍、标签、谓词和计分板。复用一个函数之前，把 `@s`、`@p`、`as`、`at` 挨个核一遍，作用错实体这种事排查起来很费时间。

交互层调业务逻辑。对话框按钮执行 `trigger` 或函数，tick 分发器读完请求再去找兵种、传送、统计这些模块。

地图数据和逻辑拆开。坐标通过 `storage djzc:map` 注入，函数用宏参数读 `x`、`y`、`z`、`dx`、`dy`、`dz`、`name`。加新地图写同结构的 `main.mcfunction` 和 `unique.mcfunction` 就行，整套业务函数不用复制。

留了一处硬编码。对局开始、教程结束和默认重生点还写死在 `dz_djzc` / `jc_basic` 的起始区域坐标上，迁移地图时得一起核。

新增状态之前，先想清楚它该挂在玩家计分项还是虚拟玩家计分项，再把初始化位置、tick 调度和所有读写点找齐。这一步偷懒，后面会花几倍时间补。

### 3.2 AI须知
[AEGENTS.md](AEGENTS.md)

## 4. 生命周期入口

生命周期函数注册在 `data/minecraft/tags/function/`。

| 入口 | 注册内容 | 用途 |
| --- | --- | --- |
| `minecraft:load` | `djzc191:load`、`djzc444:load`、`djzc555:load`、`djzc666:load`、`djzc777:load`、`djzc888:load`、`djzc999:load` | 初始化计分板、队伍、BossBar、地图元数据，顺带打一条加载提示。加载数据包或 `/reload` 时触发 |
| `minecraft:tick` | `djzc444:tick`、`djzc444:advancement/detection`、`djzc666:tick`、`djzc888:tick`、`djzc555:tick`、`djzc191:tick` | 按标签顺序跑对局逻辑、成就检测、导弹系统、地图选择、sleep 模式射线每 tick 驱动，以及191模拟器玩家调度与弹道推进 |

`#djzc999:on_game_start`、`#djzc999:on_game_end`、`#djzc999:on_class_change`、`#djzc999:on_second` 是冬季战场API提供给Addon的四个生命周期函数标签，分别由 `game/start` 末尾、`game/end_custom` 末尾、八个 `type/type_*` 兵种函数末尾（`@s` 为该玩家或换兵种的测试假人）和 `second` 末尾调用；`on_class_change` 对玩家和测试假人都会触发，钩子需自行过滤。当前 `djzc999:tags/function` 下开局、结束、换兵种三个标签登记了 `djzc191:game/lib_api_on_game_start`、`djzc191:game/lib_api_on_game_end`、`djzc191:game/lib_api_on_class_change`（191单行版包内自带同名标签文件，两包同时启用时函数标签自动合并），`on_second` 为空。`on_class_change` 内，191钩子在复位临时状态后会读取 `djzc.type` 假玩家 `人手一把191` 的开关（兵种管理系统「人手一把191」复选框，默认关闭、存档持久化），为 `1` 时在兵种装备发完后调用 `djzc191:weapon/qbz191_kit` 追加一套QBZ-191全套。

`djzc444:load` 还干这些。

- 设置 `keep_inventory`、`players_sleeping_percentage` 等游戏规则
- 发放 `djzc444:fight/root` 和 `djzc444:intro/root` 成就
- 世界出生点和玩家出生点设为 `-434 41 -709 -505 0`
- 创建 `djzc.gameflow`、`djzc.time`、`djzc.time2`、`djzc.point` 等目标，`starter` / `T` / `CT` 队伍，`djzc_game:time` / `djzc_point:*` BossBar，并在加载时写好 `djzc.time` 上的 `#0/#15/#60/#1000/#1040` 常量池（防止首次初始化时 `second` 早于 `time_initialize` 除零）；时间换算、动态标题与常量约定见 [8.2](#82-游戏流程状态)
- 创建分数制目标 `djzc.score`、`djzc.score_total`、`djzc.score_state`、`djzc.score_uid`、`djzc.score_resp`、`djzc.score_ord`、`djzc.score_ord_time`（得分表常量存于既有 `djzc.option` 虚拟玩家），并调 `djzc444:score/load` 写入默认得分表、宏参数与 `航空兵` 阈值缺省值 `500`
- 调 `djzc444:game/game_eula` 显示欢迎界面，每 60 秒查一次还有谁没同意协议
- 每次加载时补建 `api`、`addon_init` 假名（`scoreboard players add ... 0`），已有存档重载也能正常读到默认值
- `initialize djzc.option` 不等于 `1` 时，调 `djzc444:initialize` 做首次启动配置，同时初始化 `api`、`addon_init` 假名和 `storage djzc:api` 的默认槽位（`type_choose_api`、`type_manage_api`、`op_api`、`userbook_api`、`tp_system_api`、`map_selection_api`、`test_dummy_api` 为 `djzc999:api/noop`；7个动态对话框的 `<dialog>_body_api`、`<dialog>_label_api` 及 `type_choose_status_bar_api` 为空串）；`djzc444:initialize` 末尾与 `djzc444:load` 在初始化之后都会调用 `djzc191:game/lib_api_register`，把191模拟器作为本体常驻Addon注册进 `storage djzc:api`（写入 `addons`、`addon_registered.djzc191`、`addon_slots.djzc191.test_dummy_label_api` 与七个默认透传路由槽位）
- `djzc999:load` 每次加载/重载时向 `@a` 广播 `[djzc999] 冬季战场-API加载成功`，`debug=1` 时下一行追加 `[djzc999] 冬季战场-API示例Addon加载成功`
- `djzc191:load` 建191模拟器全部计分板与`djzc191.const`常量池，调`game/lib_weapon_registry`写武器注册表、`game/lib_ballistics_const_isa`写42段ISA表，建`djzc191_prone`队伍；26项191配方改由隐藏进度`djzc191:unlock_recipes`（`minecraft:tick`触发、无`display`）的`rewards.recipes`在玩家进入世界时一次性解锁；加载/重载时向全服广播一条冬战同款格式的加载提示：`[djzc191] 冬季战场-枪械与大气模拟系统加载成功！`（不再带原191的点击获取按钮，入口统一在管理用书「191模拟器」面板）；整合版的API注册不放在`djzc191:load`，而由`djzc444:load`与`djzc444:initialize`调用`game/lib_api_register`
- `djzc191:tick` 在冬战各tick入口之后运行：`execute as @a at @s run djzc191:player/tick`（玩家191状态机、触发器响应、冷却、`game/lib_weapon_tick`统一调度；阵亡玩家先用 `Health` 检测调 `game/lib_animation_on_death` 停火清理并早退，重生后恢复）、`djzc191:game/lib_ballistics_tick_all`（推进所有在飞弹头）、`djzc191:game/lib_prone_sweep_orphans`每20 tick清扫一次卧姿压顶孤儿、`djzc191:game/lib_combat_tick_villager_trades`每40 tick为已生成交易的武器商/图书管理员/盔甲商补充191货架

`djzc444:tick` 的顺序大致是。

0. 分数制时钟 `#clock`、初始化玩家 `djzc.score`、高威胁标记与步话机指令窗口（`score/tick`，仅 `game=1` 且 `map=1` 时继续）
1. 对局主时钟和常驻时钟
2. 准备系统（`game/game_prepare`）
3. 生存模式玩家强制转冒险
4. 重新启用所有玩家的 `trigger` 目标
5. 步话机、成员用书、成书检测
6. 兵种选择与传送系统，非 debug 模式要求玩家 Y 在 `-100..40`
7. 同意协议后的阵营选择
8. 垂直机动、新星、三连发、轰炸指示器、雷枪、烟雾弹、无人机、干扰弹
9. 阵亡计分板
10. 占点系统与启动器系统

首次启动存档时 `djzc444:initialize` 会多做一摊事，开 boost、复位 debug / 导弹模式 / 兵种开关、跑一次 `second` 和 `time_initialize`、启动并立刻结束一局把参数写进去、显示血量、发首次启动提示，最后把 `initialize djzc.option` 设成 `1`。它会动对局状态，别拿它当普通重载用。已有存档里要调，先备份，再确认当前状态。

## 5. 玩家输入接口（Trigger）

tick 会重新启用玩家的 `trigger` 目标，然后读请求、分发处理。提交形式就一句。

```mcfunction
trigger <objective> set <value>
```

| 目标 | 已确认用途 | 值域/说明 |
| --- | --- | --- |
| `djzc.prepare` | 提交准备状态 | 准备阶段 `1` 已准备，`0` 取消。至少一名已加入 CT/T 的玩家在线，且所有 CT/T 玩家都是 `1` 时开局 |
| `djzc.type_choose` | 选兵种 | `1` 近战兵（JZB）、`2` 狙击手（JJS）、`3` 防空兵（FKB）、`4` 立体机动/航空兵（LTJD）、`5` 三叉戟兵（SCJ）、`6` 游骑兵（YQB）、`7` 冈格尼尔（GGNE）、`8` 板载兵（BZB） |
| `djzc.tp` | 选传送目的地 | 编号见[5.1](#51-传送编号)，能不能去由对应 `tp/` 函数判 |
| `djzc.ctmsg` | CT 步话机 | `1` 赞成、`2` 反对、`3` 冲锋、`4` 撤退、`5` 发现敌人、`6` 请求支援、`7` 掩护、`8` 彩蛋、`9-12` 进攻 A-D、`13-16` 防守 A-D |
| `djzc.tmsg` | T 步话机 | 编号同上，由 `game/tmsg/` 里对应编号的函数处理 |
| `djzc.option` | 成员用书和菜单操作 | `1-7` 侧边栏统计、`8` 统计菜单、`9` 加入 CT、`10` 加入 T、`11` 兵种选择、`12` 步话机、`13` 重新部署、`14` 中止个人音乐、`15` 成员用书、`16` 传送系统、`17` 兵种管理、`18` 地图选择、`19` 旁观者一键重进（`option/spectator_rejoin`）、`20` 打开测试假人控制台（`option/do_dummy_menu`）、`21` 侧边栏显示本局得分（`option/scoreboard_score`）；`100-108` 为新手教程按钮（见[7.5](#75-新手教程djzc777)），由 `djzc777:tutorial/option` 每 tick 消费 |
| `djzc.eula` | 用户协议 | 点同意提交 `-1`，tick 处理成 `1` 并打开阵营选择。`1` 表示已同意 |
| `djzc.map` | 地图选择 | `1..100` 常规地图、`101..200` 教程地图；`1` 冬季战场（`dz_djzc`）、`101` 教程-基础教程（`jc_basic`） |
| `djzc.test_dummy` | 测试假人对话框按钮 | `1-6` 头盔/胸甲/护腿/靴子/主手/副手←玩家主手物品、`7` 复制玩家全身装备给假人、`8` 假人装备复制给玩家、`9` 清空假人装备、`10` 回满选中假人、`11/12/13` 假人加入CT/T/退出队伍（兼容保留，控制台队伍改由`team_sel`单选项控件加「保存配置」应用）、`14` 移除选中假人、`15` 重新打开测试假人控制台（兼容保留）、`21/22` 生成200HP/20HP无兵种假人、`23` 回满全部假人、`24` 清除全部假人、`25` 领取假人召唤器、`40` 选中假人改为无兵种、`41-48` 选中假人改为1-8号兵种（40-48为兼容保留，控制台兵种按钮改走`dynamic/run_command`→`type_pick`）；仅创造模式或debug模式玩家可提交 |

### 5.1 传送编号

| 值 | 目的地 |
| --- | --- |
| `1` | 最近的队友 |
| `2` | 随机队友 |
| `3-5` | A 点、B 点、C 点 |
| `6-8` | C1、C2、C3 启动器 |
| `9-12` | D 点、D1、D2、D3 启动器 |
| `13-14` | CT 出生点 1、2 |
| `15-16` | T 出生点 1、2 |
| `17-18` | CT 空中出生点、CT 机场 |
| `19-20` | T 空中出生点、T 机场 |

### 5.2 地图编号

常规地图占 `1..100` 号段，教程地图占 `101..200` 号段。

| 值 | 地图代码 | 说明 |
| --- | --- | --- |
| `1` | `dz_djzc` | 冬季战场，第一张地图，带机场和空中出生点 |
| `101` | `jc_basic` | 教程-基础教程，用于新手教程，也带机场和“空中出生点” |

玩家交上来的 `djzc.map` 分值由 `djzc888:game_map_selection` 读走（放行 `1..1000`，常规地图占 `1..100`、教程地图占 `101..200`），写进虚拟玩家 `map djzc.map`，`djzc888:map_swich` 再加载地图配置：`1` 调 `dz_djzc/main`，`101` 调 `jc_basic/main`。两张地图的 `main.mcfunction` 都会按队伍重置默认出生点到配装处（CT `(-405,30,-809)`、T `(-397,30,-809)`）。

### 5.3 Trigger 调用约束

- tick 会重新启用在线玩家的 `trigger` 目标。目标没启用，玩家就交不了对应的 `trigger` 命令。
- 菜单用 `trigger <objective> set <value>` 提交，tick 分发。处理函数一般会把玩家分值清掉。
- `djzc.option` 一边收菜单请求，一边存配置值（`boost`、`debug`、`harmony`、`missile_mode`、`track_type`、`api`、`addon_init` 这些虚拟玩家分值）。玩家自己在这个目标上的分值别当持久配置读。
- `djzc.map` 的复位现在是坏的。`game_map_selection` 末尾那句 `scoreboard players reset @s djzc.map` 不在 `as @a` 上下文里，tick 顶层的 `@s` 没有实体。玩家交过一次地图编号，分值就一直留着，每 tick 把 `map` 虚拟玩家重设成同一个编号，地图跟着反复加载。多人留了不同编号还会按选择器顺序互相盖。想让它一次性生效，手动清玩家分值，或者把那行修了。
- 对外集成优先复用游戏内菜单。直接交 `trigger` 会绕过界面层的限制，还得自己检查处理函数有没有校验权限、阵营、对局阶段。
- 管理用书的展示入口有 `select_opbook` 谓词挡着，可 tick 对 `djzc.option=17` 的分发没判 OP。能交这个值的玩家就能打开兵种管理对话框。这个入口要是只该给 OP 用，得在分发逻辑里补权限校验，然后进游戏验一遍。

### 5.4 兵种选择限制

- 八个兵种的选择函数都查 `jzb` / `jjs` / `fkb` / `ltjd` / `scj` / `yqb` / `ggne` / `bzb` 在 `djzc.type` 里的开关。兵种被禁时提示「该兵种目前已被游戏禁用」。
- 航空兵（`djzc.type_choose=4`）要先拿到本局解锁进度 `djzc444:tool/hkb`。`advancement/detection` 在本局分数 `djzc.score >= 航空兵 djzc.type` 时发进度；`航空兵` 是分数阈值（缺省 `500`，可在兵种管理系统用滑块在 `0..2000` 内以步长 `50` 调整；预设「陆战-鹰击长空」为 `0`，其余预设为 `500`）。没解锁时提示「分数不足%1$s，无法购买」，%1$s 为当前阈值（金色下划线）。`djzc.count_kill` 用于统计和击杀成就，不参与解锁。
- 板载兵（`djzc.type_choose=8`）每局一次。选的时候给玩家自己的 `djzc.type` 加 `1`，跟虚拟玩家 `神风特攻`（当前 `1`）比；再选就提示「你已玉碎，无法购买」。
- 其余兵种没有击杀门槛。配装、重生、传送行为在各自的 `type/` 函数里。
- 选成功之后 `weapon/books_all` 会把步话机和成员用书一起发下去。
- 兵种管理系统勾选「人手一把191」后（`djzc.type` 假玩家 `人手一把191` 为 `1`），各兵种函数末尾的 `#djzc999:on_class_change` 钩子（`djzc191:game/lib_api_on_class_change`）会在兵种装备发完后追加一套 `djzc191:weapon/qbz191_kit`（QBZ-191、QKC-191军刺、4个满弹弹匣与64发5.8mm步枪弹）；默认关闭、存档持久化，预设与重置兵种列表不影响该开关，测试假人不发。

### 5.5 传送与步话机细则

- 非 debug 模式，玩家 Y 在 `-100` 到 `40`（含边界）之间 tick 才处理兵种选择和传送请求。debug 模式（`debug djzc.option=1`）不管高度。
- A、B 点看对应战区流程分值，`0` 放 CT 进、挡 T，非 `0` 反过来。
- C、D 点用另一套值，`0` 放 CT，`-1` 放 T，`1`（已开放未占领）两边都不让直接传。占领后流程把分值置 `-1`。
- C1-C3、D1-D3 启动器点位分值 `0` 放 CT，非 `0` 放 T。出生点、空中出生点和机场只认对应阵营。
- 「最近队友」用同队选择器，靠至少 `1` 格的距离把自己排掉；「随机队友」用同队随机选择器，没明确排自己。两个都播本队的「我来助你」。
- 步话机 `1-7` 和 `9-16` 只发本队，`8` 的 Ciallo 发给所有人。默认文案如下。

| 值 | CT/T 步话机 fallback 文案 |
| --- | --- |
| `1-2` | 赞成！、反对！ |
| `3-7` | 和我一起冲上去！、撤退！、发现敌人！、请求支援！、我来助你！ |
| `8` | Ciallo～(∠・ω< )⌒★！ |
| `9-12` | 进攻 A 点！、进攻 B 点！、进攻 C 点！、进攻 D 点！ |
| `13-16` | 防守 A 点！、防守 B 点！、防守 C 点！、防守 D 点！ |

- 步话机不做阵营频道校验（这是玩法设计）：任何玩家都可以通过 `trigger djzc.ctmsg` / `trigger djzc.tmsg` 在任一频道发言，对方阵营的人听到的就是「黑进敌人系统」。CT 玩家触发 `tmsg_*` 或 T 玩家触发 `ctmsg_*` 时，对应消息函数会给该玩家授予可见成就 `djzc444:fight/infowar`「信息战」（`minecraft:impossible`，可重复 grant 无副作用）。消息函数已收进 `game/ctmsg/` 与 `game/tmsg/`，由 `game/game_teammsg` 分发。
- 步话机得分全部在 `score/msg_*` 中事件触发，统一校验 `game=1`、`map=1` 与“发送者在 CT 或 T 队”，不校验频道；发现敌人、我来助你、指令与请求支援由消息函数写入 `#msg_chan`（1=CT 频道，2=T 频道）后按广播频道记录最近指令，赞成/反对由所在消息函数传入的广播频道读取对应频道记录，扫描敌友与指令归属按发送者队伍判定。发出任意消息都会清掉自己待结算的旧指令。具体规则见[7.7](#77-分数制djzcscore)。

- 机场逻辑在 `djzc444:points/airport_x`。玩家进机场区域后 `djzc.airport_ct` / `djzc.airport_t` 从 `30` 开始每秒减，归零且带 `AF` 标签时发空空导弹、空地导弹、雷枪、机炮火箭和干扰弹，倒计时重置回 `30`。机场里还有补给倒计时的 actionbar。
- 己方机场有人，且 `75` 格内有敌方 `AF` 单位时，机场给这名玩家发 `djzc666:tool/missile_sam`，靠成就奖励触发一次地对空导弹发射。
- `jc_basic` 的机场和空中出生点字段在配置文件里被注释掉了，这张图不会执行机场补给。传送菜单照样显示 17-20 号按钮，可对应的 `tp_af*` 没坐标时宏调用会失败，之前加载过 `dz_djzc` 的话还可能拿残留旧坐标凑数。

### 5.6 阵营选择与准备

- 阵营只在没开局时（`game djzc.gameflow=0`）能选。对局中从 T 想改投 CT（或反过来）会被 `option/no_run` 挡下，提示「系统拒绝了你的要求，因为这是叛逃。」。选本方阵营不产生变化。
- 准备系统只数 `team=T` 和 `team=CT` 的玩家，没入队的不会挡开局。至少一名已入队玩家在线、且全部已入队玩家都准备时，`game/game_prepare` 调 `game/start`。
- `game/end_custom` 把所有人的 `djzc.prepare` 清成 `0`，并显示「点此再玩一局」的可点文本（外层套 `djzc.msg.click_frame`，hover 提示进入准备状态）。
- 旁观者上线时 `game_eula` 发欢迎语和可点击提示「检测到您处于旁观模式，点此一键回到配装处，加入战斗」，点击交 `trigger djzc.option set 19`，由 `game/game_userbook` 分发给 `djzc444:option/spectator_rejoin`：清 `djzc.option`、切冒险模式、按队伍传回配装处（无队伍回默认起点），再打开 `djzc444:team_selection` 选阵营。

### 5.7 地图选择与开局前置

- 地图选择对话框由 `djzc444:option=18` 打开，两个按钮分别交 `trigger djzc.map set 1` 和 `set 101`。
- 地图配置靠 `djzc888:map_swich` 按虚拟玩家 `map djzc.map` 加载，`game/start` 也会调一次。
- 带 `$(map_name)` 的动态对话框（成员用书、传送系统、地图选择）依赖 `storage djzc:game.map_name`，这个键由地图配置写入。全新存档在首次加载地图前打开这些页，宏参数缺失，对话框渲染不出来。静态 JSON 版成员用书（G 键 / 暂停菜单）本身能开，里面的地图选择链接一样受限制。
- 所以新存档得按这个顺序来，先用 `scoreboard players set map djzc.map 1`（或直接 `function djzc888:dz_djzc/main`）把地图写进去，再碰成员用书、传送和开局流程。

### 5.8 管理接口

管理用书（`custom_data.tags` 含 `opbook`）可以直接调。

```mcfunction
function djzc444:weapon/book_opbook
```

它会打开动态管理菜单（`dialog/op_router`），里面有 Boost 开关 `djzc444:option/boost` / `unboost`（boost 额外设 `gamerule tnt_explodes false` 防地图被炸坏，unboost 恢复 `true`），debug 开关 `scoreboard players set debug djzc.option 0|1`，强制启动和中止 `djzc444:game/start` / `end_custom`，和谐冬战开关 `do_harmony` / `no_harmony`（会改地图里的旗帜图案），导弹制导模式 `djzc666:option/do_missile_vector`（`missile_mode=1`）和 `do_missile_tp`（`missile_mode=0`），导弹目标判定 `do_track_predicate`（`track_type=1`）和 `do_track_tag`（`track_type=0`），Ciallo 敌方回复模式「Ciallo回复：参数化(0721得分法)」（绿色，`ciallo_reply=0`，0721得分法：7%→+0、72%→+7、21%→+21）和「Ciallo回复：100%+21」（黄色，`ciallo_reply=1`，备用固定+21），以及 API 模式切换：「切换到扩展模式」（黄色，执行 `function djzc999:initialize`，内部先设 `api=1`）和「切换到兼容模式」（绿色，`scoreboard players set api djzc.option 0`）。状态栏在 debug 后显示「API模式：兼容模式/扩展模式」，兼容模式绿色、扩展模式黄色；末尾显示「Ciallo回复：参数化(0721得分法)/100%+21」，参数化绿色、100% 黄色。静态管理对话框 `djzc444:op` 也有这两个 Ciallo 回复按钮。

静态管理对话框 `djzc444:op` 也能用 `/dialog show @s djzc444:op` 直接开。它不显示实时状态栏，按钮行为和动态版一致（含 API 模式切换按钮）。欢迎界面里给管理员提了这个入口。

管理用书动作区最下方提供按钮「示例Addon设置」（白色加粗并带下划线），点击用 `show_dialog` 打开 `djzc999:op`。该对话框有「开启示例Addon」（绿色，`function djzc999:enable`）和「关闭示例Addon」（红色，`function djzc999:disable`）两个按钮，分别写入/清空示例Addon在 `storage djzc:api addon_slots.djzc999` 下的分槽片段，不改 `api` 总开关；另有「返回冬战管理用书」按钮跳回 `djzc444:op`。

## 6. 对话框接口

### 6.1 静态 JSON 对话框

下面这些定义在 `data/djzc444/dialog/` 或 `data/djzc777/dialog/`，`dialog show @s <id>` 直接开，执行者得是玩家。

| 对话框 ID | 用途 | 打开方式 |
| --- | --- | --- |
| `djzc444:eula_notice` | 用户协议与欢迎界面 | `game/game_eula` 每 60 秒查未同意玩家 |
| `djzc444:team_selection` | 阵营选择 | 玩家交 `djzc.eula=-1` 后由 tick 打开 |
| `djzc444:scoreboard` | 统计信息菜单（8 个按钮：7 项统计 + 「本局得分」侧边栏） | `djzc.option=8` |
| `djzc444:ctmsg` / `djzc444:tmsg` | CT/T 步话机 | 右键带 `msg` 标签的成书，或 `djzc.option=12` |
| `djzc444:type_choose` | 静态兵种选择页（8 个按钮） | `tutorial_gui3` 里的「兵种选择」链接 |
| `djzc444:userbook` | 静态成员用书 | G 键快捷菜单、暂停菜单、百科返回链接 |
| `djzc444:op` | 静态管理用书 | `/dialog show @s djzc444:op` |
| `djzc999:api_tutorial` | djzc.api扩展开发微教程，说明三层结构、七个路由槽位和注入槽位，并提示详见开发文档；按钮为「一键关闭示例Addon，继续游戏」「保持示例Addon开启，开始开发」「返回冬战成员用书」 | `djzc999:initialize`、兵种选择对话框的「示例按钮」或「示例文本」 |
| `djzc999:op` | 示例Addon设置对话框 | 管理用书动作区最下方的「示例Addon设置」按钮 |
| `djzc444:wiki/wiki_notice` | 百科全书主页 | 成员用书里的「百科全书」链接 |
| `djzc444:wiki/wiki_before_play` | 玩前必看 | 百科主页 |
| `djzc444:wiki/wiki_map` | 地图速览 | 百科主页 |
| `djzc444:wiki/wiki_map_dz_djzc` | 冬季战场地图页 | 地图速览 |
| `djzc444:wiki/wiki_map_jc_basic` | 教程-基础教程地图页 | 地图速览 |
| `djzc444:wiki/wiki_how_to_play` | 游戏流程 | 百科主页 |
| `djzc444:wiki/wiki_type_intro` | 兵种介绍目录 | 百科主页、地图速览 |
| `djzc444:wiki/wiki_type_jzb` 等 8 个页面 | 八个兵种介绍 | 兵种介绍目录 |
| `djzc444:wiki/wiki_credits` | 制作人名单 | 百科主页 |
| `djzc777:tutorial/root` | 新手教程主页 | 暂停菜单、EULA 同意、阵营选择页、百科、教程结束页，或 `trigger djzc.option set 106` |
| `djzc777:tutorial/tutorial_a` / `b` | 实境教程提示页 | 进入 A/B 点区域（`unique_tick`，阶段 `1..3`） |
| `djzc777:tutorial/tutorial_starter` | 启动器教学页 | 激活任意 C 点启动器（`C1/C2/C3=1`，阶段 5） |
| `djzc777:tutorial/tutorial_c` | C 点占领教学页 | C123=3 全部激活、C 点开放占领（阶段 7） |
| `djzc777:tutorial/tutorial_d` | D 点占领教学页 | 占领 D 点（`D=2`，阶段 9） |
| `djzc777:tutorial/tutorial_gui1` / `gui2` / `gui3` | 成员用书说明页（multi_action）；gui3 含「兵种选择」按钮 | 教程流程，gui1 由 104 号段传送后拉起 |
| `djzc777:tutorial/tutorial_end` | 基础教程结束页 | 任意玩家进入靶场出口区域（x=-388..-386,y=19,z=-749..-751），弹出后置阶段 -2 防重复 |
| `djzc777:tutorial/tutorial_advanced` | 进阶教程占位页 | 教程结束页 |

教程对话框实际在 `data/djzc777/dialog/tutorial/` 子目录下，ID 必须带 `tutorial/` 前缀；原 `tutorial_win` 和 `tutorial_choose` 已删，分别由 `tutorial_d` 和 `tutorial_gui3` 的「兵种选择」按钮接替。

### 6.2 动态（内联）对话框

这些没有静态 JSON 文件，宏函数用 `$dialog show @s { ... }` 现场生成。先把对应 Storage 准备好，再用 `with storage` 调。

| 入口函数 | 生成内容 | 参数来源 | 触发方式 |
| --- | --- | --- | --- |
| `djzc444:dialog/userbook_router` → `dialog/userbook_core` → `dialog/userbook_dialog` | 带实时地图名和剩余时间的成员用书；扩展模式按 `userbook_api` 路由 | `storage djzc:game` | 右键成员用书、`djzc.option=15` |
| `djzc444:dialog/tp_system_router` → `dialog/tp_system_core` → `dialog/tp_system_dialog` | 20 个传送目的地、当前地图名和剩余时间；扩展模式按 `tp_system_api` 路由 | `storage djzc:game` | `djzc.option=16`、成员用书退出按钮 |
| `djzc444:dialog/type_choose_router` → 核心 `dialog/type_choose_core` → `dialog/type_choose_dialog` | 带兵种启用状态和颜色的兵种选择页；扩展模式按 `type_choose_api` 路由 | `storage djzc:type_manage`（含 `type_choose_body_api`、`type_choose_label_api`、`type_choose_status_bar_api`） | `djzc.option=11` |
| `djzc444:dialog/type_manage_router` → 核心 `dialog/type_manage_core` → `dialog/type_manage_dialog` | 兵种管理系统（兵种复选框、预设、人手一把191开关、确认）；扩展模式按 `type_manage_api` 路由 | `storage djzc:type_manage` | `djzc.option=17` |
| `djzc444:dialog/op_router` → `dialog/op_core` → `dialog/op_dialog` | 带实时状态栏的管理用书；扩展模式按 `op_api` 路由 | `storage djzc444:op` | 右键管理用书、成员用书「冬战管理用书」链接 |
| `djzc444:dialog/map_selection_router` → `dialog/map_selection_core` → `dialog/map_selection_dialog` | 地图选择页（1/101）；扩展模式按 `map_selection_api` 路由 | `storage djzc:game` | `djzc.option=18` |
| `djzc444:option/test_tool/dummy/config_router` → `option/test_tool/dummy/config_core` → `option/test_tool/dummy/config_dialog` | 测试假人控制台（假人系统唯一的动态对话框，3列排版，扩展模式按 `test_dummy_api` 路由，支持 `test_dummy_body_api`/`test_dummy_label_api` 注入）：根级`inputs`有三个控件——`hp`（`minecraft:number_range`，start=10、end=200、step=20，initial为选中假人生命上限，未选中时为玩家默认假人生命上限`djzc.test_dummy_def_hp`（10..200），无有效分数时20）、`team_sel`（`single_option`，id `0`/`1`/`2`分别对应无队伍/CT/T，initial按选中假人当前队伍置true）、`mode`（`minecraft:number_range`，start=1、end=3、step=1，initial为玩家当前召唤器模式）；正文显示选中假人编号/队伍/兵种/生命/6槽位状态（未选中时显示未选中提示，状态翻译键后缀用`sel_state`）、模式说明、当前模式和操作提示；`exit_action`为「保存配置」按钮；actions有23个按钮，顺序为领取假人召唤器、回满全部假人、清除全部假人、6槽位←主手、复制玩家装备、假人装备给玩家、清空假人装备、无兵种+8个兵种、回满假人血量、移除该假人。`exit_action`的`dynamic/run_command`模板调`save_config`（参数`hp`、`mode`、`team`：有选中假人时写回其生命上限并回满、应用队伍选项并调`lib_armor_sync`刷新换色；没有选中假人时把`hp`保存为玩家`djzc.test_dummy_def_hp`；有选中假人时把其兵种同步为玩家默认假人兵种`djzc.test_dummy_def_type`；保存玩家模式，提示后随`exit_action`退出对话框，不再重新打开）；兵种按钮用`dynamic/run_command`模板调`type_pick`（无论是否选中都把点击的兵种写入玩家`djzc.test_dummy_def_type`；有选中假人时改其兵种；没有选中假人时把滑块`mode`同步保存到玩家`djzc.test_dummy_mode`，用`hp`滑块和点击的兵种按该模式放置假人并自动选中）；左键召唤器有选中假人时按其生命上限、兵种和6槽位装备生成满血假人，没有选中假人时按玩家`djzc.test_dummy_def_hp`（无有效分数时20HP）和`djzc.test_dummy_def_type`（无有效分数时0无兵种）生成假人，并把本次兵种写回`djzc.test_dummy_def_type` | `storage djzc:test_dummy`（由 `config_core` 现场写入，含 `sel_state`、`hp_ini`、`team_none_ini`/`team_ct_ini`/`team_t_ini`、`mode_ini`、`template_save_config`、`template_type_0`…`template_type_8`、`test_dummy_body_api`、`test_dummy_label_api`） | 空手右键测试假人、持假人召唤器右键、管理用书「测试假人控制台」链接（`djzc.option=20`→`option/do_dummy_menu`→`menu`→`config_router`） |
| `djzc191:dialog/panel_core` → `dialog/panel_dialog` | 「191模拟器」动态面板（支持`djzc191_body_api`/`djzc191_label_api`注入）：10个按钮——获取QBZ-191全套、获取QBU-201、获取弹匣、获取弹药、获取防弹全甲、兵工装配、操作说明书、弹道遥测、清除在场弹头、返回管理用书；正文提示`djzc191.ui.panel.hint`为「调试与靶场请使用%1$s。」，通过`with`注入标题翻译键`djzc.dialog.test_dummy.title`并单独附带点击事件跳转测试假人控制台 | `storage djzc191:panel`（`api_body`、`api_label` 与面板宏参数） | 管理用书顶部与兵种管理系统、测试假人控制台同一行的「191模拟器」链接（`run_command` 调用 `function djzc191:dialog/panel_core`） |

7个动态对话框的顶层 `body` 数组末尾和 `actions` 数组末尾都有注入点，槽位为 `userbook_body_api`/`userbook_label_api`、`tp_system_body_api`/`tp_system_label_api`、`map_selection_body_api`/`map_selection_label_api`、`op_body_api`/`op_label_api`、`type_choose_body_api`/`type_choose_label_api`、`type_manage_body_api`/`type_manage_label_api`、`test_dummy_body_api`/`test_dummy_label_api`；`type_choose` 另有 `type_choose_status_bar_api` 注入到状态栏 `contents` 尾部。`djzc191` 对话框使用独立注入槽位 `djzc191_body_api`/`djzc191_label_api`：所有191对话框（主面板、兵工装配台、QBZ-191/QBU-201枪匠台、QBZ-191/QBU-201说明书、键位总览与逐键录入）的 `body` 数组末尾追加 `djzc191_body_api`；有多按钮 `actions` 数组的面板（主面板、兵工装配台、QBU-201说明书、键位总览与逐键录入）的 `actions` 数组末尾追加 `djzc191_label_api`。

多Addon注入规则：`storage djzc:api addons` 是按注册顺序保存 Addon 名字字符串的列表；各 Addon 把片段写在 `storage djzc:api addon_slots.<name>.<槽位>`（如 `addon_slots.djzc999.op_body_api`），并用 `addon_registered.<name>` 标记防止重复入列。每个对话框核心（`*_core`）在 `api=1` 时先调用 `djzc999:api/build`：复制 `addons` 到临时队列，递归出队；先由宏函数 `djzc999:api/build_gather` 用 `$(name)` 拼动态路径 `addon_slots.$(name).<槽位>` 把当前 Addon 的片段读进 `frag_*`，再调宏函数 `djzc999:api/build_one`（重新 `with storage djzc:api` 取快照）用相邻占位符 `'$(<槽位>)$(frag_<槽位>)'` 把字符串拼进 `storage djzc:api <槽位>` 聚合槽；核心随后把聚合槽复制到对话框参数 Storage，`api=0` 或缺失时为空串。片段以逗号开头，且不能含单引号或反斜杠（会破坏单引号 SNBT 字符串）。Addon 数量无固定上限，受命令链长度和递归深度限制。191模拟器对话框在打开前调 `game/lib_api_dialog_fetch`：`storage djzc:api addons` 存在且 `api=1` 时刷新 `djzc999:api/build`，把 `djzc191_body_api`/`djzc191_label_api` 复制到 `storage djzc191:api_dialog` 的 `body`/`label`，调用方再复制到各自宏参数 Storage（`api_body`/`api_label`）；`api=0` 或单行版无存储时两键为空串。

旧版静态 `data/djzc444/dialog/tp_system.json` 在 1108 改动里删了，传送系统现在只剩 `dialog/tp_system_dialog` 内联版。

共用的参数约定。

- `djzc:game`，`minute` 和 `second` 由 `second.mcfunction` 每秒写，`map_name` 由地图配置写。被 `$(...)` 引用的键缺一个，整次宏调用报错，对话框不显示。
- `djzc:type_manage`，`jzb`…`bzb` 是 `0/1` 开关，`*_color` 文本颜色，`*_ini` 复选框初值，`always_191` 是「人手一把191」开关（`0/1`，读取 `djzc.type` 假玩家 `人手一把191`），`always_191_color` 为其颜色，`always_191_ini` 为开关复选框初值，`preset1`…`preset8` 预设单选初值，`template_preset` 和 `template_confirm` 是 `dynamic/run_command` 模板（`template_confirm` 额外传 `always_191`），`minute`、`second` 是时间；`type_choose_body_api`、`type_choose_label_api`、`type_choose_status_bar_api` 与 `type_manage_body_api`、`type_manage_label_api` 是 `api=1` 时从 `storage djzc:api` 聚合槽复制的注入片段，`api=0` 或缺失时均为空串。
- `djzc444:op`，`boost`、`debug`、`gameflow`、`harmony`、`missile_mode`、`track_type`、`api`、`ciallo_reply` 是数值（`ciallo_reply` 0=参数化(0721得分法)、1=100%+21），`*_color` 是状态栏颜色（含 `ciallo_reply_color`），`op_body_api`、`op_label_api` 是聚合后的注入片段。
- `djzc:test_dummy`，`sel_state` 是 `sel`/`none`（选择状态翻译键后缀），`uid`、`hi`、`hd`、`hm` 是编号与生命数值，`hp_ini` 是生命值滑块初始值（有选中假人时为其生命上限，否则为玩家默认假人生命上限`djzc.test_dummy_def_hp`，无有效分数时20；未选中时`hi`/`hm`也取该值），`team` 是 `none`/`CT`/`T`，`team_none_ini`/`team_ct_ini`/`team_t_ini` 是 `team_sel` 单选控件三个选项的布尔初值，`team_color` 和六个 `*_color` 是文本颜色，`type` 是`none`或1-8号兵种代码（对应翻译键`djzc.type_<兵种>`；未选中假人时按玩家`djzc.test_dummy_def_type`映射默认假人兵种显示在状态栏“当前兵种”）；`spawn_hp`、`spawn_type`是`prepare_spawn`写入并传给`summon_pair`的宏参数，`spawn_x`/`spawn_y`/`spawn_z`是射线落点坐标；`mode_ini`是召唤器模式滑块初始值；`msg_mode`是`save_config`写入、给`save_config_msg`播报用的当前模式；`template_save_config` 和 `template_type_0`…`template_type_8` 是控制台「保存配置」(`exit_action`)与9个兵种按钮的 `dynamic/run_command` 模板字符串（保存模板带 `hp`、`mode`、`team_sel` 三个控件参数，`team_sel` 取 `single_option` 的选项 id；兵种模板带 `hp`、`mode`、`type` 三个控件/常量参数）。

### 6.3 对话框关系

- 百科主页 `wiki_notice` 连到 `wiki_before_play`、`wiki_map`、`wiki_how_to_play`、`wiki_type_intro`、`wiki_credits`。
- `wiki_map` 连到 `wiki_map_dz_djzc`、`wiki_map_jc_basic`、`wiki_type_intro`。两张地图页互相连，都能回百科主页。
- `wiki_type_intro` 连到八个 `wiki_type_*`，每页回兵种介绍目录。
- `wiki_before_play` 和 `wiki_how_to_play` 的正文链接指向 `wiki_map`，退出按钮都回 `wiki_notice`。
- `userbook` 静态和动态版的正文链接都含百科、统计、地图选择、管理用书，退出按钮进传送系统。
- 管理用书（`djzc444:op` 静态版与 `op_router`/`op_core`/`op_dialog` 动态版）顶部「兵种管理系统 | 测试假人控制台」同一行新增「191模拟器」链接（通过标题翻译键`djzc.dialog.op.simulator_191`），`run_command` 调用 `function djzc191:dialog/panel_core` 动态生成191模拟器主面板（支持API注入），原动作区「191模拟器」按钮已移除；面板的「返回管理用书」调 `function djzc444:dialog/op_router`，保留扩展模式路由。面板正文提示的「测试假人控制台」标题通过`with`注入`djzc.dialog.test_dummy.title`，点击执行`execute if data storage djzc:api addons run trigger djzc.option set 20`跳转。
- 扩展模式下，测试假人控制台（未选中与已选中假人两种状态）的按钮区末尾通过 `addon_slots.djzc191.test_dummy_label_api` 追加191模拟器按钮组：获取QBZ-191全套、获取QBU-201、获取弹匣、获取弹药、获取防弹全甲、兵工装配、操作说明书、弹道遥测与清除在场弹头；兼容模式不注入。
- `tutorial_end` 能结束教程、看进阶占位页或重播教程主页；`tutorial_gui3` 的「兵种选择」按钮直接打开静态 `djzc444:type_choose`。

### 6.4 快捷入口标签

- `data/minecraft/tags/dialog/quick_actions.json` 放 `djzc444:userbook`，按 G 键（`key.quickActions`）打开静态成员用书。
- `data/minecraft/tags/dialog/pause_screen_actions.json` 放 `djzc444:userbook` 和 `djzc777:tutorial/root`，ESC 暂停菜单能开成员用书或新手教程。

## 7. 函数接口与模块

下面是主要函数和模块的索引，路径相对 `data/djzc444/function/`。数据包函数不收独立参数，输入来自执行上下文、计分板和 Storage。

| 模块/函数 ID | 用途 | 调用注意 |
| --- | --- | --- |
| `djzc444:option/boost`、`djzc444:option/unboost` | 开关 boost 模式 | 会改多项游戏规则，关之前建议备份 |
| `djzc444:option/spectator_rejoin` | 旁观者一键重进：清 `djzc.option`、切冒险模式、按已有队伍传送到配装处并打开 `djzc444:team_selection` | 由 `djzc.option=19` 经 `game/game_userbook` 分发，也可直接 `function`；要玩家当 `@s` 执行；CT/T 分别送 `-405 30 -809` / `-397 30 -809`，无队伍先送默认起点 `-434 41 -709 -505 0`，选阵营后走 107/108 流程入队 |
| `djzc444:initialize` | 初始化存档 | 动很多游戏状态，不是常规重载入口，已有对局里别重复调 |
| `djzc444:dialog/type_choose_router`、`dialog/type_manage_router`、`dialog/op_router`、`dialog/userbook_router`、`dialog/tp_system_router`、`dialog/map_selection_router`、`option/test_tool/dummy/config_router` | 七个动态对话框的入口路由 | 要玩家当 `@s` 执行；按 `api` 模式与对应路由槽位决定走 `djzc999:api/<对话框>` 还是回退 `*_core`。`type_choose_router` 由 `option/do_choose_type` 清 `djzc.option`；`type_manage_router`、`userbook_router`、`map_selection_router` 清 `djzc.option`；`tp_system_router` 清 `djzc.tp` 与 `djzc.option`；`op_router` 与测试假人的 `config_router` 不清 trigger |
| `djzc444:dialog/type_choose_core`、`dialog/type_manage_core`、`dialog/op_core`、`dialog/userbook_core`、`dialog/tp_system_core`、`dialog/map_selection_core`、`option/test_tool/dummy/config_core` | 七个动态对话框的核心准备与宏模板调用 | 准备 Storage、`api=1` 时聚合注入片段，再调用对应 `*_dialog` 宏模板；Addon 接管后可自行调用 `*_core`（测试假人为 `option/test_tool/dummy/config_core`）回退核心 |
| `djzc999:api/type_choose`、`api/type_manage`、`api/op`、`api/userbook`、`api/tp_system`、`api/map_selection`、`api/test_dummy`、`api/noop` | 扩展接口宏隔离层与默认占位函数 | 需要 `with storage djzc:api` 调用；正文只有 `$function $(<槽位>_api)` 或 `return 0` |
| `djzc999:api/build`、`api/build_pop`、`api/build_gather`、`api/build_one` | 多Addon注入片段递归聚合 | 各动态对话框核心在 `api=1` 时调用 `build`；`build_pop` 出队并清 `frag_*`，`build_gather` 宏函数按 `name` 读分槽写入 `frag_*`，`build_one` 宏函数再把 `frag_*` 拼进根级聚合槽；宏参数在调用时快照，所以读分槽与拼接必须分两次 `with storage` 调用；`addons` 列表遍历完自动结束 |
| `djzc999:initialize`、`djzc999:enable`、`djzc999:disable`、`djzc999:load`、`djzc999:type_choose_api_handler` | 示例 addon 初始化、分槽开关、加载提示与路由示例 | `initialize` 每次执行都会设 `api=1`，仅首次（`addon_init` 不为 `1`）才调 `enable` 开启示例Addon并写入分槽、设 `debug=1`、`addon_init=1` 并弹教程；已初始化后再次切换扩展模式不会自动启用示例Addon；`enable` 注册名字到 `addons`、写 `addon_slots.djzc999.*` 并调用 `djzc999:api/build`，`disable` 恢复占位并移除 `addon_slots.djzc999`，两者不动 `api`；`load` 注册在 load 标签 |
| `djzc191:game/lib_api_register`、`lib_api_on_game_start`、`lib_api_on_game_end`、`lib_api_on_class_change`、`lib_api_cleanup_world`、`lib_api_prone_reset`、`lib_api_route_type_choose`…`lib_api_route_test_dummy`、`lib_api_dialog_fetch` | 191模拟器接入冬季战场API的注册、生命周期钩子、残留清理、七框透传路由与对话框注入片段获取（共14个函数） | `lib_api_register` 由 `djzc444:load` 与 `djzc444:initialize` 调用，可重复执行；写入 `storage djzc:api` 的 `addons`、`addon_registered.djzc191`、`addon_slots.djzc191.test_dummy_label_api` 和七个路由槽位（仅缺键/空串/`djzc999:api/noop` 时填191透传处理器）；三个钩子由 `#djzc999:on_game_start`/`on_game_end`/`on_class_change` 调起，开局与结束静默清除三世界在飞弹头、让卧姿玩家退出并清理卧姿载体/压顶实体、清除左键交互实体，换兵种仅对玩家生效（测试假人换兵种直接返回）；七个 `lib_api_route_*` 各自只调对应冬战核心函数或 `config_core`，不改变界面 |
| `djzc191:dialog/panel_core`、`panel_dialog` | 191模拟器动态主面板 | `panel_core`调用`lib_api_dialog_fetch`把`djzc191_body_api`/`djzc191_label_api`复制到`storage djzc191:panel`的`api_body`/`api_label`后调`panel_dialog`，面板`body`/`actions`末尾带`$(api_body)`/`$(api_label)`注入点；正文提示通过`with`注入`djzc.dialog.test_dummy.title`并为标题单独绑定跳转测试假人控制台的`click_event` |
| `djzc777:tutorial/start`、`djzc777:tutorial/end` | 开始或结束实境教程 | 要玩家当 `@s` 执行，会改教程阶段分值、阵营、重生点和玩家位置，还依赖固定地图坐标。开始页按钮现在走 `djzc.option=106` 而不是独立 `open` 函数 |
| `djzc444:option/no_clever` | 防作弊：非教程地图误用一键占点 trigger 时扣 75 血并提示 | 由占点按钮在地图不符时转发；玩家死亡后额外提示并 `schedule clear` |
| `djzc444:game/start`、`game/end_custom`、`game/end_ct`、`game/end_t` | 开始或结束一局 | 内部流程函数，直接调会动全局对局状态 |
| `djzc444:game/game_flow`、`flow_begin`、`flow_a_b`、`flow_c_d`、`flow_end` | 对局流程状态机 | 占点、启动器或时钟触发 |
| `djzc444:points/x_point`、`x_point_reset`、`x_occupy_by_t`、`x_occupy_by_ct` | 通用占点更新、复位与占领回调 | `x_occupy_by_ct` 目前没人调，属于预留 |
| `djzc444:score/*` | 分数制：`load` 配置与缺省值、`tick` 时钟/阵亡取消指令/高威胁标记/指令窗口、`occupy` 占点得分、`kill_*` 击杀得分、`actionbar` 得分动作栏提示、`settle`/`settle_one`/`settle_xp` 结算发经验、`peace_win` 和平挑战、`msg_*` 步话机计分、`order_*` 指令结算与点位检测、`high_threat_point` 战区高威胁标记、`uid` 玩家编号 | 全部内部函数；入口由 `load`、`tick`、`second`、`game/ctmsg/*`/`game/tmsg/*`、`end_ct`/`end_t`、`killed_credit` 调起，宏函数用 `with storage djzc:score`、`storage djzc:score team.*`/`ab.*`/`order.*` 或 `djzc:map <点位>` 调用 |
| `djzc444:points/starter_x`、`c_starter`、`d_starter` | 启动器激活、C/D 点启动器阶段结算 | 宏读 `storage djzc:map` 的启动器字段 |
| `djzc444:points/airport_x` | 机场补给与地对空导弹触发 | 宏读 `airport_ct` / `airport_t` |
| `djzc444:game/game_starter_x`、`game_starter_display`、`game_starter_nodisplay`、`game_starter_reset` | 启动器展示框检测、盔甲架高亮/清除、开局复位 | 宏读启动器坐标和 `frame_facing` |
| `djzc444:game/lib_*` | 战斗与支援机制 | tick 调度，内部实现 |
| `djzc444:game/lib_armor_sync`、`game/lib_armor_sync/ct`、`game/lib_armor_sync/t`、`game/lib_armor_sync/all_of` | 换队、首次入队或发白板时同步全身盔甲的纹饰材料，统一覆盖全部玩家与全部 `mannequin`（实体类型标签 `#djzc444:can_sync_armor`） | 全场扫描，按 `team` 判 CT/T，只改 `trim` 组件，不碰耐久和附魔；`all_of` 统一遍历装备槽（护甲四格与主副手），玩家再额外扫背包（`container.0..35`）、光标和合成格；玩家与假人都按 `djzc444.armor_team` 判是否已同步，盾牌按队伍/和谐模式/`scj` 换。换队、发装备、切和谐模式时主动请求一次，`second` 每秒再兜底一次 |
| `djzc444:weapon/shield` | 统一发 tv 盾作为白板，随后由 `lib_armor_sync` 按队伍/兵种/和谐模式替换 | 由 `suit_jzb` / `suit_scj` 调用，要玩家当 `@s` |
| `djzc555:raycast/block`、`raycast/entity` | 通用射线检测入口 | 可配 `ray_sleep` 让检测跨 tick 走，结果走 `internal/on_result` 回调 |
| `djzc555:raycast/ground`、`raycast/rocket` | 轰炸指示器和雷枪的玩法入口 | 固定即时、固定开轨迹粒子，参数见[7.4](#74-射线检测雷枪与轰炸指示器djzc555--djzc444gamelib_) |
| `djzc555:raycast/particle/end_rod`、`particle/campfire_cosy_smoke` | 切换轨迹粒子 | 写 `storage djzc555:raycast particle`，两个玩法入口各自会调 |
| `djzc555:raycast/spawn_at_result` | 生成落点标记 | 宏来源 `storage djzc555:raycast result` |
| `djzc666:game/lib_missile_*`、`missile_scan`、`missile_fox`、`missile_rifle`、`missile_sam` | 导弹制导、近炸引信、扫描与发射 | 发射函数由成就奖励调用 |
| `djzc888:map_swich`、`dz_djzc/main`、`jc_basic/main`、`game_map_selection`、`tick` | 地图元数据注册与选择 | `map_swich` 按 `map djzc.map` 调地图配置写 `storage djzc:map`，`game_map_selection` 由 tick 调 |
| `djzc444:option/test_tool/*` | 开发测试工具 | 只给调试用 |
| `djzc444:option/test_tool/dummy/*` | 测试假人工具：`menu` 经 `config_router` 打开唯一的测试假人控制台（`option/do_dummy_menu` 清 trigger 后转调），管理用书里「测试假人控制台」链接走 `djzc.option=20`，`config_router` 按 `api` 与 `test_dummy_api` 路由到 Addon 或回退核心，`config_core` 汇总选中假人状态、滑块与队伍控件初始值、动态命令模板和 `test_dummy_body_api`/`test_dummy_label_api` 注入片段后打开 `config_dialog`（唯一控制台宏模板，展开缩进写法），`config_dialog` 带 `hp`/`team_sel`/`mode` 三个根级 `inputs` 控件、23个按钮和 `exit_action`「保存配置」；`save_config`（宏，参数`hp`、`mode`、`team`）有选中假人时把生命值写回选中假人的上限并回满、把其兵种同步为玩家默认假人兵种 `djzc.test_dummy_def_type`、按 `team`（0无队伍/1CT/2T）应用队伍并调 `game/lib_armor_sync` 刷新换色，没有选中假人时把 `hp` 保存为玩家默认假人生命上限 `djzc.test_dummy_def_hp`，并保存玩家模式，提示后随 `exit_action` 退出对话框（不调用 `config_core`，否则退出后会把对话框重新拉起）；`type_pick`（宏，参数`hp`、`mode`、`type`）无论是否选中都把 `type` 写入玩家默认假人兵种 `djzc.test_dummy_def_type`，在有选中假人时改其兵种并走 `type_apply`，没有选中假人时把`mode`写入玩家 `djzc.test_dummy_mode`、把`hp`/`type`写入 `spawn_hp`/`spawn_type`，调 `spawner_dispatch` 按模式放置后由 `select_new` 按 `#next` 编号设选中并刷新控制台；`spawn`/`spawn_20` 生成200HP/20HP无兵种假人，`prepare_spawn` 有选中假人时把其生命上限和兵种读入 `spawn_hp`/`spawn_type`，否则读玩家 `djzc.test_dummy_def_hp`（无有效分数时20HP）和 `djzc.test_dummy_def_type`（无有效分数时0无兵种）（由 `spawner_left` 调用，`spawner_left` 生成后把本次 `spawn_type` 写回玩家默认假人兵种 `djzc.test_dummy_def_type`），`spawner_dispatch` 按玩家 `djzc.test_dummy_mode` 分发到 `spawner_mode1`/`2`/`3`，`summon_pair`（宏，读`spawn_hp`/`spawn_type`）在当前位置生成mannequin和同位置interaction并绑定编号、生命、兵种与相反阵营，`spawn_finish` 套用兵种、把选中假人的6槽位装备复制给新假人、重置新假人 `djzc444.armor_team` 并调 `game/lib_armor_sync` 后收尾，`type_apply`以假人为`@s`执行`type/type_<兵种>`（无兵种只调`tag_clear`），`change_type`按trigger 40-48改兵种（兼容保留）并写入玩家默认假人兵种 `djzc.test_dummy_def_type`，`team_ct`/`team_t`/`team_none`为旧trigger 11-13兼容保留；`on_interact`、`config_router`、`config_core`、`equip_*`、`heal_one`、`remove_one`为右键配置与控制台链路，`remove_one_msg`/`save_config_msg`为动作栏提示宏函数（`[假人%1$s号]`前缀由`djzc.msg.test_dummy.prefix`加`with`注入编号，没有单个假人的回满全部/清除全部/未选中保存配置不带前缀）；`spawner_give`/`spawner_right`/`spawner_left`/`spawner_mode1`/`spawner_mode2`/`spawner_mode3`/`spawner_place`/`spawner_place_at`为假人召唤器道具链路，`spawner_right`调`config_router`打开控制台，`spawner_left` 检查主手召唤器和旁观者后调 `prepare_spawn` 再调 `spawner_dispatch`；`spawner_mode1` 复制玩家位置、视角、姿态与皮肤档案（`standing`/`crouching`/`fall_flying`，爬行按 `djzc.crawling` 映射为 `fall_flying`），玩家睡觉时复制 `sleeping_pos` 并设 `pose:"sleeping"`；`tick` 每 tick 更新玩家爬行状态 `djzc.crawling`；`health_tick` 每 tick 读取假人 `Health×10` 与 `djzc.test_dummy_prev` 比较，掉血且剩余生命大于0时调 `on_hit`→`report_hit` 播报实际掉血并刷新 `CustomName`，同时把上次生命×10和生命上限镜像到配对交互实体的 `djzc.test_dummy_last`/`djzc.test_dummy_max`；假人生命归零或实体消失后由交互实体孤立清理分支调 `dead_cleanup`，首次检测只给交互实体加 `djzc.test_dummy_dying` 标记、留到下一 tick 等玩家击杀成就奖励写入队列，下一 tick 再调 `dead_report` 用镜像的上次生命算出阵亡致命伤害（剩余HP为0）交 `report_death` 宏播报动作栏并 `tellraw @a` 原版死亡消息；玩家击杀由隐藏成就 `djzc444:tool/dummy_killed` 的 `player_killed_entity` 奖励 `killed_credit` 把击杀者UUID经 `killed_record` 追加进 `djzc:test_dummy_death` 的 `queue` 队列（不依赖阵亡假人实体仍在场），`report_death` 调 `death_credit_load` 取队首UUID写入 `djzc:test_dummy_hit` 的 `u0`…`u3` 并删除该条，再由 `death_player_tellraw` 用目标选择器 `@a[nbt={UUID:[I;u0,u1,u2,u3]}]` 直接匹配在线击杀者并以击杀者为执行者用 `death.attack.player` 播报（击杀者名用 `{selector:"@s[nbt={UUID:[I;...]}]"}` 注入），队列为空或击杀者不在线时用 `death.attack.generic`，受害者名称为金色 `djzc.msg.test_dummy.death_name`（`[假人%1$s号]`），播报后 `kill` 交互实体；`hitbox_tick`每 tick 清理配对假人已不存在的孤立交互实体（改走 `dead_cleanup`），并按配对假人的`pose`把交互框展开为对应姿态略大的碰撞箱（`standing` 0.8×2.0、`crouching` 0.8×1.7、`swimming`/`fall_flying` 0.8×0.8、`sleeping` 0.4×0.4）或收起为0×0，并在交互实体出现`attack`记录时调`attack_hint`/`attack_notify`按UUID匹配左键玩家播报提示；`on_interact` 发现配对假人已不存在时同样调 `dead_cleanup`；`load`/`tick`已挂到`djzc444:load`/`djzc444:tick` | 右键配置仅创造模式或debug模式玩家且主手为空时生效；`spawn*`/`menu`要玩家当`@s`执行；`type_apply`以假人为`@s`，`type/type_*`里的`give @s`等玩家专属命令对假人静默失败，`item replace entity @s armor.*`盔甲和兵种tag正常生效；假人召唤器左键由`post_piercing_attack`附魔触发（要求饥饿值大于6），右键由`djzc.r_click6`检测 |

### 7.1 地图元数据接口（`djzc888`）

- `djzc888:map_swich` 是地图系统的加载入口，读虚拟玩家 `map djzc.map`，`1` 调 `djzc888:dz_djzc/main`，`101` 调 `djzc888:jc_basic/main`。
- 每张地图的 `main.mcfunction` 用 `data merge storage djzc:map { ... }` 写元数据，顺手写 `storage djzc:game.map_name`。
- `djzc888:tick` 每 tick 调 `djzc888:game_map_selection`，读玩家 `djzc.map` 的 `1..1000`（常规地图 `1..100`、教程地图 `101..200`），原值写进虚拟玩家 `map djzc.map`，再调 `map_swich`。
- `game/start` 也会调 `map_swich`，保证开局用当前选的地图。
- `flow_begin`、`flow_a_b`、`flow_c_d`、`flow_end`、`c_starter`、`d_starter` 用 `$function djzc888:$(name)/unique` 调当前地图的特色函数；`starter_x` 和 `x_occupy_by_*` 经 `game_flow` 间接进流程。`$(name)` 来自 `storage djzc:map map_data.name`。
- `storage djzc:map` 常用字段如下。

| 键 | 字段 | 用途 |
| --- | --- | --- |
| `map_data` | `name` | 地图代码，用于 `djzc888:$(name)/unique` |
| `a_point` / `b_point` / `c_point` / `d_point` | `x`、`y`、`z`、`dx`、`dy`、`dz`、`glass_x`、`glass_y`、`glass_z`、`NAME`、`name`、`gameflow` | 战区范围、玻璃颜色复位坐标、显示名、占领后的流程值（A/B 为 `1`，C/D 为 `2`） |
| `airport_ct` / `airport_t` | `x`、`y`、`z`、`dx`、`dy`、`dz`、`name`、`TEAM`、`team`、`ENEMY_TEAM`、`enemy_team` | 机场区域、阵营和补给计分板后缀 |
| `c1`…`c3` / `d1`…`d3` | `x`、`y`、`z`、`NAME`、`name`、`frame_facing` | 启动器展示框位置、显示名和朝向 |
| `tp_a`…`tp_af4` | `x`、`y`、`z` | 传送目的地坐标 |

- 两张图现在的差别。`dz_djzc` 写机场 `airport_ct` / `airport_t` 和 `tp_af1`…`tp_af4`；`jc_basic` 的机场和空中出生点字段被注释，不写；`jc_basic` 的 D 点 `glass_x/glass_y/glass_z` 还是 `-458/60/-761`，跟 `dz_djzc` 一样，迁移或复位玻璃前先核。
- `data merge` 不删旧键。同一存档从 `dz_djzc` 切到 `jc_basic` 时，`airport_ct`、`airport_t`、`tp_af1`…`tp_af4` 这些没被覆盖的键会留着旧图的值，17-20 号传送和机场逻辑照样可能用旧坐标。切图之后按需清 `storage djzc:map`。
- 现在没有默认地图。全新存档必须先设 `map djzc.map`，否则 `map_data` 不存在，开局流程加载不了。见[5.7](#57-地图选择与开局前置)。

### 7.2 占点与启动器

- `points/x_point` 每 tick 由 `tick.mcfunction` 以 `with storage djzc:map <point>_point` 调用，只在 A/B 为 `0`、C/D 为 `1` 时执行。
- 占点进度挂在 `djzc.point` 上的 `T_$(NAME)`（内部累计，初始 `1040`）和 `T_S$(NAME)`（对外进度，初始 `60`），比较常量 `#0/#15/#60/#1000/#1040` 在 `djzc.time`。每 tick 取点内最近一名 T 玩家让 `T_$(NAME)` 减 `2`，再取最近一名 CT 玩家加 `1`；`T_$(NAME) <= 1000` 时 `T_S$(NAME)` 减 `1`、累计值回 `1040`；`T_$(NAME) > 1040` 时 `T_S$(NAME)` 加 `1`、累计值回 `1002`；`T_S$(NAME) <= 0` 调 `x_occupy_by_t`，进度回 `60`。
- BossBar `djzc_point:<name>` 显示 `T_S$(NAME)`（`djzc.point`），上限 `60`（`#60`）。`T_S <= 15`（`#15`）红色，否则蓝色，点内没人时隐藏。
- `x_occupy_by_t` 把玻璃改红、把该点流程值设成地图配置里的 `gameflow`、播占点音效、给点内 T 玩家加 `djzc.occupy`，然后调 `game_flow`。`x_occupy_by_ct` 把玻璃改回蓝并复位进度，目前没有调用方。
- `game_starter_x` 读展示框 `ItemRotation`，值为 `7` 时调 `points/starter_x` 激活启动器，展示框旋转复位成 `0`。展示框实体不见时会按 `frame_facing` 自动补一个 `glow_item_frame`。
- `points/starter_x` 清启动器高亮、播音效、把这个启动器在 `djzc.gameflow` 里设 `1`，再调 `game_flow`；同时给展示框旁最近的非旁观玩家 `+#starter`（`djzc.option`，默认 `150`），动作栏提示「激活启动器[X]+150」（`ab.starter.<c1-d3>`），不区分阵营，规则见[7.7](#77-分数制djzcscore)。
- `game_starter_display` 给启动器附近的盔甲架加发光和定位栏，`game_starter_nodisplay` 清发光并把定位栏传输范围设 `0`。
- C 点启动器全激活后，`game_flow` 调 `c_starter`，`B+` 设 `2`，随后 `game_flow` 把 `C` 设 `1`、`B+` 设 `0`，C 点开放占领，C1-C3 置 `-1`。D 点同理。

### 7.3 导弹系统（`djzc666`）

- 武器。空空导弹 `blaze_rod`，`custom_data.tags=["djzc.missile.aa"]`，每次发 `4` 个，冷却 `3` 秒；空地导弹 `breeze_rod`，标签 `djzc.missile.ag`，每次 `8` 个，冷却 `3` 秒；地空导弹发射器 `bone`，标签 `djzc.missile.ga`，每次 `8` 个，冷却 `3` 秒。
- 发射和扫描由隐藏成就触发。消耗 `djzc.missile.aa` 走 `djzc666:tool/missile_fox` → `missile_fox`，`djzc.missile.ag` 走 `missile_rifle`，`djzc.missile.ga` 走 `missile_sam`。长按 `blaze_rod` / `breeze_rod` / `bone` 走 `missile_scan` / `missile_ag_scan` / `missile_ga_scan`，扫锥形范围内的玩家并让他们发光。
- 导弹实体是 `minecraft:snowball`，带 `missile`、`AA` / `AG` / `GF_AA` 和 `CT_*` / `T_*` 标签，`Owner` 存发射者 UUID，`PortalCooldown` 当引信倒计时。
- 制导模式看 `missile_mode djzc.option`，`1`（默认，`initialize` 复位值）向量法 Motion 制导，`0` TP 瞬移制导。分发器 `lib_missile_track_do` 用 `if matches 1 run return run function` 提前返回，模式 0 的两条 `tp` 不再重复挂 `unless` 条件。目标判定看 `track_type djzc.option`，默认 `0` 用 `AF` / `GF` 标签，`1` 用 `is_on_ground` / `no_on_ground` 谓词。
- 近炸引信，敌方 `AF` / `GF` 单位进导弹 `3` 格内就把 `PortalCooldown` 置 `0`；导弹撞上非可替换方块也会自爆。干扰弹现在直接当作敌方单位被追踪，旧版「命中抛出的物品」诱饵逻辑已删。
- 伤害，`lib_missile_damage` 对 `AA` 造成 `84` 点、半径 `5` 格，对 `AG` 造成 `46` 点、半径 `5` 格。`GF_AA` 导弹同时带 `AA` 标签，吃 `84` 点那档。
- 敌导弹告警在 `djzc.time2` 的 `刻=20` 和 `刻=10` 执行，每 0.5 秒一次，给 `100` 格内的敌方空军/地面单位显示「敌导弹」。

**喷火器**（`game/lib_flame_*`）

本体是木炭，`custom_data.tags` 挂 `djzc666.flame_thrower`。`consumable` 的 `consume_seconds` 写到 3600 秒，长按就一直算「使用中」，正常打一局根本走不到消耗那一步，等于无限火力。发放交给 `weapon/flame_thrower`，现在由冈格尼尔兵种 `type_ggne` 调用，替掉了原来的刺雷；刺雷挪去 `type_ggne_classic`，留给活动和怀旧局。

触发靠隐藏成就。`minecraft:using_item` 每 tick 对正在用的物品触发一次，`rewards` 指向 `game/lib_flame_fire`，函数第一行就 `advancement revoke`，下一 tick 重新触发。松手自然停，不用额外判断。

扫射分两层。`lib_flame_sweep` 只做调度，自己不带宏：算出 `d = #seg × 0.5` 塞进 `storage djzc666:flame`，然后 `execute store result score #go ... run function game/lib_flame_step with storage`。`step` 返回 `1` 就继续，返回 `0` 说明撞墙了，`sweep` 看 `#go` 决定要不要递归。`$(d)` 这种宏只能靠 `with storage` 带进函数，调度和执行必须拆开。之前偷懒合并过一次，宏上下文丢了，几十条命令一条都没跑，火喷不出来。

遮挡每 0.5 格查一次。`unless block ~ ~ ~ #minecraft:replaceable` 成立就 `return 0`，墙后不再生成。步进不能图省事用 1 格，1 格厚的墙正好从两个采样点中间漏过去，看起来就是穿墙。

粒子是 `particle minecraft:flame ^ ^ ^ 0 0 0 0 1 force`。delta 三个 0 是有意的，粒子不随机偏，全落在视线上，连起来一根笔直火柱，不是锥形散开。

命中范围是段位置 2.2 格内的实体。`flame_caster_<uid>` 排掉自己，`flame_hit` 排掉本 tick 已经结算过的。近的段先判，同一个目标一 tick 只挨一次。

伤害 `damage @s 15 djzc444:flame by @e[tag=flame_caster_<uid>,limit=1]`，接 `data merge entity @s {Fire:60s}` 点三秒。`djzc444:flame` 在 `data/minecraft/tags/damage_type/` 中挂了 `#is_fire`、`#bypasses_cooldown`（每 tick 都吃满，不被受击免疫吞掉）、`#no_knockback`、`#bypasses_shield`、`#panic_environmental_causes`、`#burns_armor_stands`、`#ignites_armor_stands`。`by` 把击杀记到喷火者头上，死亡消息因此走 `.item` 变体显示手中「喷火器」。`Fire` 是 short，写成 `60` 会因类型对不上静默失败，火根本不烧。

同队豁免读 `caster_team`，施法者没队伍就存空串，`burn` 里先用 `unless data storage djzc666:flame {caster_team:""}` 拦一道。不能顺手写 `@s[team=]`，那个选择器是「不在任何队伍」，会把所有无队伍生物都算成同队，普通怪一只都打不到。

多人靠 `#uid djzc666.flame_uid` 递增，一人一个 `flame_caster_<uid>`，各排各的。`flame_hit` 是全局的，每 tick 开头清空，两个人喷同一个目标就各结算一次，本来也该这样。

音效照抄 `lib_fly`，一行 `execute at @s run playsound entity.creeper.primed`，每 tick 一次。

### 7.4 射线检测、雷枪与轰炸指示器（`djzc555` / `djzc444:game/lib_*`）

合并后的`djzc555`是超集库：冬战旧入口（`block`、`entity`、`ground`、`rocket`、`spawn_at_result`）与191模拟器高精度弹道分段（`segment`，`ray_type=4`）共用同一套计分板、marker字段与`storage djzc555:raycast`。

191高精度弹道分段的关键约定：

- 调用：`game/lib_ballistics_tick_bullet_ray`在起点执行`raycast/segment`，`storage djzc555:raycast seg.steps`为分段步数、`seg.particle`为1时按`particle_segment`每2步(0.8格)生成亮金曳光；`segment`给marker设`ray_type=4`、`ray_step=4`、`ray_sleep=0`、`ray_keep=0`，直接`facing entity @e[tag=djzc555.seg_end] feet`朝向分段终点，再走`step_segment`（0.4格/步）。
- 检测：`check.mcfunction`在`ray_type`3..4时转`check_bullet`：未加载区块保护、建筑高度外空域放行、`#djzc555:bullet_passable`与开启的门/活板门/栅栏门直接穿透、`#djzc555:bullet_penetrable_soft`（及12.7mm的`bullet_penetrable_metal`）轻质掩体贯穿并调`pen_dedup`单格去重、否则命中方块；随后对`type=!#djzc555:non_living`做16格粗筛并调`check_bullet_entity`双`dx=0`真实AABB判定（候选收尾选择器带`dx=-0.92,dy=-0.92,dz=-0.92`局部盒，排除旁观玩家、DeathTime>0尸体）。
- 结果：`hit.mcfunction`/`miss.mcfunction`写`result.hit_type`（`miss`/`block`/`entity`），`ray_type`3..4时`result.distance`换算为`(ray_dist+命中补1或0)×ray_step×0.1`格；施法者`djzc555.ray_caster`标签按`#cur_uid djzc555.ray_uid`（`@e`，`ray_type=4`不清理）精确移除，不再依赖`sort=nearest`。`ray_type`3..4命中实体时还调`internal/check_part`把分部位结果写进`result.part`。`pen_dedup`在贯穿新格且该格属于`#minecraft:ice`时置`#djzc555_pen_ice djzc555.ray_uid=1`，`lib_ballistics_tick_bullet_ray`在分段射线返回后读取它，给带`djzc191.shooter`标签的射手发放`djzc191:ice_breaker`（薄冰而已）。
- 旧入口（`ray_type`0/1/2）仍走`#minecraft:replaceable`与`check_large`原逻辑；`step.mcfunction`对`ray_type=3`不生成宏粒子，对0/1/2与4行为不变。

射线检测有两种跑法。`ray_sleep=0` 是老样子，单 tick 同步递归 `start` → `step` → `check` → `step`，调用完同一 tick 就能读 `storage djzc555:raycast result`。`ray_sleep=N` 会把递归拆开，`check` 在每步末尾 `return 0`，`djzc555:tick` 每 tick 按 `ray_timer` 推进一步，轨迹看得见。sleep 模式下结果延迟产生，后续逻辑挂到 `internal/on_result`，别在调用后立刻读 storage。

步长和粒子参数都存进每条射线 marker 自己的 `data` compound，用 `with entity @s data` 传宏。多条射线并存不会串参数，`ray_uid` 也真正启用了，施法者标签按 UID 清。宏规则帮了忙，字符串标签插入时不含引号，数值标签不带类型后缀，所以 `$(id)` 能直接当粒子名、`$(step)` 能直接当坐标。

轨迹粒子是一条宏命令 `$particle $(id) ~ ~ ~ $(delta) $(speed) $(count) $(mode) $(viewers)`，配置写在 `storage djzc555:raycast particle`。正式版只留两个预设，`end_rod` 和 `campfire_cosy_smoke`。`ray_particle` 还是开关，`0` 关、`1..` 开，跟以前一样。

四个入口的参数。

| 入口 | 轨迹粒子 | sleep | 备注 |
| --- | --- | --- | --- |
| `raycast/block` | 沿用当前 storage | 外部可配，默认 `0` | 通用工具入口，`ray_type=0` |
| `raycast/entity` | 沿用当前 storage | 外部可配，默认 `0` | 通用工具入口，`ray_type=1` |
| `raycast/ground` | 固定 `minecraft:end_rod` | 固定 `0` | 轰炸指示器，`ray_step=10`、`ray_max=400` |
| `raycast/rocket` | 固定 `minecraft:campfire_cosy_smoke` | 固定 `0` | 雷枪，`ray_step=10`、`ray_max=400` |

两个玩法入口把 `ray_sleep` 钉死在 `0`，因为 `lib_boom_single` 和 `lib_rocket_fire` 都是调用完立刻读 result 的写法。计分板分数是持久的，测试时谁设过 `ray_sleep=2`，下一次右键萝卜钓竿就会沿用，标记直接不生成。想给通用入口配 sleep，用完记得把分数清回 `0`。

计分板参数，`djzc555.ray_dist` 步数、`ray_max` 最大步数、`ray_type`（`0` 方块、`1` 实体、`2` 两者）、`ray_step`（值 ×0.1 = 格数）、`ray_particle`、`ray_sleep`、`ray_timer`、`ray_uid`、`ray_keep`。

结果字段有 `hit`、`x` / `y` / `z`、`distance`、`steps`、`uid`；实体检测额外写 `entity` UUID，方块检测写 `block` 状态；枪械弹头（`ray_type` 3..4）命中`#djzc555:humanoid`或`#djzc555:big_target`时另写`part`（`head`/`body`/`legs`）。`result` 还是全局单例，即时调用方读完就用。每条射线结束时会另存一份到 marker 的 `data.result`，`on_result` 用宏拿到自己那份，不受后来者覆盖。需要跨 tick 或事后查询时把 `ray_keep` 设 `1`，结果按 uid 写进 `storage djzc555:raycast results.u<N>`，用 `internal/consume_result` 取走并删除。默认不存槽，免得即时调用把槽堆起来。

实体命中判定不能直接量到实体脚部的距离。实体选择器的 `distance` 算的是脚部坐标，射线却在眼高飞，水平射击时两者差一个身高，`distance=..0.3` 这种阈值永远不成立。普通体型是先把检测点下移 1.2 格，再查 0.7 格内的实体脚部，覆盖站立生物的身高落差。大型目标（末影龙、恶魂、监守者、凋灵等）身体高度远超一个采样点，由 `internal/check_large` 按体型分三档处理：`#djzc555:tall_target` 是窄体（监守者、铁傀儡、凋灵、劫掠兽、骆驼、远古守卫者），两层检测点下移 1.2 / 2.4 格、半径 0.9 / 1.5 格；`#djzc555:wide_target` 是宽体（恶魂、快乐恶魂、巨人），检测点下移 2.5 格、半径 3.2 格；末影龙用三个半径 8 格的球分别压在下移 0 / 4 / 8 格处，近似它 16 格宽 8 格高的碰撞箱。`#djzc555:big_target` 是以上三者的总表，普通体型的检测用 `type=!#djzc555:big_target` 把它们排掉。函数开头先粗筛 12 格内有没有大型目标，没有就直接返回，普通射线不会为此多扫实体。要覆盖新的巨型生物，往 `data/djzc555/tags/entity_type/` 下对应的标签里加类型即可。`check` 圈到实体后先把目标 UUID 写进 marker 的 `data.hit_entity`，`hit` 直接读这份 UUID，不再用第二次选择器去挑，避免擦边时挑错人。所以 `result.entity` 只在真命中实体时出现：`ray_type=2` 命中方块时不写 `entity`，命中实体时不写 `block`。

分部位判定由 `internal/check_part` 完成，与 `check_large` 放在同一目录，只在枪械弹头（`ray_type` 3..4）命中实体时由 `hit.mcfunction` 调用：`@s` 是命中实体、`storage djzc555:raycast result` 已写入命中点的 `x`/`y`/`z`，函数用 `result.y - Pos[1]` 换算相对脚底高度（0.001 格单位），只对 `#djzc555:humanoid` 与 `#djzc555:big_target` 写 `result.part`（默认 `body`，高度达到头阈值写 `head`，低于腿阈值写 `legs`），其余实体不写 `part`。标准人形阈值头 ≥1450、腿 <750，另行为苦力怕（1200/600）、凋灵骷髅（1800/1000）、末影人（2175/1218）覆盖；大型生物复用 `tall_target`/`wide_target`/`ender_dragon` 名单并按各自碰撞箱高度换算（头顶 25% 为头、脚底 42% 为腿）：骆驼 1781/998、远古守卫者 749/419、铁傀儡 2025/1134、劫掠兽 1650/924、监守者 2175/1218、凋灵 2625/1470、恶魂与快乐恶魂 3000/1680、巨人 9000/5040、末影龙 6000/3360；新增大型生物需在 `check_part` 补一行阈值。`#djzc555:humanoid`（`data/djzc555/tags/entity_type/humanoid.json`）收录标准人形及苦力怕、凋灵骷髅、末影人。老射线入口（`ray_type` 0/1/2）不调用 `check_part`，不会出现 `result.part`。玩家与假人命中时 `check_part` 先调同目录的 `internal/check_part_lying` 判断躺平姿态：睡觉（玩家带 `sleeping_pos`、假人 `pose:"sleeping"`）沿脚下床方块的 `facing` 投影，`s>=-0.07` 格判 `head`、其余 `body`（0.2 碰撞箱够不到腿，脚下不是床时按 `body`）；玩家鞘翅滑翔（`predicate djzc444:is_fall_flying`）原版模型以脚为轴、0.6 碰撞箱全部落在腿，直接判 `legs`；爬行/水中游泳（玩家现场用 `at @s anchored eyes positioned ^ ^ ^` 眼高 ≤0.6 检测，与 `dummy/tick` 同法；假人 `pose` 为 `swimming`/`fall_flying`）把 0.6 碰撞箱沿朝向投影三等分，用 `at @s rotated ~ 0 positioned ^ ^ ^1` 召唤带 `djzc555.ray_marker` 标签的探针 marker 读出水平朝向向量做投影，`s>=+0.1` 格判 `head`、`s<-0.1` 格判 `legs`、其余 `body`；睡觉的 `-0.07` 格阈值按原版模型平移 1.52 格沿用 1.45/0.75 换算，水中游泳按水平朝向近似、未计俯仰。命中躺平姿态后子函数把假名 `#part_lying` 置 1 并写好 `result.part`，`check_part` 直接 `return 0`，不再走垂直阈值。

方块判定用 `#minecraft:replaceable`。仓库里另有一份 `data/minecraft/tags/block/raycast.json`（空气、可替换方块、旗帜、按钮、营火、蜡烛、藤蔓、门、铁轨、告示牌、火把等），现在没接线，属于遗留配置。

**雷枪**（`lib_rocket_ltjd`）

- 主手/副手诡异菌钓竿右键触发，要求 `custom_data.tags` 含 `djzc.rocket.ltjd`
- `lib_rocket_fire` 执行 `raycast/rocket`，在落点召唤 `ltjd_boom` 标记，再由 `lib_rocket_detonate` 以发射者身份引爆
- `lib_rocket_boom` 按距离分 16 档，中心 `0.5` 格内 `70` 点，之后每 `0.5` 格递减，`7.5-8.0` 格 `2` 点，伤害类型 `minecraft:explosion`。只显式排除带 `djzc.rocket_caster` 标签的发射者，同队豁免交给 `/damage`
- 全图可用，不受 `boom_area` 限制
- 数量机制：物品为铜锭（`copper_ingot`），带 `max_stack_size=16` 限制每堆叠 16 个，每次发 16 个；带 `consumable` 组件，右键消耗一个由 `consume_item` 成就 `djzc444:tool/rocket_ltjd` 触发发射；已不使用耐久
- 爆炸特效 `minecraft:campfire_cosy_smoke`，和轨迹粒子同一款

**轰炸指示器**（`lib_boom_marker`）

- 物品由 `weapon/boom_marker` 发放：`carrot_on_a_stick` 带 `custom_data={tags:["djzc444.boom_marker"]}`，后续识别、扣耐久、没收都按这个标签走
- 主手/副手带该标签的轰炸指示器右键触发，计分板 `djzc.r_click5`；触发时与每 tick 处理后都 `reset` 该统计，普通胡萝卜钓竿、区域外点击和其他来源都不会残留计数
- 非 debug 模式只能在 `boom_area` 谓词圈的两个区域里召唤，debug 全图可用
- `lib_boom_single` 执行 `raycast/ground`，在落点召唤 `mark3`，应用 `djzc444:damage_half`（`set_damage` 常量 `-0.5`，`add: true`），带该标签且 `minecraft:damage~{damage:2}` 时没收指示器
- `mark3` 的 `djzc.time2` 由 `game/time_custom` 每 tick 减，归零后 `lib_boom_marker_damage` 引爆，中心 `144` 点，`14.5` 格处 `10` 点，伤害类型 `minecraft:explosion`
- 爆炸不分敌我，发射者也不会被自动排除，这点跟雷枪不一样
- `spawn_at_result` 给新标记加临时标签 `djzc444.mark3_new` 来设倒计时，设完就摘。之前用 `@e[tag=mark3,limit=1,sort=nearest]`，函数是从施法者位置执行的，场上已有旧标记时会挑错，新标记拿不到 `djzc.time2`，被 `time_custom` 减成 `-1` 后下一 tick 就自爆。`lib_boom_marker` 里还留了一行兜底，没拿到倒计时的 `mark3` 补 `200`

**烟雾弹**，穿透等级 `9` 的箭标成 `smoke`，落地后持续生成 `campfire_cosy_smoke`；箭自身 `life=600`（30 秒）到期消失。

**干扰弹**，`djzc.r_click2`（鸡蛋）触发 `lib_jam_egg`，在玩家周围生成带 `jam_decoy` / `AF` 或 `GF` 标签的鸡，5 秒后清掉。

**无人机**，`djzc.r_click3`（蓝色鸡蛋）触发 `lib_allay_drone`，生成带 `drone` / `AF` 标签的悦灵，侦察 32 格内敌人并让他们发光，200 tick 后自爆。

**新星 / 三连发 / 垂直机动**分别由 `lib_nova`、`lib_sanlian3`、`lib_fly` 处理，后两个依赖 `select_fly`、`jump_sneak` 谓词和对应物品标签。

**化学防护**（`lib_chemical_protection*`，由 `chemical_protection` 附魔的 tick 效果调用）

头部没这个附魔（包括头槽为空、被换成别的头盔）就走 `lib_chemical_protection_headless`：如果 `djzc.cbrn_model` 还记着 `1`/`2`，说明这一 tick 面具刚离开头槽，先调 `lib_chemical_protection_mask_items` 把玩家身上（头槽以外）的面具统一改回单独模型，再 `scoreboard players reset` 掉状态并 `return fail`。不清状态的话，摘掉面具后分数会卡在旧值，下次同步会误判“状态没变”而跳过重建。

面具先清四种，`nausea`、`blindness`、`darkness`、`mining_fatigue`，都是吸入或刺激类的。只戴面具就到这儿为止。

接着同步头盔模型。`djzc.cbrn_model` 记状态，`1` 是单独面具，`2` 是面具加头罩一体，只有状态变了才 `item replace` 重建一次。改 `item_model` 组件不刷新身上正在穿的渲染，必须换成新物品才会重新挂模型。`type/armor/armor_cbrn_helmet` 自己写入单独面具后也会把状态置 `1`，否则 `suit_ggne` 紧接着调 `_full` 时旧状态若仍是 `2` 就会跳过重建，整套穿齐却停在单独面具。

`lib_chemical_protection_mask_items` 自己遍历 `container.0..35`、主手、副手、光标、合成格，**跳过所有 armor 槽**，过滤 `paper[...chemical_protection...]`，用 `item_modifier/cbrn_mask_standalone` 把面具改回单独模型。触发有两处：面具刚离开头槽时在 `_headless` 里立刻跑一次，`second.mcfunction` 每秒再对 `@a` 兜底一次。掉在地上的 item 实体由 `tick.mcfunction` 每 tick 扫一次 `contents`，同样改成单独模型（每秒的 `kill @e[type=item]` 会清掉落物，不每 tick 扫就看不到）。规则就是“非头部 → 单独面具”：头槽之外一律单独面具，一体头罩只在穿戴且全套齐全时成立；头槽必须走 `item replace` 才能刷新穿戴渲染，背包物品和 item 实体走 `item modify` 就能刷新。

胸腿脚任意一件缺附魔，`execute unless items ... run return run function game/lib_chemical_protection_mask` 把头盔切回单独面具然后收工，后面十八种清除全部跳过。

三件都齐才继续，一口气清十八种 debuff。里面有 `unluck`、`bad_omen`、`weaving` 这些跟化学没关系的，算全身防护顺带的收益。`levitation` 和 `glowing` 没动，前者是垂直机动的依赖，后者是战术标记。

四件装备在 `type/armor/armor_cbrn_*`。头盔是 `paper` 加 `item_model="djzc444:fmj05_mask"`，再挂 `attribute_modifiers` 补两点护甲，因为纸自己没护甲值。胸腿脚还是 `iron_*`，防御不动，`equippable={slot:...,asset_id:"djzc444:ffy03"}` 把外观换成 FFY03 的 equipment asset。

模型和贴图来自 `FMJ05_FFY03_CBRN_MC1.21.11_RP-v3`，已并入赛扬资源包的 `assets/djzc444` 命名空间。v3 跟 v2 的区别是把一体头罩的包围盒往外扩了一圈，修 3D 皮肤层穿模，面数还是 153，拓扑没动。

头盔名称只能用一个语言键 `djzc.armor_cbrn_helmet`，单独面具和一体头罩共用。想让两种形态显示不同名字，得在 `mask` / `full` 里重建时各写一份 `custom_name`。

### 7.5 新手教程（`djzc777`）

- 主页 `djzc777:tutorial/root` 由 ESC 暂停菜单的 `pause_screen_actions`、EULA 同意（`option/do_eula`）、阵营选择页、百科、教程结束页的「重播」直接打开；主页「开始新手教程」按钮交 `trigger djzc.option set 106`，由 `option` 分发到 `tutorial/start`。旧 `djzc777:open` 函数已删除。
- `function djzc777:tutorial/start` 先清 `djzc.option`、把 `d_tip`（`djzc.time2`）归零，在 `game=1`（对局进行中）时 `return run function djzc777:tutorial/option/start_return`，由该函数清 trigger 并提示「对局进行中，暂时不能进入新手教程。」，避免刷屏。否则切地图到 `jc_basic`（`map djzc.map=101` → `map_swich`），把玩家加进 T 队，`djzc.tutorial=1`，清 `tutorial_a_seen` / `tutorial_b_seen` 两个 tag 允许重播，发 `type_fkb` 装备，然后 `game/start`，重生点和位置设 `(-434, 41, -709)`。它会切图、改阵营和装备，只开对话框的别调这个。
- `function djzc777:tutorial/end` 用 `as @s` 把执行玩家 `djzc.tutorial` 设 `-1`，把地图切回冬季战场（`map djzc.map=1`，防止在教程地图开局），拉起 `djzc444:team_selection` 让玩家重新选阵营，再发「点此准备开一局」的 tellraw（点击交 `djzc.prepare=1`）。阵营选择按钮 107/108 走 `option/join_ct`、`join_t`，转发 `djzc.option=9/10` 并设好配装处重生点。执行者必须是玩家。
- `djzc777:load` 创建 dummy 目标 `djzc.tutorial`。阶段值：`1`/`3`/`5`/`7`/`9` 是各触发前的等待态，弹窗后推进到偶数 `2`/`4`/`6`/`8`/`10`，按钮再 +1 进入下一等待态；`-1` 主动结束、`-2` 已看过出口结束页（防重复弹）。目标不是 `trigger`，别用 `/trigger` 交。
- 阶段推进链（由 `djzc888:jc_basic/unique.mcfunction` 事件触发 + `unique_tick.mcfunction` 区域触发）：A/B 两页顺序自由——阶段 `1..3`（连续区间）都能触发，用 `tutorial_a_seen` / `tutorial_b_seen` 两个 tag 记录已看过的页，先到先看、不重复弹。`show_a` / `show_b` 子函数一次完成弹窗、打 tag、阶段 +1（1→2 或 3→4），避免同 tick 内条件被前一条命令改掉；按钮 `advance` 统一 +1 并 `dialog clear`（2→3、4→5）。`start` 会清两个 tag 以便重播。之后是激活任意 C 启动器（5→6，`C1/C2/C3=1`）→ C123=3 全激活开放占领（7→8，`tutorial_c`）→ 占领 D 点 `D=2`（9→10，`tutorial_d`）。
- 按钮走 `djzc.option` 的 `100-108` 号段，由 tick 里的 `djzc777:tutorial/option` 分发到 `option/` 九个子函数（含 `106` 启动教程、`107`/`108` 阵营选择）：`100` 一键占领 A（`T_SA=0`）、`101` 一键占领 B（`T_SB=0`）、`102` 进攻 C（广播步话机 `tmsg=11`）、`103` 进攻 D（广播 `tmsg=12` + `T_SC=0` 一键占领 C）、`104` 进入配装教学（传送 `(-380,20,-748)` → `advance` → 拉起 `tutorial_gui1`）、`105` 无视风险结束教程（`function djzc777:tutorial/end`）。一键占领靠把倒计时分数归零，交给每 tick 的 `x_point` 走正常占领流程，不绕过 gameflow。
- 注意 `advance` 内含 `dialog clear`，需要在 `dialog show` **之前**调用；`gui1` 曾因顺序颠倒导致新开的页面被立刻关掉。
- 对话框 ID 全在 `tutorial/` 子目录下，路径带 `tutorial/` 前缀。主页 `tutorial/root`、实境提示 `tutorial_a`/`tutorial_b`/`tutorial_starter`/`tutorial_c`/`tutorial_d`、成员用书说明 `tutorial_gui1`/`gui2`/`gui3`、结束页 `tutorial_end`、进阶占位 `tutorial_advanced`。原 `tutorial_win`、`tutorial_choose` 已删除，分别由 `tutorial_d`、`tutorial_gui3` 的「兵种选择」按钮接替。
- 三个成员用书说明页是 `multi_action`：从 `djzc444:userbook` 按语义复制来的按钮（加入CT/T、兵种选择、步话机、重新部署、中止音乐、准备/取消准备），有 tooltip 的只有 join_ct/join_t/redeploy 三项，与 userbook 严格一致；gui1/gui2 翻页按钮在 `exit_action`，gui3 的兵种选择按钮放在 `exit_action`，`actions` 只留翻页。
- `tutorial_starter` 现有三段 body：`body1` 教激活（含 `%1$s` keybind）、`body2` 说可分几次转动展示框、`body3` 说找不到就看定位栏。教程页翻译键从 `djzc777.dialog.*` 改名并入 `djzc.dialog.*`，条目仍在 `assets/djzc777/lang/`；dialog fallback 与 zh_cn 值已逐键对齐（37 处一致）。
- 出口区域检测在 `unique_tick.mcfunction`：任意玩家进入 `x=-388..-386,y=19,z=-749..-751` 弹 `tutorial_end` 并把该玩家阶段置 `-2`，`unless matches -2` 挡住每 tick 重复弹；重播时 `start` 把阶段重置为 1，下次经过还能再触发。
- 占领 A/B 点前（教程阶段 `0..4`），`height_under40` 谓词命中的玩家会被 `tellraw` 提示后传回教程起点 `(-434, 41, -709, -505, 0)`，文案键 `djzc.msg.tutorial.area_locked`（放在 djzc444 语言体系，两侧四语言）。A/B 点在 y=41–42 不受影响，C/D 点在 y=18–19 会被挡住；阶段到 5 以后不再拦。
- 靶场另有独立限制：玩家在 `x=-394..-353,y=20..34,z=-777..-727` 且教程阶段 `0..10` 时，同样提示并传回 `(-403, 41, -735, -225, 42)`，防止教程途中直接跳进靶场出口逃课。阶段 11 起才放行进靶场。
- 等待占领 D 点时（`djzc.tutorial=9`、T 队、人在 `x=-424,y=18,z=-759,dx=6,dy=2,dz=-6`），`unique_tick` 每 tick 调 `tutorial/d_wait`，用 `djzc.time2` 的虚拟玩家 `d_tip` 每 100 刻（5 秒）换一条 actionbar 提示，10 条覆盖约 50 秒后循环。计时在 `unique_tick` 里全局走一次，不随在场人数累加；`start` 会归零。提示文案用 `djzc.dialog.tutorial_d.wait1`–`wait10`，四语言都在 `assets/djzc777/lang/`。
- 旧版 `djzc777:tutorial/ch01` 至 `ch08` 已删。`tutorial/start` 和 `tutorial/end` 仍用固定地图坐标，迁移地图前核传送点、阵营和兵种效果。进阶页目前只是占位。

### 7.6 统计与其他系统

- `option/scoreboard_*` 把对应统计目标显示到侧边栏，顺手清 `djzc.option`。`1` 总击杀数（`djzc.stat_kill`）、`2` 总阵亡数（`djzc.stat_death`）、`3` CT 击杀数（`djzc.CT`）、`4` T 击杀数（`djzc.T`）、`5` 战斗场次（`djzc.fight`）、`6` 胜利场次（`djzc.fight_win`）、`7` 失败场次（`djzc.fight_lost`）、`21` 本局得分（`option/scoreboard_score`，侧边栏显示 `djzc.score`）。
- `game/death_scoreboard` 处理无归属死亡，T 玩家不是被 CT 击杀就把最近 CT 的 `djzc.CT` 和 `djzc.count_kill` 加 `1`，CT 玩家反过来同理。处理完清 `djzc.count_die1`、`djzc.T_D_by_CT`、`djzc.CT_D_by_T`。
- `game/music_stop` 停所有玩家声音，`end_custom` 结束后 10 秒调度一次。`game/music_af` 停所有声音并播 `music.dragon`（空战曲）。
- `tag_clear` 清当前玩家的 `GF`、`AF` 和八个兵种标签，兵种函数发装备前调。
- `support/mechanic_wolf`、`support/allay_drone`、`support/swarm_drones`、`support/smoke` 是独立的手动支援工具函数，目前主要给开发测试或手动发放用，没接进主 tick 流程。
- `djzc444:game/lib_anti_gf_wander` 是陆军界外惩罚：对不在本图地面战区内的玩家弹 `djzc.msg.tutorial.area_locked` 并 `damage @s 20`。由各地图的 `unique_second` 按需调用，当前 `djzc888:dz_djzc/unique_second` 用 `x=-486,y=-63,z=-936,dx=320,dy=400,dz=319` 且带 `GF` 标签判定界内。
- `djzc444:second` 每秒在 `game=1` 且 `map djzc.map` 不在教程号段（`unless score map djzc.map matches 101..200`）时对当前生效阶段点位（A=0、B=0、C=1、D=1）调 `djzc444:score/occupy`（圈内攻防双方每秒得分），并调 `djzc888:second`，后者同样按不在教程号段转调 `dz_djzc/unique_second`。新增地图要接每秒检测就在这个链上补分支。
- `game/lib_armor_sync` 是全场扫描，用 `@e[type=#djzc444:can_sync_armor]` 统一选中全部玩家与全部 `mannequin`（含测试假人），看队伍和 `djzc444.armor_team`，不一致才调 `game/lib_armor_sync/ct` 或 `/t`。新发的白板 `quartz` 也会触发一次，装备四个槽对所有可同步实体检查，背包 `container.*` 仅对玩家检查。两个函数用 `item_modifier` 把身上所有带 `trim` 的装备材料改成 `lapis`（CT）或 `redstone`（T）。`all_of` 的参数是物品谓词 `filter` 和目标 `modifier`：装备槽（护甲四格、主手、副手）对玩家和假人都扫，`@s[type=player]` 才继续遍历背包、光标和合成格，盔甲和盾牌共用这一套。发放统一在 `type/armor`，发石英白板；`type/suit` 只负责按兵种挑部位，不再分 CT/T 两套。
- 为免等满一秒，状态刚变的当刻会主动请求一次 `game/lib_armor_sync`：换队走 `option/do_join_ct`、`option/do_join_t`，发装备走八个 `type/type_*`（都放在加完兵种 tag 之后，否则盾牌会按错兵种换），切和谐模式走 `option/do_harmony`、`option/no_harmony`。请求的是同一个全场函数，不是单人版，一次会把在场所有人刷一遍。`second` 里那次保留作兜底，防漏调和手动给的白板。

- `weapon/shield` 统一发 tv 盾作为白板，`game/lib_armor_sync` 按和谐模式、队伍和 `scj` tag 换盾，盾牌也走 `all_of`，`filter` 是 `minecraft:shield`。和谐模式全员 tv，非和谐 CT 非 scj 换北极星、CT scj 保持 tv、T 换普通。`suit_jzb` 和 `suit_scj` 都只调 `weapon/shield`。

### 7.7 分数制（`djzc.score`）

模块在 `data/djzc444/function/score/`，计分板目标名统一用点分前缀 `djzc.score`。只统计 `game djzc.gameflow=1` 且 `map djzc.map` 在常规号段 `1..100` 的冬季战场对局，准备阶段与教程地图 `jc_basic` 不计分、不解锁。

**计分板与常量**
- `djzc.score`：玩家本局分数，`game/start` 时全体清零，死亡不清；`score/tick` 每 tick 对 `@a` 补 0 确保有分数。对局中玩家列表（list）显示它，统计菜单（`djzc.option=8`）的「本局得分」按钮（`djzc.option=21`）可切到侧边栏。
- `djzc.score_total`：累计经验，仅展示，结算时累加，不提供数值加成。
- 得分表与窗口常量存在 `djzc.option` 虚拟玩家上（`score/load` 仅在缺省时写入，可用 `/scoreboard players set <假名> djzc.option <值>` 持久调整）：`#kill`=100、`#kill_ht`=300、`#occupy`=10、`#starter`=150、`#spot`=10、`#cover`=5、`#respond`=10、`#order`=15、`#point`=10、`#c_cut1`/`#c_cut2`=7/79（0721得分法分界，`score/load` 每次强制写回：1..7→+0占7%、8..79→+7占72%、80..100→+21占21%）、`#c_low`/`#c_mid`/`#c_high`=0/7/21、`#c_hidden`=13、`#c_hidden_rate`=13、`#win_respond`=100、`#win_order`=600、`#win_ciallo`=200（tick）；同目标里还有 `ciallo_reply`（0=参数化0721得分法，1=100%+21）。`score/load` 同时为 `航空兵 djzc.type` 补缺省值 `500`。
- `djzc.score_state`：全局状态。`#clock` 每 tick +1（`score/tick` 开头），`#msg_id` 消息编号，`#uid` 玩家编号分配器，`#msg_chan`（1=CT 频道、2=T 频道，由消息函数在调用 `score/msg_enemy`/`msg_cover`/`msg_order`/`msg_sos` 前写入）、`#msg_type`（指令类型）、`#ciallo_time`/`#ciallo_team` 最近一次 Ciallo 的时间/阵营（1=CT，2=T），`CT.type`/`CT.time`/`CT.id`/`CT.uid` 与 `T.*` 是两队频道最近一条指令记录（按广播频道写入和读取，不看发送者队伍），以及 `#n`、`#roll`、`#roll2`、`#roll3`、`#diff`、`#reply`、`#ciallo_hidden`、`#sum`、`#gain`、`#before` 等临时值。
- 每玩家状态：`djzc.score_uid`（首次见到分配的唯一编号，不随开局重置）、`djzc.score_resp`（最近响应过的指令消息编号）、`djzc.score_ord`（待结算指令类型：`3` 冲锋、`4` 撤退、`9-12` 进攻 A-D、`13-16` 防守 A-D）、`djzc.score_ord_time`（到期 `#clock`）。`score/tick` 每 tick 读取上一 tick 的 `djzc.count_die1` 增量，本队有人阵亡时直接重置本队待结算的 3/4 指令的 `score_ord` 与 `score_ord_time`；到期仍存在的 3/4 指令即视为窗口内无阵亡。
- `storage djzc:score` 宏参数（`score/load` 缺省写入）：`r_spot`=15（发现敌人半径）、`r_cover`=5（我来助你半径）、`r_boom`=15（轰炸标记高威胁半径）、`glow_sec`=3（发光秒数）；`team.ct`=`{team:"CT"}`、`team.t`=`{team:"T"}` 供频道记录/响应宏替换 `$(team)`；`ab.kill`、`ab.kill_ht`、`ab.command` 是动作栏提示的翻译键后缀/兜底文案/颜色参数；`ab.occupy_t.<a-d>`、`ab.occupy_ct.<a-d>` 按点位与阵营细分占点提示，`ab.starter.<c1-d3>` 为激活启动器提示（`score/load` 用 `data merge` 补键兼容旧存档）；`order.hold`=`{gain:"#order"}`、`order.point`=`{gain:"#point"}` 供指令结算宏替换 `$(gain)`；`point` 是 `order_point_tick` 合并点位坐标与指令类型的临时槽。`storage djzc:score_settle xp` 只在结算发经验时临时写入。

**基础得分事件**
- 击杀敌方玩家：隐藏进度 `djzc444:score/kill_normal`、`djzc444:score/kill_high_threat` 用 `minecraft:player_killed_entity` 监听，条件看被害者身上的隐藏标记进度 `djzc444:score/high_threat`；奖励函数 `score/kill_normal`（`+#kill`）或 `score/kill_high_threat`（总计 `+#kill_ht`，不叠加普通击杀），先 `advancement revoke @s only` 再校验 `game/map/阵营` 后计分。
- 高威胁标记 `djzc444:score/high_threat` 由 `score/tick` 每 tick 重算（先 `revoke @a` 再授予）：主/副手拿带 `custom_data` 标签 `djzc444.boom_marker` 的轰炸指示器（谓词 `djzc444:select_boom_marker`）；`r_boom` 格内有 `mark3` 轰炸标记（函数内宏行读 `storage djzc:score`）；兵种标签 `ltjd` 或 `bzb`（可在此增删精英兵种标签）；T 方玩家处于当前生效战区圈内（A/B 为 `gameflow=0`，C/D 为 `gameflow=1`，`score/high_threat_point` 宏读 `storage djzc:map` 各点位坐标）。一次击杀只结算一次。
- 击杀测试假人：`option/test_tool/dummy/killed_credit` 末尾调 `score/kill_normal`，仅对局中且击杀者在 CT/T 时得普通击杀分，不做高威胁判定。
- 占点：`second` 在 `game=1` 且 `map djzc.map` 不在教程号段（`unless score map djzc.map matches 101..200`）时对当前生效阶段点位（A=0、B=0、C=1、D=1）调 `score/occupy` 宏，圈内非旁观 CT 与 T 玩家每秒 +10（`#occupy`）；60 秒=600 分，无衰减、无扣分。提示按阵营细分：T 为「进攻X点+%1$s」（`djzc.msg.score.actionbar.occupy_t_<a-d>`），CT 为「防守X点+%1$s」（`djzc.msg.score.actionbar.occupy_ct_<a-d>`），均 aqua；由 `$(name)` 拼 `storage djzc:score ab.occupy_t` / `ab.occupy_ct` 路径取参数。
- 激活启动器：`game/game_starter_x` 检出展示框 `ItemRotation=7` 后调 `points/starter_x`，由展示框坐标 `@p[distance=..3,gamemode=!spectator]` 取最近玩家，`+#starter` = +150 并提示「激活启动器[X]+%1$s」（`djzc.msg.score.actionbar.starter_<c1-d3>`，aqua）。不区分阵营（沿袭 `starter_x` 开头的有意声明），旁观者不计。
- 禁止负分，任何事件都不减少 `djzc.score`。
- 得分反馈：每次得分后给得分者发动作栏提示，`score/actionbar` 按 `storage djzc:score` 的 `ab.kill`（绿色，`djzc.msg.score.actionbar.kill`，`消灭敌人+%1$s`）、`ab.kill_ht`（金色，`djzc.msg.score.actionbar.kill_ht`，`消灭高威胁目标+%1$s`）、`ab.command`（aqua，`djzc.msg.score.actionbar.command`，`合理指挥+%1$s`，步话机计分与指令结算共用）、`ab.occupy_t.$(name)` / `ab.occupy_ct.$(name)`（aqua，占点得分按阵营与点位细分）、`ab.starter.$(name)`（aqua，激活启动器按编号细分）选择文案，数值取 `#gain`（`djzc.score_state`）；得分为 0 的事件（空扫描、空助战、Ciallo 落 +0 且无隐藏/回复等）不发提示。

**步话机得分**（`game/ctmsg/*`、`game/tmsg/*` 在广播后调用 `score/msg_*`；只做地图/阶段/发送者在 CT 或 T 的卫语句，不校验频道，黑客跨频道发言同样计分、同样拿「信息战」进度）
- 发现敌人（5）：`score/msg_enemy`（宏，`with storage djzc:score`），`r_spot` 格内敌方玩家（非旁观）获得 `glowing` `glow_sec` 秒，每名 +10（`#spot × n`）；同时记录为频道最近指令。
- 我来助你（7）：`score/msg_cover`（宏，`with storage djzc:score`），`r_cover` 格内其他队友（`distance=0.01..r_cover`，不含自己，非旁观）每名 +5（`#cover × n`）；同时记录为频道最近指令。
- 赞成/反对（1/2）：`score/msg_respond`（宏，`with storage djzc:score team.ct` 或 `team.t`，由所在消息函数传入），读取对应频道最近一条指令（仅记录类型 `3-7`、`9-16`，不记录 `1/2/8`）：需在 5 秒（100 tick）内、响应者不是原发送者（比对 `djzc.score_uid`）、同一响应者对同一消息只计一次（`djzc.score_resp` 记 `CT.id`/`T.id`），响应者 +10，不限制响应者队伍。
- 请求支援（6）：`score/msg_sos`，不计分，只清旧指令并记录为频道最近指令。
- 和我一起冲上去/撤退（3/4）：`score/msg_order`，记录指令类型与 30 秒（600 tick）到期时间；窗口内本队任意玩家阵亡时由 `score/tick` 立即重置本队所有待结算的 3/4 指令（不发分）；到期仍存在的指令由 `score/tick` 调 `order_award` 给发令者 +15（`#order`）并清除状态。
- 进攻/防守 X 点（9-16）：`score/msg_order` 记录指令类型与 30 秒到期时间；`score/tick` 每 tick 在有待结算点位指令时调 `order_point_tick`，把 `storage djzc:map` 各点位坐标与对应指令类型（A 点 9/13、B 点 10/14、C 点 11/15、D 点 12/16）合并进 `storage djzc:score point` 后调 `order_point` 宏，窗口内该点位圈内出现任意己方玩家（含发令者，非旁观）时由 `order_award` 给发令者 +10（`#point`）并清除状态；到期由 `score/tick` 清除指令且不发分。发出任意新步话机消息都会先清掉自己旧的待结算指令（`score/msg_begin`）。
- Ciallo（8）：`score/msg_ciallo`，公共频道。基础概率按 0721得分法 `random 1..100`：`1..7`（7%）→+0、`8..79`（72%）→+7、`80..100`（21%）→+21（分界取 `#c_cut1`/`#c_cut2`，得分取 `#c_low`/`#c_mid`/`#c_high`）；若落在 +0 分支，再掷一次 1..100，≤13（`#c_hidden_rate`，约13%）触发隐藏 0d00：+13（`#c_hidden`）且播报文本颜色改为 `#0d0721` 深紫。记录最近 Ciallo 的阵营与 `#clock` 时间：敌方在 10 秒（200 tick）内发 Ciallo 视为回复，默认参数化模式（`ciallo_reply djzc.option=0`）同样按 0721得分法再掷 1..100：7%→+0、72%→+7、21%→+21；备用模式（`ciallo_reply=1`）固定 +21（`#c_high`）。本次 Ciallo 总得分（基础+隐藏+回复）大于 0 时用 `actionbar` 提示。反作弊只看频道/时间/地图，不限制玩家互刷。

**解锁与结算**
- 解锁：`advancement/detection` 以 `djzc.score >= 航空兵 djzc.type` 发放航空兵解锁进度；阈值缺省 `500`、预设3（鹰击长空）=0、其余预设 500、兵种管理滑块 0..2000 步长 50。`choose_ltjd` 未解锁提示为「分数不足%1$s，无法购买」，`%1$s` 取 `航空兵 djzc.type`（金色下划线）。
- 结算：`end_ct`/`end_t` 在正常结束路径调 `score/settle`（仅 `game=1` 且 `map=1`）；对每位 CT/T 在线玩家：`djzc.score_total += djzc.score` 先记累计经验，`tellraw` 提示本局得分与累计经验，再由 `settle_one` 写入 `storage djzc:score_settle xp` 并调宏 `score/settle_xp` 执行 `experience add @s <分数> points`（1 分=1 经验点）。管理用书直接调 `game/end_custom` 中止不结算；`end_t` 和 `score/settle` 都有 `game=1` 卫语句防止同 tick 重复结算。
- 唯有和平无价：`end_ct` 开头调 `score/peace_win`（仅 `map=1`），汇总 CT+T 的 `djzc.score`，总和为 0 时继续执行：全体 CT/T `djzc.fight_win +1`、`advancement revoke @a only djzc444:fight/peace` 后再 `grant @a only`（挑战框体+原版播报），显示金色标题与绿色提示，调 `score/settle` 后 `game/end_custom`；回到 `end_ct` 时因 `game=0` 直接 `return fail`，跳过常规胜负与 `fight_lost`。总和不等于 0 时直接 `return fail`。
- 高威胁标记与击杀进度都挂在 `djzc444:score/root` 下（隐藏进度无展示），与 `tool/root` 无关；`end_custom` 清待结算指令并撤销高威胁标记。

## 8. 状态与数据约定

### 8.1 主要计分板分组

| 目标/目标前缀 | 用途概览 | 接口级别 |
| --- | --- | --- |
| `djzc.gameflow` | 对局流程、战区和启动器状态 | 内部状态 |
| `djzc.time` | 唯一对局时钟：`分`/`秒`/`刻` 驱动超时判定与剩余时间显示；同目标存 `#0`/`#15`/`#60`/`#1000`/`#1040` 常量池（`#` 前缀避免与真实玩家名冲突）；`#disp_total`/`#disp_min`/`#disp_sec` 为 `time_display` 的临时换算值 | 内部状态 |
| `djzc.time2` | 常驻秒级时钟：每 20 tick 驱动 `second`，不随对局起止；`d_tip` 用于教程占 D 点滚动提示计时，`mark2`/`mark3` 借用其计倒计时 | 内部状态 |
| `djzc.point` | 占点进度：`T_A`…`T_D`（内部累计，初始 `1040`）与 `T_SA`…`T_SD`（对外进度，初始 `60`） | 内部状态 |
| `djzc.option` | 菜单请求，也存 boost/debug/harmony/missile_mode/track_type/api/addon_init 等配置 | 玩家通过 trigger 交请求，配置分值属于内部状态 |
| `djzc.type` | 兵种选择、启用状态、预设、人手一把191开关及相关常量（假玩家 `jzb`…`bzb`、`板载兵`、`航空兵`、`preset`、`人手一把191`） | 内部状态 |
| `djzc.r_click2`、`djzc.r_click3`、`djzc.r_click4`、`djzc.r_click5`、`djzc.r_click6`、`djzc.r_click7` | 物品使用行为检测 | 内部状态，由 `minecraft.used:*` 准则驱动。`r_click5` 轰炸指示器，`r_click6`（诡异菌钓竿）假人召唤器右键，`r_click4`（棕色鸡蛋）当前无读写方。雷枪已改为 `consume_item` 成就触发，不使用 `r_click6` |
| `djzc.prepare`、`djzc.tp`、`djzc.type_choose`、`djzc.ctmsg`、`djzc.tmsg`、`djzc.eula`、`djzc.map`、`djzc.test_dummy` | 玩家输入 trigger | 交互入口，值域见[第 5 节](#5-玩家输入接口trigger) |
| `djzc.tutorial` | 新手教程阶段 | 普通 dummy。等待态 `1`/`3`/`5`/`7`/`9`，弹窗后偶数 `2`/`4`/`6`/`8`/`10`，按钮 +1 推进；`-1` 主动结束、`-2` 已看过出口结束页。不是玩家 trigger |
| `djzc.stat_*`、`djzc.count_*`、`djzc.fight*`、`djzc.CT`、`djzc.T`、`djzc.occupy` | 统计数据和对局记录 | 用于统计或展示，写入规则见[7.6](#76-统计与其他系统) |
| `djzc.score`、`djzc.score_total` | 本局分数（每玩家，开局清零、跨死亡保留）与累计经验（仅展示） | 核心评价与航空兵解锁看 `djzc.score`；对局中 list 显示本局得分，规则见[7.7](#77-分数制djzcscore) |
| `djzc.option`（分数制常量） | 得分表与窗口常量存在 `djzc.option` 虚拟玩家上：`#kill`、`#kill_ht`、`#occupy`、`#spot`、`#cover`、`#respond`、`#order`、`#point`、`#c_cut1`/`#c_cut2`、`#c_low`/`#c_mid`/`#c_high`、`#c_hidden`、`#c_hidden_rate`、`#win_respond`、`#win_order`、`#win_ciallo`，另有 `ciallo_reply` | 内部配置，缺省值由 `score/load` 写入，可用 `/scoreboard players set <假名> djzc.option <值>` 调整 |
| `djzc.score_state` | 分数制全局状态：`#clock`、`#msg_id`、`#uid`、`#msg_chan`、`#msg_type`、`#ciallo_time`、`#ciallo_team`、`CT.type`/`CT.time`/`CT.id`/`CT.uid`、`T.type`/`T.time`/`T.id`/`T.uid` 及 `#n`、`#roll`、`#roll2`、`#roll3`、`#diff`、`#reply`、`#ciallo_hidden`、`#sum`、`#gain`、`#before` 等临时值 | 内部状态 |
| `djzc.score_uid`、`djzc.score_resp`、`djzc.score_ord`、`djzc.score_ord_time` | 每玩家：唯一编号、最近响应消息编号、待结算指令类型/到期时钟 | 内部状态 |
| `djzc.airport_ct`、`djzc.airport_t` | 机场补给倒计时 | 内部状态，由 `airport_x` 改 |
| `djzc555.ray_*` | 射线检测参数与运行状态 | 内部状态。含 `ray_dist`、`ray_max`、`ray_type`（0方块/1实体/2方块+实体/3枪械子弹/4枪械分段）、`ray_step`、`ray_particle`、`ray_sleep`（每步间隔 tick）、`ray_timer`（运行态倒计时）、`ray_uid`（关联施法者与 marker，另有`#cur_uid`、`#djzc555_pass`、`#djzc555_y10`、`#pen_has_last`、`#djzc555_pen_count`、`#djzc555_pen_ice`（本次分段射线贯穿过冰块）、`#pen_lx/ly/lz`等临时假名） |
| `djzc191.*`、`djzc191_*` | 191模拟器模块状态与玩家触发器 | 内部状态与交互入口。计分板全部由`djzc191:load`创建：玩家状态与武器运行态用`djzc191.*`（如`init`、`state`、`frame`、`ammo`、`firemode`、`rpm_cd`、`zero`、`p_zero`等，另有上膛状态的`ammo_disp`/`q201_ammo_disp`显示值与`ch_auto`/`ch_act`动作标记、`ch_ui`201枪匠台上膛点击即生效标记、`ch_mag`退膛已卸弹匣待插回标记），常量池`djzc191.const`，临时计算`djzc191.tmp`（假名与`@s`玩家分数槽共用，`@s djzc191.tmp`兼作`lib_trigger_attachment`的触发器快照槽与`lib_combat_bp_slot`等槽位宏的临时值），弹头字段`djzc191.b_*`（`b_vx/vy/vz`、`b_owner`、`b_age`、`b_dist`、`b_water`、`b_cal`、`b_drag_k`、`b_ref_v2`、`b_dmg0`、`b_ap_div`、`b_ap_cap`），`djzc191.target_t`标靶激活倒计时，`djzc191.p_uid`每玩家唯一编号，`djzc191.telemetry`遥测开关，`djzc191.tmp`另有每tick更新的对局中标记`#djzc_in_game`（`1`=冬战`gameflow=1`，单行版恒为`0`）；玩家trigger目标为`djzc191_apply`、`djzc191_gas`、`djzc191_firemode`、`djzc191_inspect`、`djzc191_zero`、`djzc191_bayo`、`djzc191_supp`、`djzc191_grip`、`djzc191_scope`、`djzc191_telemetry`、`djzc191_util`、`djzc191_manual`、`djzc191_kb`、`djzc191_q201_ui`、`djzc191_q201_zm`、`djzc191_asm`、`djzc191_chamber`（1=切换膛内上膛/退膛，QBZ-191枪匠台状态行布尔开关触发），以及`minecraft.custom:minecraft.interact_with_smithing_table`准则的`djzc191.use_smith`；详见[第15节](#15-191模拟器模块djzc191--djzc555) |
| `djzc444.armor_team`、`djzc444.armor_slot` | 护甲纹饰同步状态、遍历槽位的临时计数 | 内部状态。`armor_team` 为 `1` 表示 CT、`2` 表示 T，没分数时下一次同步会扫一次 |
| `djzc444.cbrn_slot` | 化学防护面具遍历槽位的临时计数 | 内部状态，由 `lib_chemical_protection_mask_items` 每秒扫描时使用 |
| `djzc666.track` | 导弹向量制导计算 | 内部状态 |
| `djzc666.flame_calc`、`djzc666.flame_uid` | 喷火器：`flame_calc` 装段指针与常量（`#seg`/`#d`/`#go`/`#forty`），`flame_uid` 分发施法者唯一 uid（`#uid` 递增） | 内部状态 |
| `djzc.cbrn_model` | 化学防护头盔模型状态：`0` 未处理、`1` 单独面具、`2` 面具+头罩一体。只在状态变化时重建头盔；头部失去化学保护附魔（含头槽为空）时清零，避免缓存骗过同步 | 内部状态 |
| `djzc.hp` | 玩家血量显示（`health` 准则） | 显示接口 |
| `djzc.test_dummy`、`djzc.test_dummy_hp`、`djzc.test_dummy_def_hp`、`djzc.test_dummy_def_type`、`djzc.test_dummy_prev`、`djzc.test_dummy_last`、`djzc.test_dummy_max`、`djzc.test_dummy_uid`、`djzc.test_dummy_calc`、`djzc.test_dummy_type`、`djzc.test_dummy_mode` | 测试假人：`test_dummy` 是对话框按钮 trigger；`test_dummy_hp` 存假人生命上限（整数），`test_dummy_def_hp` 存玩家默认假人生命上限（整数，10..200，未设置时按20），`test_dummy_def_type` 存玩家默认假人兵种（0无兵种、1-8对应八个兵种，未设置时按0），`test_dummy_prev` 存上次生命×10（交互实体上借用该目标存 `1`/`0` 表示交互框开合），`test_dummy_last`/`test_dummy_max` 只存在配对交互实体上，分别镜像假人的上次生命×10与生命上限供阵亡播报使用，`test_dummy_uid` 存配对编号，`test_dummy_calc` 存 `#ten`、`#forty`、`#prev` 等临时计算值，`test_dummy_type` 存假人兵种（0无兵种、1-8对应八个兵种），`test_dummy_mode` 存玩家手中的假人召唤器模式（1/2/3，默认1） | 内部状态，由 `option/test_tool/dummy/*` 读写 |
| `djzc.crawling` | 玩家爬行检测：每 tick 由 `tick` 更新，`1` 表示眼高≤0.6的趴下姿态（含爬行和水中游泳，已排除鞘翅滑翔和睡觉），否则 `0`；供 `spawner_mode1` 映射为 `fall_flying` | 内部状态，由 `option/test_tool/dummy/tick` 写、`option/test_tool/dummy/spawner_mode1` 读 |

### 8.2 游戏流程状态

`djzc.gameflow` 的虚拟玩家含义。

| 虚拟玩家 | 值 | 含义 |
| --- | --- | --- |
| `game` | `0` / `1` | 未开局 / 对局进行中 |
| `A`、`B` | `0` / `1` / `-1` | CT 控制 / T 已占领 / 本轮已结算并进入下一阶段。A、B 都变 `1` 时进 C 点启动器阶段 |
| `C`、`D` | `0` / `1` / `2` / `-1` | CT 控制 / 开放占领 / T 已占领（瞬时）/ 已激活并进入下一阶段 |
| `A+B` | `0` / `2` | A、B 占领数之和，到 `2` 触发 `flow_a_b` |
| `B+`、`C+` | `0` / `1` / `2` | 启动器阶段标记，`1` 高亮可激活，`2` 全部激活等推进 |
| `C1`…`C3`、`D1`…`D3` | `0` / `1` / `-1` | 未激活 / 已激活 / 本轮已结算 |
| `C123`、`D123` | `0..3` | 三个启动器的激活数之和，到 `3` 触发对应结算 |

流程这么走。

1. A、B 都被 T 占领（`A+B=2`）→ `flow_a_b`，A/B 置 `-1`，`B+=1`，高亮 C1-C3
2. C1-C3 全激活（`C123=3`）→ `c_starter`，`B+=2`，C1-C3 置 `-1`；`game_flow` 把 `C=1`、`B+=0`，C 点开放占领
3. C 被 T 占领（`C=2`）→ `flow_c_d`，`C+ =1`，`C=-1`，高亮 D1-D3
4. D1-D3 全激活（`D123=3`）→ `d_starter`，`C+=2`，D1-D3 置 `-1`；`game_flow` 把 `D=1`、`C+=0`，D 点开放占领
5. D 被 T 占领（`D=2`）→ `flow_end`，T 胜利（`end_t`）；15 分钟耗尽则 CT 胜利（`end_ct`）

时间与剩余时间显示（`djzc.time` / `djzc.time2` / `djzc.point`）：

- `djzc.time` 是唯一对局时钟，初始 `分=15`、`秒=0`、`刻=0`。`time_game` 只在 `game=1` 时跑：每 tick `刻-1`，`刻<=#0` 时 `秒-1` 并 `刻=20`，`秒<=#0` 时 `分-1` 并 `秒=60`，`分<#0` 时调 `end_ct`（约 15 分钟）。同一目标存放 `#0/#15/#60/#1000/#1040` 常量池，所有比较基准一律用 `#数字` 假名，禁止再出现纯数字假名。
- 剩余时间由 `game/time_display` 从 `djzc.time` 统一换算：`#disp_total = 分×60+秒-1`（`分<0` 时取 0），写入 `djzc_game:time` 的 `value`（max 900）；`#disp_min = #disp_total / #60`、`#disp_sec = #disp_total % #60`，结果写入 `storage djzc:game` 与 `storage djzc:type_manage` 的 `minute`/`second` 供对话框显示；最后由宏 `game/time_bossbar_name`（`with storage djzc:game`）把 BossBar 标题刷新为「剩余时间 X分X秒」（`djzc.bossbar.time.dynamic`）。`#disp_total=0` 且 `game=1` 时置 `visible false`，`second` 中 `game=1` 时每秒把 `visible` 设回 `true`（防玩家关闭；归零后每秒会先隐藏再被设回空条，直到对局结束）。`game/start` 在 `value 900` 后调一次 `time_display`，开局立即显示「15分0秒」。
- `djzc.time2` 是常驻秒级时钟，与对局无关：`time_custom` 每 tick 减 `刻`，`刻>#0` 时提前返回；归零时 `刻=20`、`秒-1`，`秒<#0` 时复位为 `1`，并调 `second`。`second` 负责掉落物清理、`time_display`、机场补给、护甲与化学防护兜底、分数制占点得分等每秒任务。
- `djzc.point` 存占点状态（`T_A`…`T_D`、`T_SA`…`T_SD`，规则见 §7.2），与时钟、常量池分目标存放。
- 旧目标 `djzc.time3` 已移除；老存档重载后如有残留，执行 `/scoreboard objectives remove djzc.time3` 即可，无数据需要迁移。

### 8.3 Storage

| Storage | 主要键 | 用途 |
| --- | --- | --- |
| `djzc:game` | `minute`、`second`、`map_name`、`userbook_body_api`、`userbook_label_api`、`tp_system_body_api`、`tp_system_label_api`、`map_selection_body_api`、`map_selection_label_api` | 动态对话框的时间与当前地图代码；打开对应对话框时还会写入注入片段。`second.mcfunction` 每秒写时间，地图配置写 `map_name` |
| `djzc:map` | `map_data`、`a_point`…`d_point`、`airport_ct`、`airport_t`、`c1`…`c3`、`d1`…`d3`、`tp_*` | 地图元数据，见[7.1](#71-地图元数据接口djzc888) |
| `djzc:type_manage` | `jzb`…`bzb`、`*_color`、`*_ini`、`always_191`、`always_191_color`、`always_191_ini`、`preset1`…`preset8`、`template_preset`、`template_confirm`、`minute`、`second`、`type_choose_body_api`、`type_choose_label_api`、`type_choose_status_bar_api`、`type_manage_body_api`、`type_manage_label_api` | 兵种选择和兵种管理对话框参数与注入片段 |
| `djzc:api` | `type_choose_api`、`type_manage_api`、`op_api`、`userbook_api`、`tp_system_api`、`map_selection_api`、`test_dummy_api`、`addons`、`addon_slots`、`addon_registered`、`op_body_api`、`op_label_api`、`userbook_body_api`、`userbook_label_api`、`tp_system_body_api`、`tp_system_label_api`、`map_selection_body_api`、`map_selection_label_api`、`type_choose_body_api`、`type_choose_label_api`、`type_choose_status_bar_api`、`type_manage_body_api`、`type_manage_label_api`、`test_dummy_body_api`、`test_dummy_label_api`、`djzc191_body_api`、`djzc191_label_api`、`addon_slots.djzc191.test_dummy_label_api` | 扩展接口与多Addon注入存储。前七项存函数 ID，首次初始化默认 `djzc999:api/noop`，`djzc444:load` 随后由 `djzc191:game/lib_api_register` 在槽位缺键、空串或为默认占位时填入191透传处理器 `djzc191:game/lib_api_route_*`，第三方Addon写入自己的函数ID后保留不覆盖；`addons` 存已注册的 Addon 名字列表，`addon_slots.<name>.<槽位>` 存各 Addon 的原始片段（`addon_slots.djzc191.test_dummy_label_api` 是测试假人控制台的191按钮组片段），`addon_registered.<name>` 防重复注册；根级 `<槽位>` 是 `djzc999:api/build` 递归聚合出的最终片段，供对话框入口复制，默认空串。片段以逗号开头，`type_choose_status_bar_api` 追加到状态栏，其余追加到对应 `body`/`actions` 尾部（`djzc191_body_api`/`djzc191_label_api` 供191全部对话框使用）。缺键、空串、`djzc999:api/noop` 都回退核心，仅 `api=1` 生效；`build` 临时键有 `_queue`、`name`、`frag_*` |
| `djzc:score` | `r_spot`、`r_cover`、`r_boom`、`glow_sec`、`team`、`ab`、`order`、`point` | 分数制宏参数：发现敌人半径（15）、我来助你半径（5）、轰炸标记高威胁半径（15）、发光秒数（3）；`team.ct`/`team.t` 为频道记录/响应宏的 `$(team)` 参数，`ab.kill`/`ab.kill_ht`/`ab.command` 为动作栏提示的 `$(key)`/`$(fallback)`/`$(color)` 参数，`order.hold`/`order.point` 为指令结算宏的 `$(gain)` 参数，`point` 为点位指令检测的临时合并槽。由 `score/load` 缺省写入，供 `score/tick`、`score/occupy`、`score/msg_enemy`、`score/msg_cover`、`score/msg_order`、`score/msg_respond`、`score/order_award`、`score/order_point`、`score/actionbar` 的 `with storage` 调用读取 |
| `djzc:score_settle` | `xp` | 结算发经验时临时写入的本局分数，供 `score/settle_xp` 宏替换 `experience add @s $(xp) points` |
| `djzc444:op` | `boost`、`debug`、`gameflow`、`harmony`、`missile_mode`、`track_type`、`api`、`ciallo_reply`、`*_color`、`op_body_api`、`op_label_api` | 管理用书状态栏参数与注入片段。`api` 为 `0` 兼容模式、`1` 扩展模式，`api_color` 对应绿色/黄色；`ciallo_reply` 为 `0` 参数化(0721得分法)、`1` 100%+21，`ciallo_reply_color` 对应绿色/黄色 |
| `djzc444:rocket` | `x`、`y`、`z`、`caster` | 雷枪爆心坐标的宏来源。`caster` 在 `spawn_mark` 里读，但当前发射链没写，爆炸归属实际由执行上下文承担；每次发射后清理 |
| `djzc555:raycast` | `result`、`particle`、`seg`、`tmp`、`results` | `result`装`hit`、`hit_type`（`miss`/`block`/`entity`）、`x`/`y`/`z`、`distance`、`steps`、`uid`（命中实体时含`entity`UUID，命中方块时含`block`状态，枪械弹头命中分部位目标时含`part`为`head`/`body`/`legs`）等，读完清理；`particle`装`id`、`delta`、`speed`、`count`、`mode`、`viewers`，由`raycast/particle/*`预设写入，start/segment复制到每条射线marker；`seg`为191分段参数`{steps,particle}`；`tmp`为consume_result参数/结果槽（`uid`、`slot`）；`results.u<N>`为`ray_keep=1`的结果槽 |
| `djzc191:*` | 注册表、常量、握持上下文、HUD/界面参数、弹匣与弹道暂存 | 191模拟器模块内部存储，全部位于`djzc191`命名空间：`djzc191:reg`（武器注册表，含`order`遍历顺序与弹道/键位/换弹/状态栏参数）、`djzc191:const`（ISA与弹道常量）、`djzc191:ui`/`q201_ui`/`kb_ui`/`kb_rec`/`hud`/`lore_tmp`（界面与键位；`hud`另存统一状态栏五段`hud_title`/`hud_ammo`/`hud_mode`/`hud_zero`/`hud_hint`与`rel_comp`/`ext_comp`/`fm_comp`/`ext201_comp`键位组件，`q201_ui`另存`toggle`宏参数与`feedback_text`/`feedback_key`/`feedback_color`反馈）、`djzc191:hand`/`q201_hand`/`cur`/`kb_slot`/`weapon_iter`（持握、调度与注册表遍历队列，`weapon_iter`含`queue`/`id`/`handler`/`cur`，`hand`/`q201_hand`另存`toggle`等宏参数）、`djzc191:mag`/`ml`/`qbz_nm`/`qbz_nm_args`（含`slot`/`nbt_path`/`nm_byte`/`nm_bool`，`lib_magazine_sync_qbz_nomag_macro`的宏参数来源）/`qbz_ch`/`qbz_ch_args`（含`slot`/`nbt_path`/`ch_byte`/`ch_bool`，`lib_magazine_sync_qbz_chamber_macro`同步`chambered`与`flags[5]`的宏参数来源）/`q201_z`/`q201_z_args`/`q201_zm_args`/`q201_swap`（弹匣与同步中转）、`djzc191:bal`/`fire_req`/`dmg`/`wt`/`tel`/`qm`/`asm`/`merchant`/`target_block`（弹道、伤害、遥测、装配、交易与标靶信号强度宏参数），字段表以191模块两份DEV_GUIDE.md为准 |
| `djzc666:flame` | `d`、`uid`、`caster_team` | 喷火器宏来源。`sweep` 每段写 `d`（0.5 的倍数），`step` 用 `with storage` 取；`caster_team` 从 `Team` 复制，无队伍为空串，供 `burn` 做同队豁免 |
| `example:data` | `arr`、`arr_temp` | 只给 `option/test_tool` 开发示例用 |
| `djzc:test_dummy` | `sel_state`、`uid`、`hi`、`hd`、`hm`、`hp_ini`、`team`、`team_none_ini`、`team_ct_ini`、`team_t_ini`、`team_color`、`head_color`、`chest_color`、`legs_color`、`feet_color`、`mainhand_color`、`offhand_color`、`type`、`spawn_hp`、`spawn_type`、`spawn_x`、`spawn_y`、`spawn_z`、`mode_ini`、`msg_mode`、`template_save_config`、`template_type_0`…`template_type_8`、`test_dummy_body_api`、`test_dummy_label_api` | 测试假人控制台宏参数（含滑块与队伍控件初值、动态命令模板和`api=1`时从`djzc:api`复制的注入片段）与生成宏参数，见[6.2](#62-动态内联对话框) |
| `djzc:test_dummy_hit` | `di`、`dd`、`hi`、`hd`、`hm`、`uid`、`u0`、`u1`、`u2`、`u3` | 测试假人受击播报、阵亡播报、移除选中假人和左键提示的宏参数（`uid`为相关假人编号；`u0`…`u3`只在阵亡玩家击杀播报时由 `death_credit_load` 临时写入击杀者 `UUID` 的4个int） |
| `djzc:test_dummy_kill` | `u0`、`u1`、`u2`、`u3` | 隐藏成就 `djzc444:tool/dummy_killed` 奖励函数的临时宏参数：击杀者 `UUID` 的4个int，立即由 `killed_record` 追加进 `djzc:test_dummy_death` 的 `queue`，不需清理 |
| `djzc:test_dummy_death` | `queue` | 玩家击杀记录队列：`queue` 为列表，每项是 `{u0,u1,u2,u3}`（击杀者 `UUID` 的4个int）；`killed_credit` 在缺键时初始化为空列表后追加，`report_death` 每次阵亡经 `death_credit_load` 取队首并删除该条，`queue` 为空或击杀者不在线时回退通用死亡消息，非玩家击杀不写入 |

### 8.4 实体标签

| 标签 | 用途 |
| --- | --- |
| `AF` / `GF` | 空中单位 / 地面单位，导弹目标和雷达判定用 |
| `jzb`、`jjs`、`fkb`、`ltjd`、`scj`、`yqb`、`ggne`、`bzb` | 玩家当前兵种标签，`tag_clear` 清掉后重新加 |
| `fly` | 可触发垂直机动的物品标签（`select_fly` 谓词） |
| `msg`、`userbook`、`opbook` | 成书物品的 `custom_data.tags`，分别对应步话机、成员用书、管理用书 |
| `mark3` | 轰炸指示器落点标记，倒计时后爆炸 |
| `djzc444.mark3_new` | `spawn_at_result` 给刚生成的标记挂的临时标签，用来精确设倒计时，设完立刻摘 |
| `ltjd_boom` | 雷枪爆心标记，只承载坐标，引爆后立即清 |
| `djzc.rocket_caster` | 雷枪发射者临时标签，用于 `tag=!` 排除自身 |
| `AA`、`AG`、`GF_AA`、`CT_AA`、`T_AA`、`CT_AG`、`T_AG`、`CT_GA`、`T_GA`、`missile` | 导弹实体分类与归属 |
| `jam_decoy` | 干扰弹生成的鸡诱饵 |
| `drone` | 悦灵无人机 |
| `smoke` | 烟雾弹箭矢 |
| `shot` | 新星成就检测用的箭矢标记 |
| `djzc555.ray_marker`、`djzc555.ray_live`、`djzc555.ray_caster`、`djzc555.ray_async` | 射线标记实体、启动期临时标签、施法者标签、sleep 模式标记 |
| `djzc555.ray_target`、`djzc555.ray_hit_cand`、`djzc555.ray_hit_best`、`djzc555.seg_end`、`djzc191.bullet`、`djzc191.b_start`、`djzc191.shooter`、`djzc191.prone_cap`、`djzc191.target_active` | 191高精度弹道：`ray_target`为最终命中实体，`ray_hit_cand`/`ray_hit_best`为候选与最近目标，`seg_end`为分段终点实体；`djzc191.bullet`为在飞弹头marker（`tick_all`筛选），`b_start`为分段起点临时锚点，`shooter`为开枪者临时标签（`damage ... by`归属），`prone_cap`为卧姿压顶潜影贝载体；`target_active`为191弹头击中原版标靶后在该方块坐标生成的激活倒计时标记（`djzc191.target_t`初始`8`，模拟原版`scheduleTick`） |
| `djzc666_dir` | 导弹向量制导内部标记 |
| `flame_hit` | 喷火器本 tick 已结算标记，`lib_flame_fire` 每 tick 开头清空，配合 `tag=!` 让同一目标每 tick 只受一次伤害 |
| `flame_caster_<uid>` | 喷火器施法者唯一标签，`uid` 由 `djzc666.flame_uid` 分发；`step` 只排除 `flame_caster_<自己>`，多人同时喷火不会互相被排除，`fire` 结束时移除 |
| `djzc.test_dummy` | 测试假人（`minecraft:mannequin`）本体 |
| `djzc.test_dummy_hit` | 与测试假人同位置的交互实体（`minecraft:interaction`），右键触发配置 |
| `djzc.test_dummy_sel` | 当前选中的测试假人，配置对话框操作的目标 |
| `djzc.test_dummy_new` | 刚生成的假人与交互实体上的临时标签，写完编号和生命后立刻摘掉 |
| `djzc.test_dummy_cfg` | 每 tick 重新计算：主手为空且是创造模式或debug模式的玩家，用于开合附近交互框 |
| `djzc.test_dummy_dying` | 配对假人已消失的交互实体上的阵亡待播报标记：`dead_cleanup` 首次检测时加上并保留一 tick 等击杀成就奖励入队，下一 tick 调 `dead_report` 播报并随交互实体一起清除 |
| `djzc.test_dummy.spawner` | 假人召唤器道具的`custom_data.tags`，`select_dummy_spawner`谓词用它识别主手或副手的召唤器 |

### 8.5 谓词

| 谓词 | 用途 |
| --- | --- |
| `djzc444:boom_area` | 轰炸指示器允许召唤的两个固定区域，非 debug 模式用 |
| `djzc444:height_under40` | 玩家 Y 在 `-100..40`，兵种选择和传送系统的非 debug 限制 |
| `djzc444:is_on_ground` / `no_on_ground` | 导弹目标判定的地面/空中状态 |
| `djzc444:jump_sneak` | 同时按跳跃和潜行，用于垂直机动 |
| `djzc444:select_fly` | 主手/副手物品带 `fly` 标签 |
| `djzc444:select_msg` / `select_userbook` / `select_opbook` | 成书物品标签检测 |
| `djzc444:select_boom_marker` | 主手或副手（`weapon.*`）拿带 `custom_data` 标签 `djzc444.boom_marker` 的 `carrot_on_a_stick` 轰炸指示器，`score/tick` 用来判定高威胁目标 |
| `djzc444:select_dummy_spawner` | 主手或副手物品的`custom_data.tags`含`djzc.test_dummy.spawner`，假人召唤器检测 |
| `djzc444:is_sneaking` | `flags.is_sneaking`，判定玩家为`crouching`姿态（不是潜行按键），假人召唤器模式1复制`crouching`姿态用；爬行时姿态为`swimming`，此谓词为假 |
| `djzc444:is_fall_flying` | 玩家滑翔状态，假人召唤器模式1复制`fall_flying`姿态用 |
| `djzc444:move_0` | 玩家移动速度为 0 |
| `djzc666:missile_locked` | 导弹锁定状态（发光效果等级 5） |
| `djzc191:*` | 191模拟器自带谓词（20个）：`djzc191:env/in_overworld`、`in_nether`、`in_end`、`in_lava`、`in_water`、`is_raining`、`is_thundering`（气体积分环境与超高度放行），`djzc191:input/*`（按键组合、消防、脚架与姿势输入），其余为枪械/兵工装配判定，详见模块内`data/djzc191/predicate/` |

### 8.6 伤害类型、物品修饰器与附魔

- 伤害类型 `djzc444:missile`（导弹）、`djzc444:mine`（地雷）、`djzc444:flame`（喷火器，标签见 `data/minecraft/tags/damage_type/`）、`djzc444:ggne`（神枪贯穿）、`minecraft:explosion`（轰炸指示器、雷枪）。
- 新增伤害类型 `djzc191:gunshot`（191模拟器枪械，位于`bypasses_armor`、`bypasses_enchantments`、`bypasses_cooldown`标签，与冬战`djzc444:flame`、`djzc444:ggne`共用`bypasses_cooldown`并集）；伤害结算、防弹保护附魔减伤与击杀判定由191 `game/lib_combat_apply_gunshot`完成，见[第15节](#15-191模拟器模块djzc191--djzc555)。
- 物品修饰器 `djzc444:damage_half`（`set_damage` 常量 `-0.5`，轰炸指示器）。雷枪已改数量机制，不再有耐久修饰器。191模块自带`djzc191:*`物品修饰器475个（`kb/`下为旧键位串，弹匣/配件/装配等）。
- 附魔 `djzc191:ballistic_protection`（GA防弹保护，1-7级，分部位命中按头盔/胸甲/护腿+靴子取甲，未分类实体按头5/胸8/腿6/脚4权重折减，5.8mm全额、12.7mm封顶38%）、`djzc191:left_click_action`（左键动作链）、`djzc191:recoil_impulse`（后坐冲量）、`djzc191:bayonet_thrust`（刺刀突刺），定义在`data/djzc191/enchantment/`。冬战`type/armor/*`盔甲按等级写入该附魔（默认套6级、轻型铁甲5级、纯铁甲2级、防化服铁件1级、下界合金重装7级、纸防毒面具不加），非重装件带`custom_data={djzc191_wt_native:1b}`跳过191配重，详见[第15节](#15-191模拟器模块djzc191--djzc555)。
- 附魔 `djzc444:burstshot`（爆炸开火），最高 1 级，加弩的弹射物数量和散布，与 `#minecraft:exclusive_set/crossbow` 互斥。
- 附魔 `djzc444:chemical_protection`（化学防护），最高 2 级，只作为防化装备的判定标记（`lib_chemical_protection` 检查 `armor.head`/`chest`/`legs`/`feet` 是否有该附魔），本身不提供数值效果。四件装备在 `type/armor/armor_cbrn_*` 里统一加 2 级。
- 附魔 `djzc444:ggne_impact`（贯穿），最高1级，只挂在神枪上。三叉戟命中方块走 `hit_block`，`lib_trident_ggne_impact` 用 `on origin` 取投掷者；命中实体走 `post_attack`（投掷命中、近战/突刺命中都算，`affected` 取 `victim`），`lib_trident_ggne_impact_attack` 用 `on attacker` 取攻击者。两条路最后都交给 `lib_trident_ggne_impact_team`，以命中点为圆心对1格内敌方结算 `djzc444:ggne` 伤害，击杀记在攻击者头上。
- 附魔 `djzc444:recoil`（后坐力），最高3级，挂在弩上。弹射物发射时 `projectile_spawned` 调 `lib_recoil_mark`，用 `on origin` 给发射者挂 `djzc.recoil_fire` 标签；下一 tick 的 `tick` 组件在 `requirements` 里用 `nbt` 谓词查到该标签后，用 `apply_impulse` 沿局部后方施加 `magnitude` 0.4×等级的冲量（`coordinate_scale` 取 `[1,0,1]` 水平化，同原版 `lunge`），再调 `lib_recoil_clear` 清标，一次发射只推一次。一键三连·MKIII 默认附2级。

- 附魔 `djzc444:dummy_spawner`（假人召唤），最高1级，只给假人召唤器道具用。物品带`piercing_weapon={}`组件后，左键触发`minecraft:post_piercing_attack`，`run_function`调`option/test_tool/dummy/spawner_left`按玩家`djzc.test_dummy_mode`分发三种模式；该效果要求玩家饥饿值大于6（MC-304217，对自定义附魔同样生效）。

### 8.7 成就

| 成就组 | 用途 |
| --- | --- |
| `djzc444:fight/*` | 可见战斗统计与武器成就，`root` 在加载和对局开始时授予，`count_*` 记本局击杀/占点。`unusual`「不走寻常路」由 `advancement/detection` 在 B 点先于 A 点被占领时授予当时站在 B 点内的 T 队玩家；`hyw`「何意味……」是隐藏成就，进入 `x=-407..-401,y=41..44,z=-755..-752` 触发。兵种系统 `class` 由 `option/do_choose_type` 打开兵种选择时授予，其下 `class_jzb`、`class_jjs`、`class_fkb`、`class_ltjd`、`class_scj`、`class_yqb`、`class_ggne`、`class_bzb` 8个子成就分别由 `type/type_<兵种>` 在 `lib_armor_sync` 后授予，经典款 `type/type_ggne_classic` 也授予 `class_ggne`。`peace`「唯有和平无价」是挑战框体成就，`score/peace_win` 先 `revoke @a only` 再 `grant @a only` 以重播 Toast 播报；`infowar`「信息战」由跨频道发言（CT 触达 `tmsg_*` 或 T 触达 `ctmsg_*`）在消息函数里 `grant @s only`，描述为「在信息时代，一枚核弹的作用，或许不敌一名黑客。——《超限战》」 |
| `djzc444:score/*` | 隐藏分数进度（无 display）：`root`、`high_threat`（高威胁标记，每 tick 由 `score/tick` 重算）、`kill_normal`（击杀非高威胁玩家，奖励 `score/kill_normal` +100）与 `kill_high_threat`（击杀带高威胁标记的玩家，奖励 `score/kill_high_threat` 总计 +300）；测试假人击杀由 `tool/dummy_killed` 奖励里的 `score/kill_normal` 处理 |
| `djzc444:intro/*` | 增益介绍成就，加载时从 `intro/root` 全部授予 |
| `djzc444:tool/root`、`tool/hkb`、`tool/cl`、`tool/dummy_interact`、`tool/dummy_killed` | 隐藏工具成就，`hkb` 用于航空兵解锁，`cl` 用于刺雷，`dummy_interact` 由 `minecraft:player_interacted_with_entity` 对 `djzc.test_dummy_hit` 交互实体触发，奖励函数 `option/test_tool/dummy/on_interact` 开头立刻撤销以便重复触发；`dummy_killed` 由 `minecraft:player_killed_entity` 击杀带 `djzc.test_dummy` 标签的 `minecraft:mannequin` 触发，奖励函数 `option/test_tool/dummy/killed_credit` 开头立刻撤销，把击杀者 `UUID` 经 `killed_record` 追加进 `djzc:test_dummy_death` 的 `queue` 队列仅供阵亡播报使用（不查找阵亡假人实体） |
| `djzc666:tool/*` | 隐藏发射/扫描/喷火触发器。`missile_*` 生成导弹或执行扫描后立刻撤销；`flame_thrower` 走 `minecraft:using_item`，每 tick 对使用中的木炭触发一次，奖励函数 `game/lib_flame_fire` 开头立刻撤销，形成长按持续喷射 |
| `djzc191:*` | 191模拟器模块自带进度69个（`weapon/*`枪械与配件、`gunsmith/*`改装、`assembly/*`兵工装配、`telemetry/*`遥测、`root`/`qbu201_amr`/`long_shot`/`qbu201_long_shot`/`point_blank_127`/`underwater_drag`/`ice_breaker`/`unlock_recipes`（隐藏进度，`rewards.recipes`赋予26项配方解锁）等），定义在`data/djzc191/advancement/`，独立于冬战成就体系；击杀冬战测试假人仍走冬战自己的`djzc444:tool/dummy_killed`；`craft_ballistic_1`～`7`除`recipe_crafted`合成对应等级附魔书外，还由`djzc191:game/lib_combat_tick_armor_adv`每20tick按头/胸/腿/脚槽位上的`ballistic_protection`等级直接`advancement grant`解锁对应等级；「精密机加」`craft_cnc_parts`描述已按当前切石机产物更新为「在切石机上加工出重质测重压力板或铜锭」等四语言文案 |

### 8.8 翻译键与地图解耦

- 地图相关显示文本统一用 `djzc.map.<地图代码>.*`，例如 `djzc.map.dz_djzc.point_a`、`djzc.map.jc_basic.respawn_sky_ct`。
- 百科地图页标题和简介用 `djzc.dialog.wiki.map_<地图代码>.title` / `.body1`。
- 新增地图时一起补 `assets/djzc444/lang/*.json` 里的 `djzc.map.<code>.*` 键，`djzc.dialog.wiki.map_<code>.title` / `.body1` 键，`data/djzc444/dialog/wiki/wiki_map_<code>.json`，`wiki_map.json` 里的页面链接，以及 `djzc888:<code>/main.mcfunction` 和 `unique.mcfunction`。
- 数据包内 `assets/djzc444/lang/` 提供备用翻译（当前 790 键 × 4 语言），`assets/minecraft/lang/` 另有 43 键 × 4 语言，配套资源包 `赛扬的冬季战场` 的 `assets/djzc444/lang/` 为 790 键 × 4 语言（与数据包逐键一致，仅 `resourcepack.loaded.detect` 文案不同，行尾统一为 LF）。对话框带 `fallback`，完整本地化还是得加载资源包。
- 分数制使用的键（数据包与赛扬资源包四语言同步）：`djzc.scoreboard.djzc.score`、`djzc.scoreboard.djzc.score_total`、`djzc.dialog.userbook.stat_score`、`djzc.advancement.peace`、`djzc.advancement.peace.desc`、`djzc.advancement.infowar`、`djzc.advancement.infowar.desc`、`djzc.msg.score.settle`、`djzc.msg.score.total`、`djzc.msg.score.actionbar.kill`、`.kill_ht`、`.command`、`djzc.dialog.op.status_bar.ciallo_reply`、`.0`（参数化(0721得分法)）、`.1`、`djzc.dialog.op.ciallo_reply_param`（Ciallo回复：参数化(0721得分法)）、`djzc.dialog.op.ciallo_reply_full`；`djzc.choose_ltjd.title` 为分数不足提示，`djzc.dialog.type_manage.hkb_limit` 与 `.desc` 为最低分数，`djzc.dialog.type_manage.always_191` 与 `.desc` 为「人手一把191」开关名称与悬停说明，`djzc.dialog.wiki.before_play.body17` 描述玩家列表显示分数（与 `wiki_before_play.json` 的 fallback 同步）。数据包内 `assets/djzc444/lang/` 共 790 键 × 4 语言，赛扬资源包同键同步（仅 `resourcepack.loaded.detect` 保持各自文案），雪域龙腾主题包不覆盖这些键。
- 测试假人新增 66 个键：计分板名 `djzc.scoreboard.test_dummy*` 11 个，播报与提示 `djzc.msg.test_dummy.*` 13 个，对话框 `djzc.dialog.test_dummy.*` 36 个，兵种通用名 `djzc.type_none` 1 个，召唤器道具 `djzc.test_dummy.spawner*` 4 个（含 `.desc1`…`.desc3`），附魔名 `enchantment.djzc.dummy_spawner` 1 个，数据包与赛扬资源包四语言同步；阵亡播报新增 `djzc.msg.test_dummy.death_name`，交互实体镜像用计分板名新增 `djzc.scoreboard.test_dummy_last`、`djzc.scoreboard.test_dummy_max`；控制台合并后新增 `djzc.dialog.test_dummy.status.sel`、`djzc.dialog.test_dummy.status.none`、`djzc.msg.test_dummy.saved_config`，并同步更新 `menu`、`type_tip`、`spawner_apply`、`spawner_body` 与召唤器道具 `.desc1`…`.desc3` 文案；队伍控件新增 `djzc.dialog.test_dummy.team_label`。原 `djzc.msg.test_dummy.right_click` 已移除，交互提示、召唤器道具说明和控制台文案里的左右键改用 `keybind` 组件（`key.use`、`key.attack`）注入按键名。
- 提示文本新增 4 个键：`djzc.msg.click_frame`（`[ %1$s ]` 点击框）、`djzc.msg.no_api`、`djzc.msg.join_djzc`、`djzc.msg.join_djzc_spectator`，数据包与赛扬资源包四语言同步；`load` 的 boost/debug 提示、`game/end_custom`、`djzc777:tutorial/end` 与 `djzc999:enable` 的可点击文本统一用 `click_frame` 包裹动作标签。
- API 教程对话框补充 3 个键：`djzc.api.tutorial.doc`（指向开发文档第14节）、`djzc.api.tutorial.quit`（一键关闭示例Addon，继续游戏）、`djzc.api.tutorial.develop`（保持示例Addon开启，开始开发）；`djzc.api.tutorial.body1`…`body4` 已按当前三层架构与六路由槽位更新，数据包与赛扬资源包四语言同步。
- 扩展开发示例与管理用书新增 23 个键：`djzc.api.type_choose`、`djzc.api.load`、`djzc.api.load_addon`、`djzc.api.tutorial.title`、`djzc.api.tutorial.body1`…`body4`、`djzc.api.tutorial.back`、`djzc.api.example_button.label`、`djzc.api.example_button.tooltip`、`djzc.api.example_text`、`djzc.api.config.entry`、`djzc.api.config.title`、`djzc.api.config.body1`、`djzc.api.config.enable`、`djzc.api.config.disable`、`djzc.api.config.back`、`djzc.dialog.op.status_bar.api_mode`、`.0`、`.1`、`djzc.dialog.op.ext_mode`、`djzc.dialog.op.compat_mode`，数据包与赛扬资源包四语言同步，雪域龙腾主题包保持只覆盖主题术语键。
- 化学防护与喷火器新增的键：`djzc.armor_cbrn_helmet` / `_chestplate` / `_leggings` / `_boots`，`djzc.flame_thrower`、`djzc.flame_thrower.desc`。`armor_cbrn_helmet` 在赛扬资源包写「防毒面具」，在雪域龙腾写「FMJ05型防毒面具」，其余三件在两个包都用 FFY03 型号名（`FFY03型防化上衣` / `防化裤` / `防毒胶靴`）。
- `item.minecraft.iron_leggings`、`item.minecraft.shield` 是原版键（原版语言文件提供），不属于 djzc444 语言体系的缺口，扫描未收录键时要排除 `item.minecraft.*`。
- 新手教程的翻译从 `djzc777.dialog.*` 改名并入通用体系，现为 `djzc.dialog.*`（教程页专属键），条目仍放在配套资源包的 `assets/djzc777/lang/`（58 键 × 4 语言）。`djzc777.load.msg`、`djzc777.tutorial.start.denied`、`djzc777.tutorial.end.complete` 三个键保留原命名空间不变。教程页 dialog 的 fallback 与 zh_cn 已对齐，改文案时两边一起维护。
- 191模拟器整合（数据包与赛扬资源包四语言同步）：新增 `djzc.dialog.op.simulator_191`（管理用书顶部「191模拟器」链接，简中「191模拟器」、英文「191 Simulator」、繁中/香港「191模擬器」），djzc444 语言键数 790 键 × 4 语言；191 模块新增 13 个键：`djzc191.msg.load`（加载提示「冬季战场-枪械与大气模拟系统加载成功！」）、`djzc191.ui.panel.title`（「191模拟器」）、`djzc191.ui.panel.hint`（面板正文提示，含`%1$s`占位经`with`注入测试假人控制台标题键）、`djzc191.ui.panel.give`、`.qbu201`、`.mag`、`.ammo`、`.armor`、`.asm`、`.manual`、`.telemetry`、`.clear`、`.back`（面板10按钮，合计1+2+10=13个）；资源包 `assets/djzc191/lang/` 为 554 键 × 4 语言，数据包备用 `assets/djzc191/lang/` 为 251 键 × 4 语言（与资源包同名键值逐键一致，原191两语言已补齐四语言）；`djzc555.msg.load` 在两侧资源包与数据包备用中统一取冬战文案（「冬季战场-射线检测系统加载成功」等四语言）；原191加载按钮所用 `djzc191.msg.load.*` 键保留供191单行版使用，整合版不再引用。

### 8.9 实测注意事项

下面这些是调试时踩出来的，代码重构之后照样适用。

- 队伍名读不到实体 NBT。`Team` 不是实体 NBT 字段，`data modify storage … set from entity @s Team` 会静默不执行，目标路径保留原值；伤害选择器的 `team=!` 只认字面量队伍名，不吃变量或选择器。按队伍分派就用 `execute if entity @s[team=CT]` 配字面量分支，或者按队伍拆函数。
- marker 没有 `Owner` 字段，那个字段只在可驯服生物和抛射物上。要给 marker 记归属，得用自定义键（比如 `data.owner`）显式写；引用 marker 自己的 `UUID` 只能拿到 marker 的 UUID。`nbt={UUID:[I;a,b,c,d]}` 这种整数组形式的比较是有效的。
- `by` 选择器解析为空时整条 `/damage` 会被静默跳过，表现是特效音效都在、伤害为零。排查时先单独验选择器能不能命中，别一上来怀疑数值。
- 宏参数来源和执行者是两回事。`execute as <实体> run function … with entity @s` 会把执行者一起切走，函数里 `@s` 变成那个实体。要用 `by @s` 表示发射者，就得让发射者一直是执行者，只把另一个实体当宏来源（先把字段读进 storage，再 `with storage` 调）。雷枪以前把爆心标记设成执行者，`by @s` 指到标记、`positioned` 退化，爆炸特效和音效一起没了。
- `/damage` 的归属和友军豁免都由命令与执行上下文承担。以某玩家为执行者跑伤害函数时，`/damage` 自动继承该执行者当伤害来源，击杀能正常显示击杀者，不用写 `by`；同队豁免也自动，按队伍 `friendlyFire` 规则判，同队不掉血，不需要 `team=!`，只有要把发射者本人排掉才显式写（雷枪的 `tag=!djzc.rocket_caster`）；反过来，显式写 `damage … by <玩家>` 会多触发一层友伤判定，实测对敌方玩家静默拦截伤害，表现为只能炸到无阵营玩家，别这么写。
- 玩家数据里没有可读的名字字段，`data modify … set from entity @s Name` 取不到值。要标识玩家用 `UUID`，选择器里用 `nbt={UUID:…}` / `nbt=!{UUID:…}`。
- `data modify storage <id> set value {…}` 这个语法不合法，`data modify` 必须带路径。清空 storage 只能逐键穷举，比如 `data modify storage djzc444:rocket x set value []`。
- `data merge storage` 不清除旧键。地图切换时 `airport_*`、`tp_af*` 这些没被新图覆盖的键会留上一张图的值，要清就逐键 `data remove`。
- 宏函数缺变量会整体失败。`with storage` 调用时正文里任一 `$(key)` 在 Storage 里不存在，整次调用报错且不执行。动态对话框用到的 `map_name`、`minute`、`second` 得一直存在。
- 宏函数参数在调用时快照。函数内先改 Storage 不会改变本次调用已拿到的 `$(key)` 值；需要「先把片段读进临时键、再拼接」时分两次 `with storage` 调用（`build_gather` 写 `frag_*`，`build_one` 再读出并拼进聚合槽）。
- 生成实体之后要给它写状态，别用 `@e[tag=xxx,sort=nearest]` 找刚生成的那个。函数的执行位置未必在生成点，场上已有同类实体时很容易点错。给新实体挂一个临时标签，写完状态再摘，比按距离猜稳得多。轰炸指示器那个「第二个标记落地即自爆」的 bug 就是这么来的。
- 排查「赋值后读回为空」，先看目标路径是不是写完又被后面的清理指令盖了。用哨兵值判一条 `data modify` 到底有没有执行过，比反复读数快。
- 实体的 `Fire` 是 short。`data merge entity @s {Fire:60}` 不报错，就是不生效，看起来像根本没点燃。得写 `{Fire:60s}`。
- 选择器的 `team=` 是「不在任何队伍」，`team=!` 是「有队伍」，`team=!<name>` 是「排除该队」。别拿空串去喂 `team=`，那会命中所有无队伍实体。喷火器同队豁免栽过：施法者没队伍时 `caster_team=""`，`@s[team=]` 把普通怪全算成同队，一只都打不到。正确做法是 `unless data storage … {caster_team:""}` 先拦住整条豁免。
- `execute store result storage <id> <path> string …` 不支持，`store result` 只有数字类型。复制字符串用 `data modify storage <id> <path> set from entity @s Team`，配合 `execute if data entity @s Team` 守卫。
- 改 `minecraft:item_model` 组件不会刷新正在穿戴的渲染，玩家身上还是旧模型（物品栏图标会变）。要换外观必须 `item replace` 重建物品，让装备重新挂载；用分数守卫只在状态变化时做一次，别每 tick 重建。
- 宏上下文不随函数链传递。`$(d)` 只在被 `with storage` 直接调用的那个函数里有效；把带宏的代码合并进普通函数后，`$(d)` 无值会让整行失败，看起来像「整条系统没跑」。调度层（无宏）和执行层（带宏）要分开，用返回值 `1`/`0` 传「继续/停止」。
- 字符串拼接可在宏函数里用相邻占位符完成：`$data modify storage djzc:api x set value '$(x)$(frag)'` 展开后就是单引号 SNBT 字符串；因此注入片段不能含单引号或反斜杠。`storage djzc:api` 的多 Addon 聚合就靠这一手，配合 `$(name)` 代入 NBT 路径实现按名字分槽。
- 1.21.11的`minecraft:mannequin`是`LivingEntity`(经`PlayerLikeEntity`)，默认20HP，有`Health`、`attributes`和玩家同款装备槽，死亡无掉落无经验；它不继承`MobEntity`，`NoAI`、`PersistenceRequired`、`DeathLootTable`都不适用也不需要。固定假人用`immovable:1b`配合`knockback_resistance`/`explosion_knockback_resistance`属性，默认下方的“NPC”标签用`hide_description:1b`隐藏，`CustomNameVisible:1b`从1.21.9 pre1起生效。
- `minecraft:interaction`实现`Attackable`，命中箱覆盖假人时左键攻击会被交互实体吃掉，假人无法受近战伤害，所以交互框平时收到`0.0×0.0`，只在空手配置者靠近时展开并`tp @s ~ ~ ~`刷新服务端碰撞箱；展开时先按假人`pose`取对应姿态略大的尺寸（`standing` 0.8×2.0、`crouching` 0.8×1.7、`swimming`/`fall_flying` 0.8×0.8、`sleeping` 0.4×0.4），用临时标签`djzc.test_dummy_hitbox_tmp`标记当前交互实体再按`djzc.test_dummy_uid`匹配配对假人；它的`attack`/`interaction`标签是最近一次攻击/交互的复合记录，不是布尔开关，只写`width`/`height`/`response`和`Tags`。
- `player_interacted_with_entity`的`entity`条件在1.21.11是`LootContextPredicate`列表，写法为`[{"condition":"minecraft:entity_properties","entity":"this","predicate":{...}}]`，不能直接写实体谓词对象；奖励函数里要立刻`advancement revoke @s only`才能重复触发。
- 兵种选择链路的`type/armor/*`、`weapon/*`（兵种发给玩家的那些）、`djzc666/weapon/missile_*`、`tag_clear`已统一用`@s`，对玩家行为不变，假人作`@s`时盔甲槽和tag生效，`give @s`、`clear @s`、`tellraw @s`等玩家专属命令静默失败；`weapon/arrow_dgsmzs`、`potion_dqd`、`rocket_hm`仍用`@p`给`buff/*`留着。`game/music_af`按`@s`是否为玩家守卫，假人换兵种不会放龙吼。
- 假人召唤器左键检测依赖`piercing_weapon={}`组件和自定义附魔`djzc444:dummy_spawner`的`minecraft:post_piercing_attack`效果；原版限制饥饿值大于6时才触发，左键攻击使用主手武器栈，召唤器需放在主手。右键仍走`djzc.r_click6`（`minecraft.used:minecraft.warped_fungus_on_a_stick`）。
- 分数制的高威胁判定不能直接在被杀瞬间读分数：`player_killed_entity` 的奖励函数拿不到被害者，所以用隐藏进度 `djzc444:score/high_threat` 当被害者身上的动态标记，`kill_normal`/`kill_high_threat` 的实体条件用 `type_specific.type=player` 的 `advancements` 字段区分 `true`/`false`。标记每 tick 先 `revoke @a` 再按条件授予，只维护状态没有奖励，不会重复触发。选择器 `predicate=` 读的是 `predicate/select_boom_marker.json` 这种 `entity_properties` 条件文件；「处于轰炸标记区域」则是在 `score/tick` 里以 `mark3` 为圆心 `@a[distance=..r_boom]` 扫描。
- 分数制宏参数与常量分开存：数值加减用 `djzc.option` 上的计分板假名（`scoreboard players operation` 直接引用），需要嵌入选择器/命令字面量的半径、发光秒数、频道槽名、提示文案与结算得分键放 `storage djzc:score`，由带 `$` 的宏函数（`tick`、`msg_enemy`、`msg_cover`、`msg_record`、`msg_respond`、`order_award`、`order_point`、`actionbar`、`settle_xp` 等）用 `with storage` 读取；`score/load` 用 `unless score ... matches -2147483648..2147483647` / `unless data` 只补缺省值，不覆盖游戏内调整过的值。
- 占点和点位指令都用 `storage djzc:map` 的点位框 `x/y/z/dx/dy/dz` 宏（与 `points/x_point` 同源），不要再把坐标写回函数；`score/occupy` 的加减目标带 `gamemode=!spectator`，旁观者不参与得分。结算发经验的 `experience add @s $(xp) points` 必须走 `score/settle_xp` 宏，`$(xp)` 来自 `storage djzc:score_settle xp`，先写 `djzc.score_total` 再发经验。
- 时间系统已合并为单一 `djzc.time`（`分/秒/刻`）并兼 `#0/#15/#60/#1000/#1040` 常量池，占点状态在 `djzc.point`，`djzc.time2` 仍是常驻秒级时钟，`djzc.time3` 已移除。BossBar 的 `name` 不解析 `{score:...}` 占位符，动态标题只能靠宏每秒重写（`time_display` → `time_bossbar_name`）；常量用 `#数字` 假名，避免与 3–16 位纯数字玩家名冲突。
- 假人`pose`字段是小写取值`standing`/`crouching`/`swimming`/`fall_flying`/`sleeping`；1.21.11玩家睡觉的NBT字段是`sleeping_pos`（内联方块坐标，原`SleepingX`/`SleepingY`/`SleepingZ`已数据修复迁移），模式1检测到玩家`sleeping_pos`时把`sleeping_pos`复制给假人并设`pose:"sleeping"`，假人读取`sleeping_pos`后由渲染器按床的方向摆出躺姿；爬行没有独立的pose/NBT，`tick`每tick用`anchored eyes`眼高（`distance=..0.6`）检测趴在`swimming`姿态的玩家（再用`is_fall_flying`、`sleeping_pos`排除滑翔和睡觉；水中游泳和爬行都是`swimming`姿态，同样计入`djzc.crawling`映射为`fall_flying`）写入`djzc.crawling`，`spawner_mode1`把它映射为`fall_flying`；`is_sneaking`谓词按`flags.is_sneaking`判定的是`crouching`姿态，爬行时为假，不能用来检测爬行；复制玩家皮肤用`profile`设为`{}`再`profile.id`从玩家`UUID`复制，皮肤是否自动解析需在目标客户端实测。
- 1.21.11的对话框输入控件放在根级`inputs`数组里，不在`body`里；`body`只放`plain_message`/`item`。`number_range`控件写法为`{"type":"minecraft:number_range","key":"hp","label":{...},"start":10,"end":200,"step":20,"initial":20}`，点击`dynamic/run_command`按钮时模板里的`$(hp)`会被替换成当前值；`step`存在时可选值按`initial + 整数×step`计算。`label_format`可省略，默认`options.generic_value`。把`number_range`写进`body`会报`Unknown registry key ... dialog_body_type: minecraft:number_range`并导致世界加载失败。
- 测试假人的交互实体由`hitbox_tick`每 tick 核对配对假人：先把`#uid`置`-1`，再`scoreboard players operation #uid djzc.test_dummy_calc = @s djzc.test_dummy_uid`复制交互实体编号（交互实体没有编号分值时操作失败，`#uid`保持`-1`）；`#found`置`0`后遍历`@e[type=mannequin,tag=djzc.test_dummy]`，编号相同的假人把`#found`设为`1`；`#found`仍为`0`时`return run function .../dead_cleanup`进入阵亡处理，否则继续交互框开合。不能在这里用匹配到假人就`return`的写法，否则会跳过同一函数的交互框开合逻辑。假人死亡、被外部命令清除或生成中断后交互实体在下一 tick 自动消失，不再依赖右键`on_interact`清理；`on_interact`发现配对假人已不存在时也调`dead_cleanup`。`dead_cleanup`首次检测只给交互实体加`djzc.test_dummy_dying`并停下，下一 tick 再进`dead_cleanup`时才调`dead_report`：这样留出一 tick 让玩家击杀假人的隐藏成就奖励`killed_credit`把击杀者`UUID`追加进`djzc:test_dummy_death`的`queue`，同时不依赖阵亡假人实体仍然存在。阵亡播报的致命伤害来自交互实体上每 tick 由`health_tick`镜像的`djzc.test_dummy_last`（假人上次生命×10）和`djzc.test_dummy_max`（生命上限），而不是读假人`Health`：`health_tick`只在`#hp_now`大于0且小于`@s djzc.test_dummy_prev`时进`on_hit`，假人生命归零（死亡但尚未被移除）时不按受击播报、也不把`prev`更新为0，等实体移除后由`dead_report`按镜像血量只播报一次，避免两种死亡形态重复播报；`summon_pair`生成时也会给新交互实体预写这两项。交互实体自己用`djzc.test_dummy_prev`存交互框开合状态，镜像生命不能复用该目标。`report_death`的玩家击杀播报经`death_credit_load`取队首到`djzc:test_dummy_hit`的`u0`…`u3`，`death_player_tellraw`用`tellraw`选择器`@a[nbt={UUID:[I;u0,u1,u2,u3]}]`直接按`UUID`匹配在线击杀者并`execute as`到该玩家，攻击者参数写`{selector:"@s[nbt={UUID:[I;...]}]"}`；匹配到才把`#found`置`1`，队列为空或击杀者不在线时`report_death`发`death.attack.generic`。交互实体被左键时`attack`记录（`player`为UUID的4个int、`timestamp`）出现，`hitbox_tick`调用`attack_hint`把UUID存入临时假名分数`#a0`…`#a3`、用`data remove entity @s attack`清掉记录避免每tick重复提示，再让`attack_notify`以各在线玩家`UUID[0..3]`比对`#a0`…`#a3`，匹配到的玩家动作栏显示`djzc.msg.test_dummy.left_click_hint`（`%1$s`用`with`注入`{keybind:"key.use"}`，默认显示按键名「右键」）。
- 测试假人系统只保留一张动态控制台：入口统一走 `config_router`（按 `api` 与 `test_dummy_api` 路由，缺键/空串/`djzc999:api/noop` 回退核心），`config_core` 统一写入选中假人状态、滑块初始值、命令模板和 `test_dummy_body_api`/`test_dummy_label_api` 注入片段后调用宏模板 `config_dialog`（`body`/`actions` 末尾有注入点），原静态 `dummy_menu.json`、`config_dialog_nosel` 和 `spawner_set_mode` 已删除；管理用书「测试假人控制台」入口走 `djzc.option=20`→`option/do_dummy_menu`→`menu`→`config_router`。`save_config`（宏，参数`hp`、`mode`、`team`）有选中假人时把 `hp` 写回选中假人的 `djzc.test_dummy_hp`、用 `attribute <假人> minecraft:max_health base set <值>` 改生命上限并调 `heal_self` 回满（同步 `Health`、头顶名称和 `prev`），按 `team`（0无队伍/1CT/2T）执行 `team leave`/`team join CT`/`team join T` 并调 `game/lib_armor_sync` 刷新换色；有选中假人时把其兵种写入玩家 `djzc.test_dummy_def_type` 作为默认假人兵种；没有选中假人时把 `hp` 写入玩家 `djzc.test_dummy_def_hp` 作为默认假人生命上限（`config_core` 无选中时用其初始化滑块 `hp_ini` 与占位 `hm`/`hi`，无有效分数时20，并用 `djzc.test_dummy_def_type` 映射无选中状态栏的“当前兵种”）；同时设置玩家 `djzc.test_dummy_mode`，提示后随 `exit_action` 退出对话框；`exit_action` 动作里不能再调 `config_core`，否则关闭后会被重新拉起成死循环；「保存配置」放在对话框的 `exit_action` 里（`label`+`action`，`action` 用 `dynamic/run_command`），不在 `actions` 数组；队伍由 `single_option` 控件 `team_sel` 控制（选项 `id` 为 `0`/`1`/`2`，每项 `id`/`display`/`initial`，`initial` 是布尔宏参数 `team_none_ini`/`team_ct_ini`/`team_t_ini`），旧 `team_ct`/`team_t`/`team_none` 和 trigger 11-13 仅兼容保留；`type_pick`（宏，参数`hp`、`mode`、`type`）无论是否选中都先把 `type` 写入玩家 `djzc.test_dummy_def_type`，在有选中假人时改其兵种并走 `type_apply`；没有选中假人时把滑块 `mode` 同步写入玩家 `djzc.test_dummy_mode`，把 `hp`/`type` 写入 `spawn_hp`/`spawn_type`，调 `spawner_dispatch` 按模式放置假人后由 `select_new` 按 `#next` 编号设选中并刷新控制台。`config_dialog` 用展开缩进的多行写法。
- 控制台里 `dynamic/run_command` 的模板字符串不能直接写在 `config_dialog` 里：`config_dialog` 是 `with storage` 宏模板，正文里出现 `$(hp)`、`$(mode)` 会按 `storage djzc:test_dummy` 的键替换，缺键会让整次宏调用失败。模板字符串先由 `config_core` 存进 `template_save_config` 和 `template_type_0`…`template_type_8`，模板中只引用 `$(template_save_config)`、`$(template_type_<N>)`；存进去的 `$(hp)`/`$(mode)` 留给客户端控件替换；`type_pick` 的模板带 `hp`、`mode`、`type` 三个参数，其中 `type` 是按钮常量。
- 选中假人是召唤器的生成模板：生成前由入口写好 `spawn_hp`/`spawn_type`——`spawner_left` 调 `prepare_spawn`（有选中假人时读 `djzc.test_dummy_hp`、`djzc.test_dummy_type`，否则读玩家 `djzc.test_dummy_def_hp`（无有效分数时20HP）和 `djzc.test_dummy_def_type`（无有效分数时0无兵种），`spawner_left` 在 `spawner_dispatch` 之后把本次 `spawn_type` 写回玩家 `djzc.test_dummy_def_type`），控制台无选中假人时 `type_pick` 直接用滑块 `hp` 和按钮的兵种；`spawner_dispatch` 按玩家 `djzc.test_dummy_mode` 分发到 `spawner_mode1`/`2`/`3`，`spawner_mode1` 和 `spawner_place` 不再自己调 `prepare_spawn`。`spawn_finish` 在 `type_apply` 之后用 `item replace ... from entity` 把选中假人的6个槽位装备复制给新假人（空槽也覆盖），新假人满血、同上限、同兵种、同装备，队伍仍按召唤者相反阵营。控制台没有选中假人时点兵种按钮统一按当前模式放置（模式1原地、模式2射线尽头、模式3近距3格内），并把滑块 `mode` 同步保存到玩家，生成后由 `select_new` 取 `#next` 编号的假人设为选中，三个入口行为一致。
- 自动换色 `game/lib_armor_sync` 统一覆盖玩家与测试假人：用实体类型标签 `#djzc444:can_sync_armor`（`data/djzc444/tags/entity_type/can_sync_armor.json`，值 `minecraft:player`、`minecraft:mannequin`）构造 `@e[type=#djzc444:can_sync_armor,...]` 选择器，队伍同步、`quartz` 白板和 `shield_one` 不再分别写玩家与假人两套；全部 `mannequin` 都会参与护甲同步，不只是带 `djzc.test_dummy` 标签的假人。`all_of` 先对 `armor.*` 和 `weapon.mainhand`/`weapon.offhand` 调 `item_modify`，再用 `execute unless entity @s[type=player] run return 0` 跳过假人没有的 `container.*`、`player.cursor`、`player.crafting.*` 和 36 格背包循环；主函数的 `container.*` 白板检查也额外用 `if entity @s[type=player]` 守卫。`spawn_finish` 把选中假人的装备复制给新假人后，重置新假人 `djzc444.armor_team` 分数再调 `game/lib_armor_sync`，否则新假人会保留模板假人的旧配色；控制台「保存配置」改队伍后同样主动调一次 `game/lib_armor_sync`。

## 9. 配套资源包接口

这一节按 `赛扬的冬季战场 v1.0.7` 资源包整理。资源包是客户端资源层，没有数据包函数和 `trigger` 入口，集成点在原版声音事件替换、音频文件和语言键。元数据把 `min_format` 和 `max_format` 都写 `75`，实际以目标客户端加载结果为准。

### 9.1 声音事件

注册表在 `assets/minecraft/sounds.json`。里面的 `replace: true` 会整体替换同名原版事件，加载资源包之后连相应原版动作的声音也跟着变。当前注册 30 个事件，引用 56 个 `djzc444` 音频文件，OGG 都齐。

| 原版声音事件 | 资源包用途 |
| --- | --- |
| `item.goat_horn.sound.0` 至 `item.goat_horn.sound.7` | 进攻 A-D、防守 A-D 提示音，对应 `djzc444:points/atk_*`、`djzc444:points/dfd_*` |
| `entity.piglin.angry`、`jealous`、`ambient`、`admiring_item`、`celebrate`、`retreat`、`converted_to_zombified` | 步话机赞成、反对、冲锋、撤退、发现敌人、请求支援及掩护语音 |
| `entity.cat.purreow` | Ciallo 语音 |
| `entity.ender_dragon.growl`、`entity.player.levelup` | 分别播敌方占点和己方占点提示 |
| `entity.zombie.ambient` | 板载兵（BZB）语音 |
| `entity.wither.death` | 对局失败提示音 |
| `entity.piglin_brute.angry`、`entity.piglin_brute.death` | 最终进攻和最终抵抗语音 |
| `block.anvil.land` | 航空兵 RWR 提示音、导弹扫描音，音量 `0.5` |
| `entity.enderman.teleport` | 立体机动/航空兵传送音效，`item.chorus_fruit.teleport` 转调到该事件 |
| `music_disc.relic`、`music_disc.wait`、`music_disc.blocks`、`music.dragon` | 分别映射 CT 开场、T 开场、进攻曲和空战曲 |
| `music.menu` | 主菜单音乐（*Deepseek V4.1 flash/CE_PT - 冬季战场*） |

`sounds.json` 里的音频标识写成 `djzc444:<相对路径>`，文件落在 `assets/djzc444/sounds/<相对路径>.ogg`。用命令播声音时先核调用处用的是原版事件 ID 还是资源音频 ID，声音配置本身不定义数据包函数入口。字幕文本由对应条目的 `subtitle` 键提供。

### 9.2 翻译与显示文本

资源包给四种语言，`en_us`、`zh_cn`、`zh_hk`、`zh_tw`，翻译按命名空间分目录。

| 目录 | 用途 | 当前键数 |
| --- | --- | --- |
| `assets/djzc444/lang/` | 冬战自定义界面、物品/成就文本、死亡提示、步话机及占点字幕，含资源包元数据描述键 `djzc.resourcepack.mcmeta.desc`、靶场引导 `djzc.map.jc_basic.enter` / `.exit` 与标语 `shooting_range_sign`、当前地图 `djzc.msg.what_map_now`、教程区域锁 `djzc.msg.tutorial.area_locked`、成就键、防作弊 `djzc.msg.no_clever` / `.after`、制作名单 `djzc.dialog.wiki.credits.whollowx` / `.model`、防化装备 `djzc.armor_cbrn_*`、喷火器 `djzc.flame_thrower*`、管理用书「191模拟器」入口 `djzc.dialog.op.simulator_191`、兵种管理「人手一把191」开关 `djzc.dialog.type_manage.always_191` 与 `.desc` | 790 |
| `assets/djzc191/lang/` | 191模拟器模块物品名、界面、键位提示、死亡消息、成就与声音字幕文本，含 `djzc191.msg.load`、`djzc191.ui.panel.*` 及 `djzc555.msg.load`（统一取冬战文案） | 562 |
| `assets/minecraft/lang/` | 覆盖原版死亡文本、旗帜图案名称和唱片曲目名称等 Minecraft 翻译键 | 43 |
| `assets/djzc777/lang/` | 新手教程页文本，键名已并入 `djzc.dialog.*` 通用体系，另有三个保留的 `djzc777.*` 键；备用文本与数据包侧同步 | 58 |

声音字幕读 `djzc.msg.*`、`djzc.type_bzb` 这些键，元数据描述走 `translate` 读 `djzc.resourcepack.mcmeta.desc`，带 `fallback` 兜底。依赖这些文本的集成要保留键名和 `%1$s` 之类格式占位符，四种语言文件一起维护。

### 9.3 加载与兼容约定

- 数据包管游戏状态和触发逻辑，资源包管客户端声音和文本。只装数据包，逻辑照样能跑，自定义音频和翻译会缺一截。
- 同名声音事件是整体替换，不会叠加。跟别的资源包一起开，优先级高的 `sounds.json` 可能盖掉冬战映射，得到目标客户端上看实际结果。
- 资源包格式范围钉在 `75`。升级 Minecraft 或改格式元数据之后，实际加载一遍，验声音、字幕、唱片曲目和各语言文本。
- 当前 56 个被引用的冬战 OGG 都有对应文件。新增或重命名资源时同步改声音注册表，顺手核路径大小写和拼写。1.0.7 把早期误拼的 `pionts` 改成 `points`，旧文档里的 `pionts` 说明已经作废。
- 资源包已并入191模拟器的`assets/djzc191/`与`assets/minecraft/textures/misc/spyglass_scope.png`，`pack.mcmeta`保持冬战原样（`min_format`/`max_format`均为`[75,0]`，description仍用`djzc.resourcepack.mcmeta.desc`），不再单独启用191资源包；`djzc444`、`djzc191`、`djzc777`、`minecraft`四个命名空间的语言文件同时生效。

### 9.4 翻译参考（术语对照）

冬战自有术语以已有语言文件里的译法为准，新增文本沿用下表，别另造近义词。英文只走这一套，避免同一概念出现多种写法。

| 简体中文 | 英文（en_us） | 繁体中文（zh_hk / zh_tw） | 说明 |
| --- | --- | --- | --- |
| 战区、点位 | Point（如 `A Point`） | 戰區、點位 | 用 `Point`，**不用** `Zone` / `Combat Zone`；顺序恒为「字母 + Point」，写 `D Point` 不写 `Point D` |
| 占领 | capture / capture the point | 佔領 | 地图点位名作 `A Point`、`C Point`，句首大写 |
| 进攻 X 点 | Attack the X point! | 進攻X點！ | 沿用 `djzc.msg.attack_a~d`，小写 `point` + 冠词 the；不要写成 `Attack Zone X` |
| 防守 X 点 | Defend the X point! | 防守X點！ | 沿用 `djzc.msg.defend_a~d` |
| 启动器 | activator | 啟動器 | 点位启动器，如 `C Point activators` |
| 兵种 / 兵种选择 | class / Class Selection | 兵種 / 兵種選擇 | 沿用 `djzc.dialog.userbook.type_choose` |
| 冬战成员用书 | Dong's MC Warfare Member's Handbook | 冬戰成員用書 | 沿用 `djzc.book_userbook`、`djzc.dialog.userbook` |
| 冬战制作组 | the Dong's MC Warfare Team | 冬戰製作組 | 署名 `djzc.dialog.author1`，配 `Written by %1$s` / `%1$s 編寫` |
| 冬季战场 | Dong's MC Warfare | 冬季戰場 | 项目名，不用 "Minecraft XXX" 这类官方关联命名 |
| 百科全书 | Encyclopedia | 百科全書 | 沿用 `djzc.dialog.wiki` |
| 传送系统 | Teleportation System | 傳送系統 | 成员用书里的传送入口 |
| 步话机 | walkie-talkie | 步話機 | 沿用 `djzc.dialog.userbook.msg` |
| 重新部署 | Redeploy | 重新部署 | 沿用 `djzc.dialog.userbook.redeploy` |
| CT / T 阵营 | Team CT / Team T | CT / T 陣營 | 占点播报用 `... captured by Team T!` |
| 喷火器 | Flamethrower | 噴火器 | 物品载体 `charcoal`（喷火器），标签 `djzc666.flame_thrower` |
| 防毒面具 | Gas Mask | 防毒面具 | FMJ05 型号。赛扬包写简称「防毒面具」，雪域龙腾写全名「FMJ05型防毒面具」，同键两包不同值 |
| 防化上衣 / 防化裤 / 防毒胶靴 | FFY03 Chemical Suit / Pants / Boots | FFY03型防化上衣 / 防化褲 / 防毒膠靴 | 沿用原模块 FFY03 型号命名，两包一致 |
| 化学防护 | CBRN protection | 化學防護 | 附魔 `djzc444:chemical_protection`，也指整套防化装备体系 |

格式约定：`Zone` 一律改 `Point`（含 README 英文正文）；`Point X` 一律写成 `X Point`；`the X point` 这类带冠词的句式保留小写 point，不算词序问题。`%1$s`、`%2$s` 等占位符和 `keybind` 组件在四种语言里都要原样保留，改译文时不能替换掉。

### 9.5 物品模型（FMJ05 / FFY03 防化装备）

来源是外部模块 `FMJ05_FFY03_CBRN_MC1.21.11_RP-v3`，已整合进赛扬资源包的 `djzc444` 命名空间，不再依赖单独启用该模块，也不再保留 `fmj05` / `ffy03` 命名空间。

| 资源 | 用途 |
| --- | --- |
| `assets/djzc444/models/item/fmj05_mask.json` | 独立防毒面具 3D 模型（163面） |
| `assets/djzc444/models/item/fmj05_ffy03_mask.json` | 防化头罩+面具一体 3D 模型（153面），v3放大包围盒修3D皮肤层穿模 |
| `assets/djzc444/equipment/ffy03.json` | 身体的 equipment asset，`humanoid` / `humanoid_leggings` 两层贴图 |
| `assets/djzc444/models/item/ffy03_*.json` | 上衣、裤、靴、独立头罩的物品图标模型 |
| `assets/minecraft/items/carved_pumpkin.json` | 雕刻南瓜的 `custom_model_data` 备用映射（`1005` 裸面具、`1006` 一体） |

数据包侧的对应关系：

- 头盔 `type/armor/armor_cbrn_helmet` 用 `paper` + `item_model="djzc444:fmj05_mask"`，靠 `equippable` 让 `item_model` 参与穿戴渲染；`lib_chemical_protection_mask` / `_full` 在状态变化时分别重建成 `djzc444:fmj05_mask` / `djzc444:fmj05_ffy03_mask`。
- 胸/腿/脚保留 `iron_*`，用 `equippable={slot:...,asset_id:"djzc444:ffy03"}` 指向 FFY03 的 equipment asset，外观换成防化服但防御值不变。
- 3D 头罩走 `item_model`（模型），身体走 `equipment asset`（贴图），这是两套不同机制，别混用。
- 雪域龙腾资源包没有这套模型，`armor_cbrn_*` 穿上去是原版铁甲外观，所以它的语言键用 FFY03/FMJ05 型号名，而不写「防毒面具」这种模型语义的名字。

### 9.6 物品模型（87式25毫米双管高射炮）

`weapon/wea_sanlian3` 发放的「一键三连·MKIII」在 `give` 里带 `item_model="djzc444:sanlian3"`，外观换成87式25毫米双管高射炮。MKIV（`wea_sanlian4`）和航空版（`wea_sanlian_fly`）不挂这个模型，仍是原版弩。

| 资源 | 用途 |
| --- | --- |
| `assets/djzc444/items/sanlian3.json` | 物品模型定义，指向 `djzc444:item/sanlian3` |
| `assets/djzc444/models/item/sanlian3.json` | 213个元素的高炮模型，贴图 `djzc444:item/type87_16px` |
| `assets/djzc444/textures/item/type87_16px.png` | 512×256涂装图集 |

- 模型源文件在 `D:\minecraft\冬战 3D美术资产\87式25毫米高炮\`，Blockbench导出的`x/y/z`多轴写法在导入时已归一成Minecraft的单轴`axis`+`angle`，UV和元素坐标未改。
- `display`保持Blockbench原始导出：只有第一人称、GUI、`head`、`fixed`、`on_shelf`。第三人称和掉落物没有额外缩放，按模型原始尺寸渲染，实际效果不合适再调。

### 9.7 191模拟器资源（`assets/djzc191`）

原191模拟器资源包的`assets/djzc191/`与`assets/minecraft/textures/misc/spyglass_scope.png`已并入赛扬资源包；原191的`pack.mcmeta`、`pack.png`、`README.md`、`DEV_GUIDE.md`不并入，资源包图标仍用冬战`pack.png`，格式声明保持冬战`min_format`/`max_format`均为`[75,0]`。

| 资源 | 数量/位置 | 用途 |
| --- | --- | --- |
| `assets/djzc191/font/gunsmith.json` | 1个字体定义 | 枪匠台蓝图字形与PUA图标字形 |
| `assets/djzc191/items/*.json` | 17个 | `qbz191.json`与`qbu201.json`两个全状态物品模型树（由模型零件与帧模型组合），弹药/弹匣/零件/军刺/刺刀等物品定义 |
| `assets/djzc191/models/**` | 4875个JSON | QBZ-191、QBU-201帧模型与零件、弹匣、弹药、军刺模型；`parts/_base.json`承载各枪系共用的`ground`/`gui`/`fixed`/`head`/`on_shelf`显示变换，帧模型仅保留变化上下文 |
| `assets/djzc191/sounds.json` | 51个声音事件 | `weapon.qbz191.*`、`weapon.qbu201.*`、`weapon.mag.*`、`weapon.qkc191.*`、`ui.gunsmith.*`、`prone.*`、`assembly.*`等，事件ID前缀`djzc191:`，引用`assets/djzc191/sounds/`下6个ogg（`weapon/qbz191/`），播放走`playsound djzc191:weapon....` |
| `assets/djzc191/textures/**` | 35个PNG | 枪械/配件/弹药/军刺贴图与蓝图、瞄准镜遮罩等 |
| `assets/djzc191/lang/*.json` | 4语言各562键 | 物品名、说明、界面、键位提示、死亡消息、成就与字幕；含`djzc191.msg.load`、`djzc191.ui.panel.*`与统一的`djzc555.msg.load` |
| `assets/minecraft/textures/misc/spyglass_scope.png` | 1个PNG | 191望远镜类开镜遮罩（原191资源包同名路径） |

- 资源包路径与冬战原有`assets/djzc444`、`assets/djzc777`、`assets/minecraft`无文件重叠；`sounds.json`的新增事件定义在`assets/djzc191/sounds.json`，不改原版`minecraft`声音映射；原版`spyglass_scope.png`由本包覆盖。
- 191模块的翻译键在资源包四语言`assets/djzc191/lang/`与数据包备用四语言`assets/djzc191/lang/`同名键值逐键一致；数据包备用为257键×4语言，资源包为562键×4语言。`djzc555.msg.load`统一取冬战四语言文案；`djzc191.msg.load`值为「冬季战场-枪械与大气模拟系统加载成功！」。
- 主题包`冬季战场：雪域龙腾`、`冬季战场：极地潜兵`不含`assets/djzc191`，同时启用时191模拟器资源与文本仍由赛扬资源包提供。

## 10. 调用示例

管理员开关 boost。

```mcfunction
function djzc444:option/boost
```

玩家交准备状态，目标得先启用。

```mcfunction
trigger djzc.prepare set 1
```

玩家选地图，同样要 `djzc.map` 已启用。

```mcfunction
trigger djzc.map set 1
```

以玩家身份打开动态成员用书、教程主页。

```mcfunction
function djzc444:dialog/userbook_router
dialog show @s djzc777:tutorial/root
```

开始一局，会动全局状态，只给管理员用。

```mcfunction
function djzc444:game/start
```

把轨迹换成烟雾，再让通用入口跨 tick 飞一次。用完把 `ray_sleep` 清回 `0`，这个分数是持久的。

```mcfunction
function djzc555:raycast/particle/campfire_cosy_smoke
scoreboard players set @s djzc555.ray_sleep 2
execute as @s at @s run function djzc555:raycast/block
scoreboard players set @s djzc555.ray_sleep 0
```

sleep 模式的结果要等若干 tick，后续逻辑写在 `djzc555:raycast/internal/on_result` 里，参数就是本条射线自己的结果副本，别在调用后立刻读 `result`。要跨 tick 取，把 `ray_keep` 设 `1`，结果落在 `results.u<uid>`，用 `internal/consume_result` 取。

## 11. 兼容性与安全注意事项

- 地图切换会留旧键。`data merge storage djzc:map` 只覆盖写进去的键，从 `dz_djzc` 切到 `jc_basic` 后旧图的机场和空中出生点字段还在。
- 一部分坐标仍然硬编码。`game/start` 把 CT/T 传到 `-405 30 -809` / `-397 30 -809`，`end_custom` 和 `load` 用 `-434 41 -709`，`tutorial/end` 也用这两组。它们属于 `dz_djzc` / `jc_basic` 起始区域，加新地图前得迁走。
- `initialize`、开局/结束、boost 配置这些函数副作用很大，开放给外部调用前先把权限和适用场景说清楚。
- `game/start` 会关命令方块输出、关 `mob_griefing`，重置一大堆计分板、BossBar、展示框和启动器状态，别在对局管理之外随手调

## 12. 后续维护清单

- [ ] 把 `game/start`、`end_custom` 的固定坐标迁到地图元数据或 `unique` 函数（`tutorial/start`、`tutorial/end` 的传送坐标仍写死，一并核）
- [ ] 把 `data/minecraft/tags/block/raycast.json` 接进射线检测，或者明确弃用删掉
- [ ] 喷火器命中判定用的是「段位置 + 2.2 格球」，不是真锥形；要更精确得换锥形判定，但每 tick 的实体位置运算会重很多
- [ ] 施法者标签清理靠 `sort=nearest` 找当前 marker，多人挤在一起同时开火有边缘情况
- [ ] 逐项登记跨命名空间函数、Storage 键、实体标签、谓词和地图依赖
- [ ] 在目标 Minecraft 版本里验传送、兵种限制、地图切换和管理菜单权限

### 12.1 不是BUG/已修复的部分
- [x]  `djzc444:damage_half` 的 `set_damage` 负值方向，`lib_boom_marker` 按扣耐久用（看起来很奇怪，但是，这是有用的）。雷枪已改数量机制，不再适用
- [x]  `pack.mcmeta` 声明的数据包格式范围是 `94.1` 到 `101.1`，实际能不能跑还得在目标 Minecraft 版本里验。（其实就是能跑）
- [x] 给管理菜单 `djzc.option=17` 补 OP 校验（启动的管理页面中的所有操作都需要OP权限）
- [x] sleep 模式多条射线并存的结果隔离，marker 副本加 `ray_keep` 分槽，`on_result` 改成带参数的宏调用
- [x] 给需要长期支持的外部调用定稳定性等级和回归用例（这是用于专用地图的项目，一般情况下不会被外部调用）
- [x] 切地图时清 `storage djzc:map` 里没被新图覆盖的旧键（在元数据中添加了机场）
- [x] 高频路径的 Guard Clause 优化：`lib_books`、`time_custom`、`lib_missile_track_do` 改用 `return` 提前终止，省掉重复条件判断；低频的 `game_eula`（60 秒）和 `tutorial/end`（按钮触发）保持原样
- [x] 教程 dialog 的 fallback 与 zh_cn 值逐键对齐；`tutorial_starter` 拆出 body3、`tutorial_c.body2` 与「找不到启动器」文案互换，译文已同步
- [x] `music_af` 从 `djzc444:function/` 迁到 `djzc444:function/game/music_af`，调用方 `type_bzb`、`type_ltjd` 同步改路径
- [x] 启动器高亮去掉多余的 `sort=nearest`（`game_starter_display` / `game_starter_nodisplay`），`@n` 本来就是单个目标
- [x] `djzc.map.jc_basic.exit`「离开靶场」补进四语言，资源包与数据包两侧一致
- [x] 喷火器接入冈格尼尔兵种 `type_ggne`，替代刺雷 `wea_cl`；刺雷与经典兵种 `type_ggne_classic` 留给活动/怀旧，classic 已改调铁甲套装 `suit_ggne_classic`
- [x] 防化装备（FMJ05/FFY03 v3）整合。`armor_cbrn_*` 四件、`lib_chemical_protection*` 去 debuff，头盔按四件套齐不齐在单独面具和一体头罩之间切；v3 模型修 3D 皮肤穿模
- [x] 喷火器落地 `djzc666`。`using_item` 每 tick 触发，0.5 格步进带遮挡，粒子走笔直火柱，伤害 15 点、点燃 3 秒，同队豁免，多人靠 uid 各排各的，音效沿用苦力怕嘶嘶声
- [x] 兵种百科 `wiki_type_ggne` 的武器展示和文案同步为喷火器 / 防化服（含四语种与 dialog fallback）。classic 兵种不单独写对话框，刺雷留在 `wiki_ggne_3` 当历史叙事
- [x] 语言文件补齐 6 个键（`djzc.armor_cbrn_*` 四件、`djzc.flame_thrower` / `.desc`），数据包与资源包两侧一致；`djzc666.msg.load` 改为「复杂逻辑武器系统」
- [x] 雪域龙腾资源包统一使用 FFY03/FMJ05 型号命名；赛扬继续用「防毒面具」简称
- [x] `data/djzc444/dialog/wiki/wiki_type_jzb.json` 引用的 `djzc.heavy_pistol.desc2`、`djzc.heavy_pistol.desc3` 在四语言翻译中缺键，静态校验固定报的8条缺键（2键×4语言）不是BUG，已确认不修，不要补键或删引用
- [x] 时间系统重构：删除 `djzc.time3`，对局时钟与 `#0/#15/#60/#1000/#1040` 常量池统一到 `djzc.time`，占点状态迁到 `djzc.point`，`djzc.time2` 保持常驻秒级时钟；BossBar 标题改为宏动态刷新，占点/启动器动作栏按阵营与编号细分

## 13. Git 提交与更新日志范式

### Git Commit

| 版本名 | 命名格式 | 例 |
| --- | --- | --- |
| 想得出名字就写 | `<版本>[+<主题>+<标记（可选）>] for <MC版本>` | `1.0.6+blockentity hotfix for 1.21.11` |
| 想不出名字，只写日期 | `### <版本>-<日期>-by-<第一作者>/<第N作者> start:<开始日期> end:<结束日期>` | `### 1.0.7 1108-by-CE_PT start:2026/11/05 end:2026/11/07` |

### CHANGELOG

标题层级实测统计（截至 `1.0.7-1126`）：

| 层级 | 用途 | 数量 | 命名范式 | 示例 |
| --- | --- | --- | --- | --- |
| `#` | 全文标题 | 1 | 固定文案 | `# 欢迎加入冬季战场！` |
| `###` | 版本 / 发布线 | 28 | ① 日期制 `<版本>-<MMDD>-by-<作者>`，多作者用 `/` 分隔；② 主题制 `<版本>+<主题> for <MC版本>`；③ 代号制 `<版本>-<代号>[-<阶段>]`；④ 早期有自由标题 | ① `### 1.0.7-1123-by-CE_PT`<br>② `### 1.0.6+alpha_test for 1.21.11`<br>③ `### 1.0.6-【风起扬帆】-正式版`<br>④ `### 1.0.6-beta-test-相关改进` |
| `####` | 版本内的主题分类 | 108 | 主题名，不加编号 | `#### BUG修复`<br>`#### 游戏逻辑优化`<br>`#### 在数据包之外` |
| `#####` | 分类内的子模块 | 3 | 模块名 | `##### 机场补给系统`<br>`##### 雷枪` |

`###` 下面紧跟一行日期，写法是 `start:` 加反引号包住的日期，`|` 分隔，再跟 `end:` 和日期。阶段节点可以用 `alpha_test`、`beta_test`、`release` 顶替 `end`。现行条目统一给日期加反引号，1.0.6 前半段没有。

`####` 分类的高频前几名：`BUG修复`（25）、`游戏逻辑优化`（21）、`在数据包之外`（18）、`待定事项`（4）、`多语言支持`（4，如果对从未多语言的内容进行更新时使用）、`冬战地图修改`（4）、`武器系统改动`（3）、`数据包结构优化`（3）、`冬战数据包化`（3）、`代码整理`（3，简略表述），其余多为一次性主题名。


- 文件名现在叫 `CHANGELOG.md`，README 已经改成引用这个名字，维护时别让两边对不上。
- 更新日志只记录该版本相对上一版本的**实际 diff**：以上一版本的已提交内容为基线，逐项核对本版本相对上一版本的新增、删除与修改；工作区内尚未随版本提交的改动不计入上一版本，没有实际变化的“保持原样”不写条目。
- 版本条目内 `####` 主题顺序固定：`#### 在数据包之外` 写在第一个，`#### BUG修复` 写在最后一个，其余主题排在中间。
- 标题层级和命名范式照上方表格来，新增分类尽量复用高频主题名，别每次现编一个。
- 条目开头用动作词，说清改了什么、结果如何。功能调整写「增加」「移除」「将……改为……」「从……调整为……」，问题修复写原因和具体问题，别只留一句「已优化」「已修复」。
- 每条项目符号记一项能核实的改动。一项改动带多个结果，用缩进子项展开。测试报告、阶段记录、正式版本变更分开写，按主题归类，别照抄 commit 列表。
- 该文件面向玩家，**严禁**滥用Git Commit常用句式和计算机专有名词，也不要过度书写技术细节（如果你是人类，可以不受该条约束）
- 模板，功能调整写 `- 将<对象>从<原行为>调整为<新行为>，<条件或结果>`，问题修复写 `- 修复了<场景>下因<原因>导致的<具体问题>`。结果多、条件绕的时候再补缩进子项。

## 14. djzc.api / Addons Mode

- 总开关：`djzc.option` 假名 `api`；默认 `0`，仅管理员可切换。`debug` 控制示例调试输出，`addon_init` 标记示例 addon 已初始化。
- `api=0`：兼容模式，七个动态对话框固定走核心（`*_core`），忽略 `storage djzc:api` 的路由槽位；注入片段同样只在 `api=1` 生效。
- `api=1`：扩展模式，七个动态对话框入口 `djzc444:dialog/<对话框>_router`（`op_router`、`userbook_router`、`tp_system_router`、`map_selection_router`、`type_choose_router`、`type_manage_router`）及测试假人的 `option/test_tool/dummy/config_router` 按 `storage djzc:api` 路由槽位路由到 addon，缺键、空串或 `djzc999:api/noop` 回退核心。
- `storage djzc:api` 路由槽位：`type_choose_api`、`type_manage_api`、`op_api`、`userbook_api`、`tp_system_api`、`map_selection_api`、`test_dummy_api` 填函数 ID。注入槽位：`op_body_api`、`op_label_api`、`userbook_body_api`、`userbook_label_api`、`tp_system_body_api`、`tp_system_label_api`、`map_selection_body_api`、`map_selection_label_api`、`type_choose_body_api`、`type_choose_label_api`、`type_manage_body_api`、`type_manage_label_api`、`test_dummy_body_api`、`test_dummy_label_api` 追加到对应动态对话框 `body`/`actions` 尾部，`type_choose_status_bar_api` 追加到 `type_choose_dialog` 状态栏尾部。另有191对话框专用槽位 `djzc191_body_api`/`djzc191_label_api`，由`game/lib_api_dialog_fetch`在打开191对话框前复制到`storage djzc191:api_dialog`（`body`/`label`），`api_body`追加到191全部对话框`body`末尾，`api_label`追加到主面板、兵工装配台、QBU-201说明书、键位总览与逐键录入的`actions`末尾。
- 多Addon：`storage djzc:api addons` 是名字列表，各 Addon 片段写在 `addon_slots.<name>.<槽位>`，`addon_registered.<name>` 防重复；`djzc999:api/build` 递归遍历列表（`build_pop` 出队、`build_gather` 宏函数用 `$(name)` 把分槽片段读入 `frag_*`、`build_one` 宏函数再把片段拼进根级聚合槽），每个对话框核心在 `api=1` 时先聚合再复制；数量无固定上限，受命令链与递归深度限制，片段不能含单引号。
- 槽位缺键、空串、`djzc999:api/noop` 都回退核心，禁止直接展开空宏；`djzc999:api/op`、`djzc999:api/userbook`、`djzc999:api/tp_system`、`djzc999:api/map_selection`、`djzc999:api/type_choose`、`djzc999:api/type_manage`、`djzc999:api/test_dummy` 只做宏展开，`djzc999:api/noop` 只 `return 0`。
- 七个动态对话框均为 `*_router` → `*_core` → `*_dialog` 三层：router 只做 trigger 清理、`api` 模式与路由槽位判断；core 准备 Storage、聚合注入片段并调用宏模板；dialog 只负责 `$dialog show`。`djzc444:dialog/op_core`、`userbook_core`、`tp_system_core`、`map_selection_core`、`type_choose_core`、`type_manage_core` 以及测试假人的 `option/test_tool/dummy/config_core` 是核心逻辑，Addon 接管后可自行调用 `*_core` 回退冬战核心。
- 管理用书：状态栏在 debug 后显示「API模式：兼容模式/扩展模式」（兼容绿色、扩展黄色）；动作有「切换到扩展模式」（黄，`function djzc999:initialize`）和「切换到兼容模式」（绿，`scoreboard players set api djzc.option 0`），静态 `djzc444:op` 同步带这些按钮；动作区最下方是「示例Addon设置」按钮（白色加粗并带下划线，`show_dialog` 到 `djzc999:op`）。配置对话框的「开启示例Addon」/「关闭示例Addon」分别调用 `djzc999:enable` / `djzc999:disable`，只改示例Addon在 `addon_slots.djzc999` 的分槽片段，不动 `api` 总开关。
- 示例 addon 命名空间 `djzc999`：`djzc999:load` 注册在 load 标签，加载/重载时广播 `冬季战场-API加载成功`，`debug=1` 时追加 `冬季战场-API示例Addon加载成功`；`djzc999:initialize` 每次执行都设 `api=1`，仅首次（`addon_init` 不为 `1`）才调用 `djzc999:enable` 开启示例Addon，并设 `debug=1`、`addon_init=1`、弹出 `djzc999:api_tutorial`；已初始化后再次切换扩展模式不会自动启用示例Addon或弹教程；`enable` 把名字 `djzc999` 注册进 `addons`（`addon_registered.djzc999` 防重复），写 `type_choose_api=djzc999:type_choose_api_handler`，向 `addon_slots.djzc999` 的全部 `<dialog>_body_api` 分槽写示例文本、全部 `<dialog>_label_api` 分槽写示例按钮（label/tooltip，点击跳转 `djzc999:api_tutorial`）、`type_choose_status_bar_api` 写状态栏示例文本、`djzc191_body_api`/`djzc191_label_api` 写191对话框示例文本与示例按钮，并调用 `djzc999:api/build` 刷新聚合；`disable` 将 `type_choose_api` 恢复为 `djzc999:api/noop` 并移除 `addon_slots.djzc999` 后重建；`djzc999:type_choose_api_handler` 提示后调用 `djzc444:dialog/type_choose_core` 显示带「示例按钮」和「示例文本」的兵种选择对话框。`djzc999:api_tutorial` 对话框按当前架构介绍三层结构、七个路由槽位、注入槽位与聚合规则，并明确提示详见开发文档第14节；三个按钮分别执行 `function djzc999:disable`、`dialog clear @s` 和跳转 `djzc444:userbook`。
- 启用：`function djzc999:initialize`（内部先设 `api=1`）或在管理用书点「切换到扩展模式」；关闭：`scoreboard players set api djzc.option 0` 或在管理用书点「切换到兼容模式」。
- 多 addon 共享 `djzc:api`，各自用唯一 name 向 `addons` 注册并写 `addon_slots.<name>.*`，冲突自行协调，官组不兜底。
- 生命周期函数标签：`#djzc999:on_game_start`、`#djzc999:on_game_end`、`#djzc999:on_class_change`、`#djzc999:on_second` 分别由 `game/start` 末尾、`game/end_custom` 末尾、各兵种函数 `type/type_*` 末尾（`@s` 为该玩家或换兵种的测试假人）与 `second` 末尾调用；Addon 在 `data/djzc999/tags/function/on_*.json` 的 `values` 里登记钩子函数即可，`on_class_change` 需自行用 `@s[type=minecraft:player]` 过滤测试假人。
- 内置常驻Addon `djzc191`：191模拟器是冬战本体的一部分，由 `djzc444:load` 与 `djzc444:initialize` 调 `djzc191:game/lib_api_register` 自动注册，不提供开关；注册写入 `addons`（`djzc191` 排在已注册其他Addon前）、`addon_registered.djzc191`、`addon_slots.djzc191.test_dummy_label_api`（测试假人控制台按钮区9个191按钮，复用 `djzc191.ui.panel.*` 语言键）和七个路由槽位（缺键、空串或 `djzc999:api/noop` 时填 `djzc191:game/lib_api_route_<对话框>`，七个处理器只调对应 `*_core`/`config_core` 透传；第三方Addon改写槽位后可覆盖，重载时注册不会覆盖回去）。`djzc191` 全部对话框通过 `game/lib_api_dialog_fetch` 读取 `djzc191_body_api`/`djzc191_label_api`，`api=1` 时把聚合片段追加到各对话框 `body` 与多按钮面板 `actions` 尾部；兼容模式 `api=0` 下注入与路由不生效，生命周期钩子照常工作。
- 191生命周期钩子：`djzc191:game/lib_api_on_game_start`、`lib_api_on_game_end` 调 `lib_api_cleanup_world`，静默清除三世界在飞弹头（`tag=djzc191.bullet` 的 marker）、让卧姿玩家静默退出（`lib_api_prone_reset`）并清理卧姿载体/压顶实体（`djzc191.prone_veh`/`djzc191.prone_cap`）、清除左键交互实体（`djzc191.ie_lc`）；`lib_api_on_class_change` 仅对玩家生效，卧姿时静默退出并清理本人左键交互实体，并在 `storage djzc:api addons` 存在且 `djzc.type` 假玩家 `人手一把191` 为 `1`（兵种管理系统「人手一把191」复选框）时调用 `djzc191:weapon/qbz191_kit` 追加一套QBZ-191全套，测试假人换兵种时直接返回。
- 单行版兼容：191单行版v71的 `data/djzc191` 含同一批 `lib_api_*` 函数，并在包内自带 `data/djzc999/tags/function/on_game_start.json`、`on_game_end.json`、`on_class_change.json` 三个钩子标签与 `data/djzc444/predicate/is_fall_flying.json` 兼容谓词；`djzc191:load` 末尾检测到 `storage djzc:api addons` 时调用 `lib_api_register`。作为数据包放进未整合191的冬战存档时，函数标签与冬战同名标签合并，可作为Addon接入并自注册，独立游玩时自动跳过；兼容谓词保证 `djzc555` 躺平姿态分部位判定在独立加载时可用，与冬战同名文件逐字节一致。


## 15. 191模拟器模块（`djzc191` / `djzc555`）

- **模块定位与版本**：191模拟器单行版v71源码整合进冬战1.0.7.2，整合版可见名称统一为「191模拟器」，始终启用、无运行期开关。保留191单行版全部玩法：QBZ-191、QBU-201、配件、兵工装配、弹道遥测、枪匠台、键位面板与说明书。对单行版源码的整合差异只有：`djzc191:load`加载提示改为冬战同款单条tellraw、从191加载提示与三个枪匠台创造工具栏中移除对比靶/百米靶场按钮、将191模拟器主面板改为动态宏`dialog/panel_core`/`panel_dialog`并新增管理用书入口、为191全部对话框接入djzcAPI的`djzc191_body_api`/`djzc191_label_api`注入、`djzc555`射线库升级为超集合并版、数据包备用语言补齐四语言并统一`djzc555.msg.load`文案；单行版`djzc191:load`末尾的`storage djzc:api addons`检测注册在整合版改由`djzc444:load`与`djzc444:initialize`调用`game/lib_api_register`（`data/djzc999`钩子标签由冬战侧与单行版各带一份同名文件，函数标签自动合并）。191单行版v71在191仓库另行维护；两侧同步点为`data/djzc191`与`data/djzc555`。

- **结构与文案规范**：191模块函数按冬战惯例组织：顶层只保留`load`/`tick`，玩家调度在`player/`，发放入口在`weapon/`并按物品命名（`qbz191_kit`、`qbu201`、`qbz191_mag`、`qbu201_mag`、`ammo_58`、`ammo_127`、`ballistic_armor`、`ballistic_armor_special`、`qkc191`），函数对话框统一归并到`dialog/`并按冬战`*_router`/`*_core`/`*_dialog`三层命名（两套键位总览与六个枪匠台对话框已收敛为共用宏模板`dialog/keybind_weapon_dialog`、`dialog/gunsmith_weapon_dialog`加按枪种与视图注入差异的`dialog/keybind_build*`、`dialog/gunsmith_build_*`/`dialog/gunsmith_frag_*`，原`keybind_191_dialog`/`keybind_201_dialog`与六个枪匠台对话框ID保留为薄入口，trigger编号、计分板与`storage djzc191:ui`/`q201_ui`键名不变；统一状态栏模板`lib_weapon_hud_macro`与各枪段组装宏归入`game/`），其余逻辑以`game/lib_<领域>_<名称>.mcfunction`平铺（`anim`→`animation`、`mag`→`magazine`、`attach`→`attachment`，`trigger`下`asm`→`assembly`、`bayo`→`bayonet`、`kb`→`keybind`、`util`→`utility`）；不保留旧顶层函数ID转发。整合版可见文本与代码注释统一为「191模拟器」（英文`191 Simulator`），中文文案去除中英文数字间空格，语言文件统一TAB缩进与尾换行，函数fallback与资源包`zh_cn`对齐，游戏内说明书物理描述按当前1格=1m与1976 ISA 42段实现更正；单行版v71同源同步本次规范（中文文案191模拟器、英文文案191Simulation、中文文档品牌191模拟器）。
- **武器注册表驱动引擎**：`game/lib_weapon_registry`写入`storage djzc191:reg`：顶层`order`为遍历顺序列表（当前`["qbu201","qbz191"]`），`wpn.<id>`条目除弹道、判别字段（`gun_flag`/`mag_flag`/`ammo_flag`）、弹匣参数（`mag_size`/`cal_id`/`mag_model`）、键位默认掩码与分派上下文`context`外，还带`ammo_objective`（弹药计分板）、`nomag_on`/`nomag_off`（无弹匣开关钩子）、`detach_fn`/`detach_sound`/`detach_key`/`detach_fb`（拔匣处理）与`no_mag_key`/`no_mag_fb`（无备用弹匣提示）、`hud_title`（状态栏标题）、`gs_router`（键位返回枪匠台入口）。`lib_weapon_each`（宏，参数`handler`）把`reg.order`拷入`storage djzc191:weapon_iter`（`queue`/`id`/`handler`/`cur`），`lib_weapon_each_pop`逐项把`reg wpn.<id>`拷入`cur`后以`with storage djzc191:weapon_iter cur`调`game/<handler>`，出队递归到`queue`为空；新增武器只追加`wpn.<id>`并把`id`加进`order`，无需改引擎文件。`lib_weapon_resolve_hand`改调`lib_weapon_each {handler:"lib_weapon_resolve"}`让每把枪按`context`主手优先、副手兜底写`slot`/`nbt_path`/`id`（无枪时先清三键）；`lib_weapon_tick`每tick清`cur.id`后经`lib_weapon_pick_main`、`lib_weapon_pick_off`把主/副手命中枪写入`storage djzc191:cur`，再由`lib_weapon_dispatch`按`reg wpn.$(id)`守卫调`lib_weapon_$(id)_tick`；`lib_keybind_back_to_gunsmith`按`kb_ui def.gs_router`宏分派枪匠台入口，不再按枪种写死分支；键位改由`lib_keybind_resolve_gun`调`lib_weapon_each {handler:"lib_keybind_pick"}`写`storage djzc191:kb_ui`的`slot`/`nbt_path`/`def`；`lib_magazine_scan`的注册表守卫改为按`$(id)`/`$(gun_flag)`/`$(mag_flag)`/`$(mag_size)`展开的宏行。
- **统一换弹与拔匣宏**：`lib_magazine_begin_reload_macro`（`with storage djzc191:reg wpn.<id>`）负责换弹前置：非创造先`lib_magazine_scan`，读`$(context)`的`no_mag:1b`得`#cur_nomag`，无备用弹匣且枪上有弹匣时调`$(detach_fn)`并`return`，无备用弹匣且枪上无弹匣时播空仓音效、置`@s djzc191.warn_cd 50`、提示`$(no_mag_key)`并置`#rl_denied=1`后`return`，其余置`#rl_ready=1`；`lib_animation_start_reload`与`lib_qbu201_start_reload`改为调该宏的薄封装（191在`#rl_denied=1`时授予`djzc191:dry_click`）。`lib_magazine_finish_reload_macro`负责换弹落定：创造直接把`$(ammo_objective)`补满到`$(mag_size)`并调`$(nomag_off)`后返回；生存重新扫描弹匣，无可用弹匣则置`warn_cd=50`、提示`djzc191.hud.reload_aborted`并返回；枪上无弹匣时消耗备用弹匣、以`#mag_best_rem`写弹药并调`$(nomag_off)`；否则按余弹写`djzc191:mag`的`old_ammo`/`old_dmg`/`cal_id`调`lib_magazine_swap_partial`并同步弹药；`lib_magazine_commit_reload`与`lib_qbu201_finish_reload`改为薄封装。`lib_magazine_detach_macro`负责拔匣：先`lib_weapon_resolve_hand`，按`$(ammo_objective)`/`$(mag_size)`算旧弹余量写入`djzc191:mag`并调`lib_magazine_give_detached`返还弹匣，弹药计分板清零后`$(nomag_on) with storage $(context)`，播`$(detach_sound)`、设`warn_cd=45`、提示`$(detach_key)`并授予`djzc191:put_it_back`；`lib_magazine_detach_191`与`lib_magazine_detach_201`改为调该宏。191的无弹匣同步由`lib_magazine_nomag_on_macro`/`lib_magazine_nomag_off_macro`（`with storage $(context)`取`$(slot)`/`$(nbt_path)`）逐键写`storage djzc191:qbz_nm_args`的`slot`/`nbt_path`/`nm_byte`（1或0）/`nm_bool`（`"true"`或`"false"`），再调`lib_magazine_sync_qbz_nomag_macro with storage djzc191:qbz_nm_args`写`custom_data.no_mag`与`custom_model_data.flags[4]`；201继续走`lib_qbu201_set_nomag_on`/`lib_qbu201_set_nomag_off`的item modify路径。原`lib_magazine_clear_qbz_nomag`已删除。
- **统一状态栏模板**：`lib_weapon_hud_macro`（`with storage djzc191:hud`）是两枪共用的动作栏模板`["",$(hud_title),{"text":"  ","color":"dark_gray"},$(hud_ammo),{"text":"  ·  ","color":"dark_gray"},$(hud_mode),{"text":"  ·  ","color":"dark_gray"},$(hud_zero),$(hud_hint)]`，标题与弹药之间固定两空格`dark_gray`分隔，`hud_title`本身不带尾随空格（qbz191取翻译组件、qbu201为`{text:"QBU-201",...}`）；`lib_weapon_qbz191_tick`与`lib_weapon_qbu201_tick`直接组装`djzc191:hud`五段后调模板（191创造弹药段为`{text:"∞",color:"aqua"}`、低弹提示为深灰三空格加换弹键位；201低弹提示无前导空格，`hud_mode`由`lib_qbu201_hud_sf_macro`/`lib_qbu201_hud_aim_rail_macro`/`lib_qbu201_hud_aim_scope_macro`组装，`lib_qbu201_format_zero_hud`写`hud_zero`，瞄准提示键位取`hud.ext201_comp`）。原`dialog/show_hud_macro`/`show_hud_low_macro`/`show_hud_creative_macro`与`lib_qbu201_hud_creative`/`survival`/`survival_low`/`rail_creative`/`rail_survival`/`scope_creative`/`scope_survival`已删除。`hud_hint`另承载上膛/退膛按钮与低弹换弹提示（见下条）。
- **上膛/未上膛状态**：两枪物品`custom_data`新增`chambered:0b/1b`（`1`=已上膛，字段缺省视为未上膛），新发放的枪（`weapon/qbz191_kit`、`weapon/qbu201`、`lib_assembly_craft_191_grant`/`201_grant`与村民`lib_combat_add_weaponsmith_guns`）默认`chambered:0b`，191初发模型`flags:[false,false,false,false,false,true]`（`flags[5]`=未上膛）、201为8位`flags`末位`true`。191的`custom_model_data.flags`扩为6位：`flags[0..3]`配件、`flags[4]`无弹匣、`flags[5]`未上膛，由`lib_magazine_chamber_on_macro`/`off_macro`（`with storage djzc191:hand`）逐键写`storage djzc191:qbz_ch_args`（`slot`/`nbt_path`/`ch_byte`/`ch_bool`）后经`lib_magazine_sync_qbz_chamber_macro`写`custom_data.chambered`并重建6位`flags`，`lib_magazine_sync_qbz_nomag_macro`重建`flags`时保留`flags[5]`。201的`lib_qbu201_sync_current_hand`重建8位`flags`（第8位=未上膛），写入由`lib_qbu201_set_chambered_on`/`off`的`item modify`物品修饰器`q201_chamber_on`/`q201_chamber_off`（`set_custom_data {chambered:1b}`/`{chambered:0b}`）加`sync_current_hand`完成。弹药显示口径：弹药=弹匣余弹+膛内1发，计分板`djzc191.ammo`/`djzc191.q201_ammo`仍存弹匣余弹，HUD改用每tick计算的`djzc191.ammo_disp`/`djzc191.q201_ammo_disp`（`chambered`时+1），低弹阈值按显示值判断（191≤8、201≤1）；未上膛时HUD弹药数字颜色改`gray`（未激活态），已上膛/正常`gold`，创造`∞`仍`aqua`，低弹`red`在`gray`之后覆盖。交互入口：动作栏不放置操作，上膛/退膛合并为枪匠台下方状态行（191为后坐/归零/刺刀库存行、201为归零/余弹行）末尾的可点击布尔开关，核心计算`ch_key`/`ch_fb`/`ch_col`（已上膛绿`djzc191.ui.chambered`、未上膛金`djzc191.ui.unchambered`），点击在已上膛时退膛、未上膛时上膛：QBZ-191枪匠台（`gunsmith_dialog`/`gunsmith_creative_dialog`）开关触发新增trigger`djzc191_chamber`的`1`（切换，`player/tick`每tick enable），`lib_trigger_chamber`解析持握后经`lib_animation_toggle_chamber_macro`按`chambered`调191上膛/退膛并立即重开`gunsmith_router`刷新：枪匠台触发（`ch_auto=0`）时上膛在`lib_animation_start_chamber`内点击即写`chambered=1b`并扣1发提示、退膛在`lib_animation_start_unchamber`内点击即写未上膛，随后的拉栓/退膛动画结束只收尾（不再弹对话框）；QBU-201枪匠台四个对话（`qbu201_gunsmith_dialog`/`qbu201_gunsmith_creative_dialog`/`qbu201_gunsmith_zm_dialog`/`qbu201_gunsmith_creative_zm_dialog`）开关触发`djzc191_q201_ui`的`25`，经`lib_qbu201_hand_op`调`toggle_chamber_hand`按`chambered`调`start_chamber_hand`/`start_unchamber_hand`后立即重开`qbu201_gunsmith_router`刷新：上膛由开关触发时置`ch_ui=1`，`lib_qbu201_start_chamber_hand`内点击即写已上膛并扣1发提示、`lib_qbu201_finish_bolt`落定只清标记；退膛在`lib_qbu201_start_unchamber_hand`内点击即写未上膛，`lib_qbu201_finish_unchamber`落定只上保险空击发提示、不再弹对话框。上膛只绑定在各模式真正的开火入口（键位方案未改）：191的`ctrl_mode:0b`/`2b`左键开火经`lib_animation_on_left_click`→`lib_animation_on_left_fire`→`lib_animation_fire_single_round`，`ctrl_mode:1b`经典模式右键连射经`lib_animation_on_fire_hold`→`lib_animation_on_fire_hold_macro`→`lib_animation_fire_single_round`，201左键与镜内击发键经`lib_qbu201_fire`→`lib_qbu201_fire_hand`，未上膛时均由各开火链先拉栓上膛（201已移除上膛对开镜状态的拦截）。191：`djzc191.state`新增`9`（上膛：`lib_animation_start_chamber`/`lib_animation_tick_chamber`/`lib_animation_finish_chamber`，`lib_animation_tick_chamber`使用`frame/chamber_01..09`共9帧（仅枪栓沿导轨位移、枪身不旋转：帧1=挂机位`parts/bolt_dz_088`、逐帧向前复进归位、帧9=原位`parts/bolt`，帧1`bolt_release`音效），`ch_auto=1`（`lib_animation_fire_single_round`置位的开火键上膛）在`lib_animation_finish_chamber`落定写`chambered=1b`并生存扣`ammo`1发、提示`djzc191.hud.chambered`并清`burst_rem`/`ie_auto`（不再无条件自动续射：点按开火键上膛后需再按才击发，按住开火键时上膛完成由原开火链自然接续开火），`ch_auto=0`（枪匠台开关）在`lib_animation_start_chamber`点击即写`chambered=1b`并生存扣`ammo`1发、提示`djzc191.hud.chambered`、清`burst_rem`/`ie_auto`，落定只收尾）与`10`（退膛：`lib_animation_start_unchamber`校验后点击即写未上膛并置`state=10`，`lib_animation_tick_unchamber`共39帧四段式退膛动画：帧1..12拔弹匣复用`frame/reload_01..12`（帧6拔匣音效、帧12调`lib_animation_unchamber_mag_out`把膛内那发一律经`lib_magazine_give_one_58`退成1发弹药物品且弹匣余弹不变，先按卸匣前`no_mag`状态记`ch_mag`再由`lib_magazine_nomag_on_macro`卸下弹匣）、帧13..21拉栓又归位`frame/unchamber_bolt_01..09`（枪身保持`reload_12`持枪姿态、仅枪栓沿导轨后拉至挂机位再推回原位）、帧22空放定格并播`dry_fire`、帧23..32插弹匣复用`frame/reload_17..26`（帧29插匣音效并调`lib_animation_unchamber_mag_in`在`ch_mag=1`时经`lib_magazine_nomag_off_macro`把卸下的弹匣插回并清`ch_mag`，原先无弹匣的不插）、帧33..38收枪回 idle `frame/unchamber_ret_01..06`（逐部件把`reload_26`姿态按smoothstep插值到`frame/idle`，末帧与 idle 完全一致）、帧39调`lib_animation_finish_unchamber`落定：`item modify firemode/safe`回保险0档、`djzc191.firemode=0`、切`frame/idle`、提示`djzc191.hud.unchambered`）；保险开启（`firemode:0b`）时上膛/退膛均被拒并提示`djzc191.hud.safety_locked`。201：拉栓复用`q201_bolt`32帧与`djzc191.ch_act`（`0`=击发后/展开枪托拉栓上膛，`1`=手动上膛，`2`=退膛）区分：`lib_qbu201_start_chamber_hand`（状态栏上膛或未上膛时开火键`lib_qbu201_fire_hand`触发，只上膛不自动接发；保险、已上膛、枪托折叠、无弹匣、空弹匣分别拦截）与`lib_qbu201_start_unchamber_hand`（保险、未上膛、枪托折叠拦截）；`lib_qbu201_tick_bolt`在`q201_bolt`归0时调`lib_qbu201_finish_bolt`：`ch_act=1`手动上膛时生存从弹匣取1发（`lib_qbu201_bolt_feed`）上膛、空弹匣保持未上膛、创造模式∞弹只写已上膛，`ch_act=0`只退壳保持未上膛；退膛（`lib_qbu201_start_unchamber_hand`）校验后点击即写未上膛并复用换弹帧`q201_rel`1..44并以`ch_act=2`区分：`lib_qbu201_tick_reload`帧8调`lib_qbu201_unchamber_mag_out`（膛内那发一律经`lib_magazine_give_one_127`退成1发弹药物品且弹匣余弹不变，有弹匣时经`lib_qbu201_set_nomag_on`卸下弹匣并置`ch_mag=1`），帧29调`lib_qbu201_unchamber_mag_in`（在`ch_mag=1`时经`lib_qbu201_set_nomag_off`把卸下的弹匣插回并清`ch_mag`，原先无弹匣的不插），帧44调`lib_qbu201_finish_unchamber`（`item modify q201_safety_on`回保险位并同步、空击发、提示`djzc191.hud.unchambered`、清`ch_act`）。开火链：两枪无弹匣拦截统一改为未上膛时拦截、已上膛允许击发膛内最后1发（创造模式同样拦截）；191击发由弹匣自动续弹（`ammo-1`），弹匣打空写未上膛进入空仓挂机；201生存击发写未上膛并自动播`q201_bolt`拉栓动画退壳，`lib_qbu201_finish_bolt`仅在`ch_act=1`（手动上膛）时从弹匣取1发（`lib_qbu201_bolt_feed`）上膛，`ch_act=0`（击发后自动拉栓、展开枪托自动拉栓）只退壳并保持未上膛，需手动上膛后才能再击发，`q201_ammo`扣弹仅在手动上膛落定时执行；未上膛时按开火键（左键/镜内击发键）先拉栓上膛（201在`lib_qbu201_fire_hand`调`lib_qbu201_start_chamber_hand`后`return`，上膛不自动接发）。191未上膛时按当前模式的开火键先上膛，不再无条件自动续射（点按后需再按开火键；按住开火键时上膛完成即接续开火）。换弹动画只到装匣：191`lib_animation_tick_reload`改为`reload_01..27`共27帧，第27帧调`lib_magazine_commit_reload`、第28帧回`state=0`与`frame/idle`；201`lib_qbu201_tick_reload`改为`rel_01..rel_44`，移除第33/36/40/44帧拉栓音效与`rel_45..50`帧，第44帧调`lib_qbu201_finish_reload`、第45帧归0；换弹落定不改`chambered`（已上膛枪换弹保持已上膛）。`lib_qbu201_toggle_stock_hand`展开枪托时仅当`q201_unbolted=1`才自动播放拉栓退壳（`ch_act=0`），结束时保持未上膛，未挡栓时不再反复拉栓。`lib_animation_on_death`复位`ch_auto`/`ch_act`/`ch_ui`/`ch_mag`，`player/init`初始化`ammo_disp=30`、`q201_ammo_disp=5`、`ch_auto=0`、`ch_act=0`、`ch_ui=0`、`ch_mag=0`。新增语言键`djzc191.ui.chambered`/`djzc191.ui.unchambered`/`djzc191.ui.chamber_toggle.hover`（枪匠台膛内布尔开关）与`djzc191.hud.safety_locked`/`djzc191.hud.chambered`/`djzc191.hud.unchambered`（引擎提示，资源包与数据包备用四语言同步）。资源包：191新模型`frames/bolt/idle_open`、`frames/bolt/aim_hold_open`、`frames/bolt_sc/aim_hold_open`（`parent`改`parts/bolt_dz_088`枪栓后拉）与201新模型`frames/bolt/idle_open`（`parent`为`parts/bolt_rot_65`开栓静态位）；`items/qbz191.json`枪栓层`fallback`（idle）与`aim_hold`分支包`custom_model_data`条件`index:5`切未上膛模型，`items/qbu201.json`三处枪栓层`fallback`包条件`index:7`切未上膛模型。
- **触发器与开关宏化**：配件触发器改由`lib_trigger_attachment`（宏，参数`objective`/`handler`）分发：先把`@s $(objective)`触发值快照到`@s djzc191.tmp`并清零、重新enable，调`lib_weapon_resolve_hand`后以`with storage djzc191:hand`调`$(handler)`；`player/tick`的`djzc191_apply`/`gas`/`zero`/`bayo`/`supp`/`grip`/`scope`统一走该宏（对应`lib_attachment_apply_macro`/`cycle_gas_macro`/`cycle_zero_macro`/`toggle_bayo_macro`/`toggle_supp_macro`/`toggle_grip_macro`/`toggle_scope_macro`），`lib_attachment_toggle_macro`收拢握把/消音器/瞄准镜开关逻辑（参数存`djzc191:hand toggle`：`slot`/`flag`/`mod`/`short`/`txt_on`/`txt_off`），原`lib_trigger_apply`/`bayonet`/`gas`/`grip`/`scope`/`supp`/`zero`已删除。QBU-201操作改由`lib_qbu201_hand_op`（宏，参数`handler`）解析持握后以`with storage djzc191:q201_hand`调`lib_qbu201_$(handler)`，`lib_trigger_q201_ui`的1/21/22/23/24与`lib_qbu201_ui_cycle_zero`同步改调用；`lib_qbu201_toggle_flag_macro`（参数`djzc191:q201_ui toggle`：`slot`/`flag`/`modifier_on`/`modifier_off`/`sound_on`/`pitch_on`/`sound_off`/`pitch_off`）统一两脚架、枪托、快慢机等单布尔切换并存切换前状态`#tog_cur djzc191.tmp`，`lib_qbu201_hand_op`与`lib_qbu201_feedback_macro`为薄入口，参数经`storage djzc191:macro`中转给通用宏`game/lib_weapon_hand_op_macro`/`game/lib_weapon_feedback_macro`，后者按`$(context)`分派操作或写目标存储的`feedback_text`/`feedback_key`/`feedback_color`，`lib_qbu201_set_safety_macro`按`#q201_new_sf`应用快慢机并同步；原`lib_qbu201_toggle_bipod`/`safety`/`scope`/`stock`/`zoom`、`lib_qbu201_set_safety_0`/`set_safety_1`与`lib_qbu201_cycle_zero`已删除。
- **护甲与穿深槽位宏化**：`game/lib_combat_bp_slot`（宏，参数`slot`/`piece`/`out`）按槽位算材质兜底与防弹附魔等级写入`$(out)`，`lib_combat_apply_gunshot`对头/胸/腿/脚各调一次；`lib_combat_tick_armor_adv_slot`（`slot`）按槽位授予`craft_ballistic_1`～`7`，`lib_combat_tick_armor_adv`逐槽调四次；`lib_combat_tick_armor_weight_slot`（`slot`/`piece`/`weight`）按槽位计配重，`lib_combat_tick_armor_weight`以头54/胸87/腿65/脚44逐槽调四次；贯穿减速由`lib_ballistics_apply_pen_loop`按`b_cal`取84%（5.8mm）或94%（12.7mm）逐格衰减并在`lib_ballistics_tick_bullet_ray`贯穿格数≥1时调用，原`lib_ballistics_pen_atten_58`/`pen_atten_127`已删除。
- **入口**：
  - 管理用书顶部「兵种管理系统 | 测试假人控制台」同一行新增「191模拟器」链接（静态`data/djzc444/dialog/op.json`与动态`data/djzc444/function/dialog/op_dialog.mcfunction`两处同步），`run_command`调用`function djzc191:dialog/panel_core`打开动态主面板；原动作区「191模拟器」按钮移除。主面板正文提示通过`with`注入`djzc.dialog.test_dummy.title`，点击标题执行`execute if data storage djzc:api addons run trigger djzc.option set 20`跳转测试假人控制台。
  - 主面板的10个按钮（`dialog/panel_dialog`，支持`djzc191_body_api`/`djzc191_label_api`注入）：获取QBZ-191全套（`function djzc191:weapon/qbz191_kit`）、获取QBU-201（`function djzc191:weapon/qbu201`）、获取弹匣（`function djzc191:weapon/qbz191_mag`）、获取弹药（`function djzc191:weapon/ammo_58`）、获取防弹全甲（`function djzc191:weapon/ballistic_armor`）、兵工装配（`trigger djzc191_asm set 1`）、操作说明书（`trigger djzc191_manual set 1`）、弹道遥测（`trigger djzc191_telemetry set 1`）、清除在场弹头（`function djzc191:game/lib_combat_clear_bullets`）、返回管理用书（`function djzc444:dialog/op_router`）。
  - 191模块原有玩家输入（`djzc191_*`trigger目标、自定义键位、枪匠台、军械装配、键位/说明书）仍由`djzc191:player/tick`每tick启用与分发，接口不变；原加载提示的点击按钮已取消，功能改由管理用书「191模拟器」面板提供。
  - 调试工具：整合版以冬战测试假人为主；191的`game/lib_combat_spawn_test_dummies`与`game/lib_combat_spawn_range_targets`函数、`trigger djzc191_util`的3/4分支保留，但加载提示与枪匠台创造工具栏不再提供入口。
- **djzcAPI接入**：191模拟器作为本体常驻Addon接入冬季战场API，`djzc444:load`与`djzc444:initialize`在初始化后调用`game/lib_api_register`写入`storage djzc:api`（`addons`、`addon_registered.djzc191`、`addon_slots.djzc191.test_dummy_label_api`、七个默认透传路由槽位）。扩展模式（`api=1`）下测试假人控制台按钮区追加191按钮组（复用`djzc191.ui.panel.*`的9个按钮：获取QBZ-191全套、获取QBU-201、获取弹匣、获取弹药、获取防弹全甲、兵工装配、操作说明书、弹道遥测、清除在场弹头），七个动态对话框路由槽位默认指向`game/lib_api_route_<对话框>`透传处理器（各自只调对应冬战核心，第三方Addon写入自己的函数ID后保留不被重载覆盖）。生命周期钩子经`data/djzc999/tags/function/on_game_start.json`、`on_game_end.json`、`on_class_change.json`登记：开局与结束静默清除三世界在飞弹头（`djzc191.bullet`）、让卧姿玩家静默退出并回收卧姿载体/压顶实体（`djzc191.prone_veh`/`djzc191.prone_cap`）、清除左键交互实体（`djzc191.ie_lc`）；换兵种仅对玩家生效，复位卧姿并清理本人左键交互实体，测试假人换兵种不受影响；兵种管理系统新增的「人手一把191」复选框把开关写入`djzc.type`假玩家`人手一把191`（默认关闭、存档持久化、初始化复位为0、预设与兵种列表重置不影响），`on_class_change`钩子在兵种装备发完后读取该开关为`1`时调用`djzc191:weapon/qbz191_kit`追加一套QBZ-191全套（含QKC-191军刺、4个满弹弹匣与64发5.8mm步枪弹），只对玩家生效。djzc999示例Addon开启后，191主面板、兵工装配台、QBZ-191/QBU-201枪匠台、QBZ-191/QBU-201说明书、键位总览与逐键录入的正文与多按钮面板动作区会追加示例文本/示例按钮（通过新增的`djzc191_body_api`/`djzc191_label_api`聚合槽位与`game/lib_api_dialog_fetch`实现）；管理用书顶部的191模拟器链接保持硬编码不受API模式影响；191单行版v71同步同一批`lib_api_*`函数并自带`data/djzc999/tags/function/on_game_start.json`、`on_game_end.json`、`on_class_change.json`，`djzc191:load`末尾检测到`storage djzc:api addons`时调用`lib_api_register`，路由透传函数指向`djzc444`核心（单行版静态校验收录为外部引用）。
- **对局中战时限制（gameflow=1）**：`djzc191:tick`每tick在检测到`storage djzc:api addons`存在时读取`game djzc.gameflow`，等于`1`则把虚拟标记`#djzc_in_game djzc191.tmp`置`1`（单行版无冬战计分板时跳过检测，标记恒为`0`）；对局进行中自动关闭非战斗功能：玩家trigger`djzc191_util`（1-7全部创造测试工具）、`djzc191_asm`（1/2/3兵工装配）、`djzc191_telemetry`（遥测开关，同时`game/lib_ballistics_report_telemetry`停止播报）、持191组件右键锻造台的`game/lib_assembly_on_smithing_use`入口，以及`game/lib_combat_tick_villager_trades`的村民191交易周期注入（已有货架保留）；拦截时清空对应trigger并在聊天栏提示`djzc191.msg.combat_denied`（「系统拒绝了你的要求，因为敌人已经打到家门口了」，四语言同步）。不主动关闭已打开的对话框；枪匠台、键位面板、操作说明书、管理用书「191模拟器」面板与测试假人控制台191按钮组里直接调用`weapon/qbz191_kit*`与`lib_combat_clear_bullets`的发放/清弹按钮不受影响（面板内兵工装配、弹道遥测按钮走trigger同样被拦截）；`gameflow`回到`0`后自动恢复。统一拦截提示函数为`game/lib_combat_wartime_deny`。
- **与冬战测试假人的交互**：191枪械命中`minecraft:mannequin`假人走191`game/lib_combat_apply_gunshot`→`damage ... djzc191:gunshot by @a[tag=djzc191.shooter]`，冬战假人的`health_tick`每tick比对Health自动播报受击（动作栏实际伤害/剩余HP与头顶血量），击杀时触发隐藏成就`djzc444:tool/dummy_killed`→`killed_credit`记录击杀者并调`djzc444:score/kill_normal`（对局中+100分）与`report_death`阵亡播报；未改动冬战假人代码与191伤害分发。`djzc191:gunshot`带`bypasses_cooldown`标签绕过受击无敌帧，连续命中逐发结算。191伤害按191规则结算（无视原版护甲与保护类附魔减伤，仅按防弹等级计算减伤；防弹等级见下条「原版盔甲防弹等级兜底」）。
- **191弹头激活原版标靶**：`game/lib_combat_on_hit_block`在命中方块为`minecraft:target`时调用`game/lib_combat_target_block_hit`，读取`storage djzc555:raycast result`的命中点`x/y/z`（0.4m步进采样点）模拟1.21.11原版`TargetBlock`：强度按原版公式`power=max(1,floor(15×clamp((0.5-dist)/0.5,0,1)))`计算，`dist`取命中点相对方块中心在两个轴上的最大偏移，命中面法线轴取子弹速度`b_vx/b_vy/b_vz`绝对值最大轴；强度写入`storage djzc191:target_block power`，由`game/lib_combat_target_block_apply`执行`setblock ~ ~ ~ minecraft:target[power=N]`，并在标靶方块坐标（`positioned ... align xyz`）生成带`djzc191.target_active`标签的marker、把计分板`djzc191.target_t`设`8`（对应原版非箭弹射物8tick的`scheduleTick`）；激活期间再次命中按原版`hasScheduledTick`规则忽略。`djzc191:tick`在`game/lib_ballistics_tick_all`前调用`game/lib_combat_tick_target_block`每tick递减`djzc191.target_t`，归零时若该位置仍为标靶则`setblock`回`target[power=0]`并清除marker；不触发原版`TARGET_HIT`统计与`TARGET_BLOCK_HIT`进度（原版进度触发器数据包无法调用）；当计算出的强度`#tg_p`为`15`（命中靶心）时，对`@a[tag=djzc191.shooter]`执行`advancement grant ... only minecraft:adventure/bullseye`授予原版「正中靶心」成就，已被激活倒计时忽略的重复命中不触发。
- **原版盔甲防弹等级兜底与冬战盔甲附魔**：`game/lib_combat_apply_gunshot`对每槽盔甲先按材质给固有防弹等级：锁链1级(4)、铁2级(8)、钻石3级(12)、下界合金4级(16)，皮革/金/纸/其他0级；`djzc191:ballistic_protection`附魔1~7级仍按4/8/12/16/24/76/86折算，并与材质固有等级取较高者。冬战`data/djzc444/function/type/armor/armor_*.mcfunction`已在盔甲组件写入同名附魔：默认套`armor_default_*`为6级、轻型`armor_light_*`为5级、纯铁甲`armor_iron_*`为2级、防化服铁件`armor_cbrn_{chestplate,leggings,boots}`为1级、下界合金重装`armor_heavy_*`为7级、纸防毒面具`armor_cbrn_helmet`不加防弹附魔（0级）；非重装冬战盔甲同时带`custom_data={djzc191_wt_native:1b}`跳过配重，下界合金重装不带标记按7级计配重。材质兜底分类继续保留（带原版`minecraft:protection`的铁甲默认/轻型套3级、纯铁甲2级、带`djzc444:chemical_protection`的防化服铁件1级、纸0级、下界合金重装4级），用于未带附魔的冬战旧盔甲与其他来源原版盔甲；`game/lib_combat_tick_armor_weight`的材质兜底仅下界合金重装计入配重（无附魔或低于4级按4级扣移速，带`djzc191_wt_native:1b`仍跳过），铁甲、防化服、纸面具与钻石等其余材质只参与减伤不扣移速。该代码在整合版与191单行版共用同一份。
- **分部位伤害与按部位取甲**：`djzc555:raycast/internal/check_part`在枪械弹头命中实体时把命中高度判成`result.part`（`head`/`body`/`legs`，规则见上文射线检测节）；`game/lib_combat_apply_gunshot`算完终端动能基础伤害后先乘部位倍率（`head`×200%、`body`×100%、`legs`×50%，无`part`按100%），再按部位取甲：`head`只用头盔`#bp_head`、`body`只用胸甲`#bp_chest`、`legs`用护腿与靴子按6:4加权（`(#bp_legs×6+#bp_feet×4)/10`），无`part`的实体仍按头5:胸8:腿6:脚4全身加权。四个槽位点数在每发结算前清零，不再残留上一次结算的值。之后的弹种缩放（5.8mm全额、12.7mm÷3封顶38%）、最低0.5HP保底与受击音效判定`#djzc191_bp_lvl`不变。
- **防弹魔咒成就穿戴解锁**：新增`game/lib_combat_tick_armor_adv`，由`djzc191:tick`用`#armor_adv_cd djzc191.const`每20tick对在线玩家调用一次（`load`初始化为19，首tick即检查）；逐槽位读取头/胸/腿/脚的`djzc191:ballistic_protection`等级，为1~7级即`advancement grant @s only djzc191:craft_ballistic_<等级>`。该通路与`craft_ballistic_1`~`7`原有`recipe_crafted`合成附魔书触发并存，成就描述文案保持不变。
- **191与201 Lore行为**：QBZ-191三处静态Lore（`weapon/qbz191_kit`、`game/lib_assembly_craft_191_grant`、`game/lib_combat_add_weaponsmith_guns`）与QBU-201三处静态Lore（`weapon/qbu201`、`game/lib_assembly_craft_201_grant`、`game/lib_combat_add_weaponsmith_guns`）均使用结构化组件与`djzc191.lore.seg.*`语言键：191完整列出连射、开镜、换弹、改枪、检视与快慢机，201完整列出开镜/腰射击发、换弹、检视、改枪与快慢机；`game/lib_keybind_render_mask`将潜行位（左Shift）提前渲染，静态Lore、改键后的动态Lore与HUD组合键顺序统一为左Shift在前（其余按前进、后退、左、右、跳跃、疾跑）；`load.mcfunction`补充`#c32 djzc191.tmp`常量供位5提取。
- **与冬战计分板/trigger/storage/标签/函数副作用的关系**：191模块使用独立`djzc191.*`/`djzc191_*`计分板与`djzc191:*` storage/标签/谓词/成就/附魔/物品修饰器/配方，与冬战`djzc.*`、`djzc444:*`等重名冲突为零；共享的`djzc555.ray_*`、`djzc555:raycast` storage与`djzc555.ray_*`标签由超集库统一管理。`djzc191:tick`排在冬战各tick入口之后运行。
- **阵亡停火**：`djzc191:player/tick`顶部用`data get entity @s Health 1000`检测阵亡（死亡界面期间阵亡玩家仍在`@a`中且主手仍持枪），分值为0时调`game/lib_animation_on_death`清理后早退：复位`ie_auto`/`burst_rem`/`semi_lock`/`aim_lock`/`rpm_cd`/`rpm_step`/`rc_tick`/`parity`/`recoil_kick`/`warn_cd`/`hud_cd`/`prev_hold`/`prev_bayo_hold`/`state`/`frame`/`ml_hold`，调`lib_magazine_reset_hand_load`与`lib_animation_clear_ads_zoom`并移除QBU-201的`ads_q201_2x`/`ads_q201_3x`移速修饰符、清`q201_scoping`/`prev_q201`/`q201_bolt`/`q201_rel`/`q201_ins`/`q201_unbolted`，调`lib_animation_clear_ie_leftclick`清除`djzc191.ie_lc`交互实体，把主/副手QBZ-191与QBU-201物品帧复位为`frame/idle`/`q201_frame/idle`，卧姿时调`lib_api_prone_reset`静默退出并回收压顶实体；清理函数在死亡界面期间每tick幂等执行。`game/lib_animation_fire_single_round`开头同样有阵亡兜底`return 0`，防止进度奖励等旁路在阵亡后继续开火；重生后下一tick恢复调度。
- **整合后植入冬战环境的副作用**：
  - 所有玩家由隐藏进度`djzc191:unlock_recipes`（`minecraft:tick`触发、无`display`）的`rewards.recipes`在进入世界时一次性获得191全部26项配方解锁；原`djzc191:player/unlock_recipes`已移至`djzc191:test_tool/unlock_recipes`作为手动测试工具，不再被`load`与`player/init`调用。
  - `djzc191:game/lib_combat_tick_villager_trades`每40tick扫描已生成交易列表的武器商/图书管理员/盔甲商并追加防弹附魔书、整枪与防弹甲货架（冬战地图C点雪原村庄村民会被注入）。
  - 191枪械可伤害冬战地图内所有非`#djzc555:non_living`实体（包括村民、干扰弹鸡、悦灵无人机、测试假人等），伤害规则为191公式。
  - `game/lib_assembly_on_smithing_use`在玩家主/副手持191零件或弹匣进入锻造台时打开兵工装配dialog；未持191物品不触发。
  - `djzc191_*`trigger目标由`djzc191:player/tick`每tick对全部玩家enable；冬战原trigger目标与菜单不受影响。
- **文案与精度口径**：191说明书与注释按实际实现表述——外弹道物理状态使用32位计分板定点整数（速度/位置主刻度1e-4格，每tick传送再量化到0.001格），对称取整仅降低取整偏置，不是零漂移；射线基于实体双精度坐标`facing`但旋转为float并由`Mth.sin/cos`查表量化，0.4m/步采样，命中坐标保存0.001精度；QBU-201归零为29档仰角查表；ISA 42段线性拟合在y=63输出约1012.51 hPa/999.5‰；说明书中不得恢复「64位零漂移」「零量化误差」「二次弹道多项式拟合」等夸大或失实表述。
- **版本与维护约定**：整合版冬战版本号保持1.0.7.2；191模块自身版本号以191仓库单行版v71为准，整合版未写死191版本号。维护时改`data/djzc555`需同时保留旧入口与分段模式两条链路，并跑冬季整合静态校验与游戏内回归。

### 单行版制作流程（从整合版制作191单行版）

191单行版仓库（`djzc191`，包含`datapack/`、`resourcepack/`与根目录文档）由整合版同步而来。每次在整合版增补`data/djzc191`后，按以下步骤制作并发布单行版（当前为v71）：

1. **共享源码同步**：将`data/djzc191/`整目录覆盖到单行版`datapack/data/djzc191/`；`data/djzc555/`整目录覆盖到`datapack/data/djzc555/`（两边逐字节一致）。
2. **钩子标签**：单行版`datapack/data/djzc999/`只保留`tags/function/on_game_start.json`、`on_game_end.json`、`on_class_change.json`三份，登记`djzc191:game/lib_api_on_game_start`/`on_game_end`/`on_class_change`；不要把冬战`data/djzc999`的`function/`、`dialog/`或`on_second.json`带进单行版。
3. **`data/minecraft`不整体覆盖**：保留单行版自己的`tags/function/load.json`（仅`djzc555:load`、`djzc191:load`）、`tags/function/tick.json`（仅`djzc555:tick`、`djzc191:tick`）与`tags/damage_type/bypasses_cooldown.json`等既有标签，不带入冬战的`block/`、`dialog/`与其他条目。
4. **还原单行版固定差异**：
   - `function/load.mcfunction`：保留单行版`storage djzc191:ui load_msg`可点击加载提示（`[191模拟器v71]`前缀与各功能按钮）和末尾`execute if data storage djzc:api addons run function djzc191:game/lib_api_register`，不改为冬战单条`tellraw`；配方解锁由隐藏进度`djzc191:unlock_recipes`完成，不再保留`player/unlock_recipes`调用；其余计分板与常量（如`djzc191.target_t`、`#c32`、上膛状态的`ammo_disp`/`q201_ammo_disp`/`ch_*`与`djzc191_chamber`触发器）照常同步。
   - 三个枪匠台创造工具栏薄入口`dialog/gunsmith_creative_dialog.mcfunction`、`dialog/qbu201_gunsmith_creative_dialog.mcfunction`、`dialog/qbu201_gunsmith_creative_zm_dialog.mcfunction`：与整合版同步保持一致；单行版`[+对比靶]`与`[+100-400m靶场]`按钮保留在差异片段`dialog/gunsmith_frag_191_creative.mcfunction`、`dialog/gunsmith_frag_201_creative.mcfunction`、`dialog/gunsmith_frag_201_creative_zm.mcfunction`（整合版移除这两键），共用模板`dialog/gunsmith_weapon_dialog`同步覆盖。
   - `game/lib_weapon_registry.mcfunction`：首行注释为`# 191模拟器v71全功能武器注册表 (djzc191:reg)`（整合版不带版本号）。
   - 语言与品牌：单行版保留`djzc191.msg.load`（`191模拟器加载成功！`）、`djzc555.msg.load`（单行版原射线库提示）、资源包`djzc191.msg.load.prefix`（带版本号`[191模拟器v71] `）与英文品牌`191Simulation`（`djzc191.ui.manual.title`、`djzc191.ui.asm.title`、`djzc191.ui.manual.qbu201.title`、`djzc191.ui.panel.title`、`advancement.djzc191.root.title`、`advancement.djzc191.craft_arsenal.desc`）；其余键与整合版同步。数据包备用语言为257键子集、资源包为562键全量，四语言逐键一致。
   - `data/djzc444/predicate/is_fall_flying.json`：单行版随包附带一份与冬战同名文件逐字节一致的兼容谓词，供`djzc555`的躺平姿态分部位判断在独立加载时使用；该文件不放入`data/djzc999`或`data/minecraft`。
5. **资源包同步**：将整合版/赛扬资源包`assets/djzc191/`下`font/`、`items/`、`lang/`、`models/`、`sounds/`、`textures/`、`sounds.json`同步到单行版`resourcepack/assets/djzc191/`；保留单行版`pack.png`、`pack.mcmeta`与`assets/minecraft/textures/misc/spyglass_scope.png`，不要把冬战其他`assets/minecraft`资源带入。
6. **版本号与文档**：同步两份`pack.mcmeta`描述、四语言`djzc191.msg.load.prefix`、`load.mcfunction`回退文本、`game/lib_weapon_registry`注释、`README.md`标题与安装包名及加载提示、`DEV_GUIDE.md`当前版本与目录标题、`升级指南.md`适用范围；`CHANGELOG.md`按相对上一版本的实际diff新增当前条目并去掉上一版本的「当前版本」标记。
7. **校验**：运行`djzc191_validate.py <单行版仓库>`确认`version v71`且`PASS: 0 errors`；`diff -rq`核对`data/djzc191`与整合版只剩`load.mcfunction`、三个创造工具栏片段（`dialog/gunsmith_frag_191_creative.mcfunction`、`dialog/gunsmith_frag_201_creative.mcfunction`、`dialog/gunsmith_frag_201_creative_zm.mcfunction`）与`lib_weapon_registry.mcfunction`共5处预期差异，`data/djzc555`完全一致，资源包与数据包备用`assets/djzc191/lang`仅四语言文件存在上述语言/品牌差异。
8. **打包**：把单行版仓库根`README.md`、`DEV_GUIDE.md`与`datapack/`（数据包）或`resourcepack/`（资源包）内全部文件合并到压缩包根目录，按路径递归排序（目录条目STORED、文件DEFLATE、compresslevel 6），产出`djzc191_191simulation_datapack_v71.zip`与`djzc191_191simulation_resourcepack_v71.zip`，原子替换交付目录中的旧版双zip。

## 16. 文本颜色语义规划

这一节给可见文本（对话框、HUD动作栏、`tellraw`、物品名与Lore、实体名）选色时做语义参考，不是硬性的校验清单。当前可见文本分两种风格：对话框和面板多用十六进制色值，HUD、消息和物品文本多用原版命名色。新增或改动文案时优先沿用同语义的既有用色，允许按场景做小幅调整，不必为了形式统一大面积返工。

### 16.1 语义参考

| 语义 | 对话框/面板 | HUD/游戏内 | 说明 |
| --- | --- | --- | --- |
| 成功/确认/激活/可用 | `green` | `green` | 成功绿统一用原版`green`，不要新造成功绿十六进制值 |
| 危险/失败/阻止/断开 | `#F87171` | `red` | 不可用、无弹匣、枪托挡栓、清弹、恢复出厂等 |
| 警示/切换/待办 | `#FBBF24`、`#F59E0B` | `gold` | 枪托折叠、倍率切换、快慢机、低弹换弹提示等 |
| 主操作/可点击/键位 | `#38BDF8` | `aqua`，键位组件`gold`加粗 | 对话框按钮、滑条、可点击说明；HUD换弹键位等 |
| 正常数值/强调 | `#FDE047`、`#FBBF24` | `gold` | 弹药、余弹、伤害数值等 |
| 次要/中性/默认态 | `#94A3B8` | `gray` | 归零距离、未激活选项、弹药上限 |
| 从属/分隔/禁用 | `#475569`、`#64748B` | `dark_gray` | 分隔点、上限`/30`、不可用项 |
| 强标题 | `#F8FAFC` | `white` | 面板标题、武器名 |
| 武器主题色 | QBZ-191 `#FBBF24`，QBU-201 `#C084FC` | 装配完成`gold`/`light_purple` | 主题色用于标题与装配完成等点缀 |

对话框的浅色说明文（按钮或选项下方的描述）通常与主色成对使用：成功`#A7F3D0`、警示`#FEF08A`、危险`#FECACA`、说明`#BAE6FD`、QBU-201主题`#E9D5FF`/`#DDD6FE`、检视`#FBCFE8`、恢复默认`#BFDBFE`。键位面板的空格底块用`#334155`。其余点缀色：检视`#F472B6`、恢复默认`#60A5FA`、实验性`#F97316`、10×倍率`#A78BFA`。

HUD里`∞`用`aqua`不加粗，正常弹药`gold`、低弹量`red`、低弹量换弹提示`yellow`、弹药上限`dark_gray`、归零距离`gray`、分隔符`dark_gray`。快慢机档位在HUD里保险档`red`、单点/全自动`gold`；改枪台里的档位控件沿用面板自己的配色，不受此限。

### 16.2 使用约定

- 同一句提示出现在多个入口时尽量同色，例如`djzc191.hud.bolt_stock_blocked`的拦截、开火和检视三处统一`red`。
- 同一把枪的HUD同类元素尽量一致，QBU-201与QBZ-191已按上面的HUD用色对齐。
- 新增色值优先复用本表已有颜色；确需新色时贴近同色系，并在此表补一行，避免同一语义再开新色。
- 本规划不追溯已稳定的历史文案，发现同语义明显冲突时再顺手对齐即可。

参考实现见`data/djzc191`（对话框色板与HUD命名色分区）与`data/djzc444`（以原版命名色为主的提示文本）。
