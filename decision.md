# 关键工程决策日志

> 记录 fork patch、换版本、**破坏性接口变更**、架构取舍。
> 格式见 `foray_docs/repository_structure.md` §7.2。

---

## Decision

Date: 2026-02-19

Context: 本仓从 0 初始化。需要确定它在整体架构中的位置与依赖边界。

Decision: 本仓定位为 **X2** 层，owner 角色为「架构」，
依赖层级 无。

Reason:
- 切分判据 C1–C6 见 `foray_docs/repository_structure.md` §1
- 粒度结论：**一个仓 = 一个团队角色 + 一个变更率档位**
- 被所有仓依赖，**不依赖任何自研仓**。变更代价全组织最高

Alternatives:
- 并入相邻仓（减少仓库数量，但违反团队边界或变更率差异）

Rejected:
- 按 ROS 2 package 粒度切仓 —— 会导致版本矩阵地狱
- 按分层机械切仓 —— 会切断团队边界（Conway）

---

## Decision

Date: 2026-10-23

Context: `protocol/robolink.md` v0.1 候选稿在云台角单位上自相矛盾（§0 写全 SI、云台行又写视觉按 deg），
目标角写成"与反馈同一累计角系"，`gimbal_yaw_rate` / `gimbal_pitch_rate` 写成"速度模式目标、由 mode 选择"，
但 mode 枚举里没有对应的速度模式；`safety_state` 取值未冻结；协议里没有云台姿态反馈，视觉无法把画面目标
换算到世界系。v0.1 从未上线，无兼容性负担。

Decision: 修订为 v0.2（破坏性接口变更，仅涉及候选稿）：
- 云台目标与反馈统一为世界系 rad、不区分圈数，MCU 按最短路径跟踪（偏差 ≥ 150° 锁定转向）；
- `gimbal_yaw_rate` / `gimbal_pitch_rate` 改为目标角速度前馈（目标角对时间的导数），0 表示静止目标；
- 冻结 `safety_state` 取值（0 未收到快照 · 1 快照有效 · 2 控制失联 · 3 急停）与各模式可驱动的子系统；
- 新增 `GIMBAL_ATTITUDE`（0x30，MCU→PC，36 B，1 kHz 起步）：四元数 + 去零偏角速度 + 与帧头同钟的采样时刻
  + IMU 就绪状态；只在 PC 的 HELLO 声明支持时发送。

Reason:
- 不记圈数：累计角把跨圈计算推给每个上位机程序，且 MCU 重启后累计值归零，旧目标会让云台连转数圈；
  最短路径无此状态。参考 TongjiSuperPower/sp_vision_25 的哨兵全向感知同样按 ±π 下发
- 前馈而非速度模式：视觉轨迹规划能给出目标速度，前馈让匀速目标无稳态滞后，仍由 MCU 的轨迹约束限幅；
  速度模式需要额外的模式选择位，且与"角度为唯一目标"冲突
- 四元数而非欧拉角：没有万向节奇异，PC 可按需分解；采样时刻与帧头同钟，PC 侧可以单端换算到本机时间
- IMU 就绪状态：冷启动标定期间（约 30 s）MCU 不接受世界系目标，PC 需要知道原因而不是只看到执行序号不前进

Alternatives:
- 保留 deg：与"全 SI"冲突，且角速度为 rad/s 时出现混用
- 角速度字段本版保留不用：改动最小，但视觉跟踪少了前馈

Rejected:
- 累计角系（见 Reason）
- 发送欧拉角 yaw/pitch：ZYX 分解在 pitch ±90° 附近奇异，且丢失 roll

## Decision / Date: 2026-11-14 视觉前后端契约独立成 spec

**Context**: 视觉前后端分家后，前端只输出逐帧观测、后端做融合与跟踪。两者之间的字段
（观测、世界快照、云台指令）此前只存在于各仓私有头文件里，跨仓无法对齐；`lower_link` 的
生成器面向上下位机内容层，其 `time`/`POD`/`max_payload` 约束不适合直接承载视觉契约。

**Decision**: 新增独立的 `protocol/vision.yaml` + `scripts/gen_vision.py`，生成
`generated/vision.hpp`（枚举 + POD + 固定容量）与 `generated/msg/*.msg` 与字段表；
C++ 侧观测数组固定 32、轨迹数组固定 8；`armor_id` / `target_id` 用 `-1` 表示未编号/无轨迹；
CI 的 `gen-check` 重新生成后 `git diff --exit-code`，并编译运行 `tests/vision_test.cpp`。

**Reason**: 契约必须有一处权威文本，否则前后端会各写一套字段；固定容量让后端跟踪环不出现
动态分配；`-1` 而不是 0 让「未编号」与「第一号板」不可能混淆。

**Rejected**: 复用 `lower_link` 生成器（它的消息号/载荷上限是链路层语义，会污染视觉契约）；
C++ 侧用 `std::vector`（违反 1–10 ms 硬实时预算）；本批同时建 ROS 2 package
（`package.xml`/`CMakeLists.txt` 属于装配范畴，待工作区需要 `colcon build` 时再做，msg 文件已是权威字段清单）。

**Source**: `diesel_vision_frontend` I5 的 `Observation`/`TargetClass`，`diesel_vision_backend`
的 `AimPipelineResult`/`WorldAimResult`。

---

## Decision

Date: 2026-12-06

Context: 视觉前后端契约自 2026-11-14 以 `v0.1.0 · draft` 落地后，前后端两仓都开始按它写代码，
下游（`diesel_decision`、装配根）也要拿它做接口对表。草案状态下字段可自由增减，这个权利一旦被
下游用上就变成事实上的不兼容改动。同时 README 的硬要求「每个字段都要写语义 / 单位 / 坐标系 /
取值范围 / 缺失时如何表示」并未真正满足：`stamp` / `frame_id` / `corners` / `confidence` 等
12 个字段的 doc 缺失或只写了半个语义，`armor_id` / `id` / `missed_frames` 等整型字段没有单位
（无量纲还是有量分不清），未解算位姿原先「填 0」的规定与合法真值 0（光学系原点、静止、
完美解算）不可区分。

Decision: 把视觉契约从 `draft` 冻结为 **`frozen` 1.0.0**，冻结内容为 5 个消息、34 个字段：
- `protocol/vision.yaml` 的 `protocol.version` → `"1.0.0"`、`protocol.status` → `frozen`，
  并在文件头定义全仓共用的 `draft` / `frozen` 两档词汇（仓内此前无既有约定，`git log -S` 无命中）；
- 34 个字段全部补齐五要素，浮点缺失值由 `0` 改为 **NaN**（`0x7FC00000`）并配
  `normal_valid` / `valid` / `state` 显式标记；整型无量纲字段补 `unit: "1"`；
- `TrackState` 四个取值补 doc，理清 `Lost`（保留期已过、待删除）与 `TempLost`（保留期内）的边界；
- 生成器加两条硬校验：字段缺 `doc` 报错；`float32` / 整型字段缺 `unit`、或非数值字段写了
  `unit` 报错——避免下一个字段又退回「只有名字没有语义」；
- 版本语义：加字段走 1.x（尾部追加，`.msg` 与 `vision.hpp` 的老读者忽略即可）；删字段 /
  改类型 / 改单位 / 改坐标系 / 改字段顺序属不兼容，须升 2.0+ 并给兼容期与影响面清单。

Reason:
- 契约的价值在于**可以按它写代码而不被推翻**，`draft` 一天不摘，下游就一天要读源文件猜；
- 五要素是 README 的硬要求，不是加分项。缺 `unit` 的 `armor_id` 在生成物里和 `yaw` 长得一样，
  下游很难判断哪个要乘 0.0175；
- NaN 而不是 0：0 是每个浮点量的合法取值，用 0 表示缺失等于让下游无法发现 bug——后端会把
  未解算的目标当成「就在原点」，这是赛场上最难查的一类错误；
- 加校验而不是靠 review：字段表是生成物，漏写 doc 的字段会静默变成空单元格，只有生成器报错
  才能拦住。

Alternatives:
- 保持 `draft` 只补 doc：改动更小，但下游仍拿不到「不会随意变」的承诺；
- 用 `stable` 作状态词：与 `draft` 不对偶，且组织内其他仓未使用；`frozen` 与中文「冻结」直译一致；
- 缺失值继续用 0 + 有效位：需要给每个浮点量配一个 bool，消息反而更胖，且 NaN 本来就在 IEEE-754 里；
- 冻结前拆分消息（把 `Observation` 的 12 个字段按检测/解算拆两条）：字段更多、链路更复杂，
  且 34 个字段的量级还不值得拆。

Rejected:
- 本次顺带冻结 `lower_link` / `robolink`：两者仍在候选稿，三个冲突点等组长裁决，混在一起会让
  这次 PR 同时承担「冻结」与「改语义」两种风险；
- 顺带冻结 `WorldSnapshot` 的 A–F 分区与 `ActionMask` / `Decision`：那是决策层接口，README 标
  「待冻结（P0）」，属另一条线；
- 在 `.msg` 里新增 `# 单位` 之外的机器可读元数据：ROS 2 的 `.msg` 没有这个能力，造出来下游
  也用不上，单位留在 `vision.yaml` 与字段表里即可。

Source: `README.md` §约定（REP-103/105、精度必带、`-1` 约定）与 §接口字段必须写清；
`.github/workflows/ci.yml` 的 `gen-check`；`diesel_vision_frontend` / `diesel_vision_backend`
对 `Observation` / `WorldSnapshot` 的使用；冻结前的基线为 `v0.1.0 · draft`（2026-11-14）。

> **后续（2026-12-19）**：本条冻结已被下方 D02/D06 退役 Decision 取代；旧视觉契约退出在役，冻结状态仅作历史。

---

## Decision

Date: 2026-12-19

Context: `foray_docs` Phase 1（`fcc3d1f`）裁决了 D01/D03/D04/D17/D20/D21/D22；本仓 #22 要求在最新 `origin/dev`（`448ba54`）上重建基线、建立三目标包骨架并同步治理文档。旧功能分支的 RoboLink 成果与旧单包 `diesel_interfaces` 不是基线；`lower_link` / `robolink` 仍是候选，`#20` 未批准具体字段。

Decision:
- 以 `origin/dev` `448ba54` 切出 `feat/interfaces-phase2` 作为本次唯一开发基线，PR 目标为 `dev`；不继承旧功能分支成果，旧分支按 D04 保留并标记停用，不删除、不改写历史。
- 仓根作为容器，按 D17/`package_naming.md` 建立三个目标包骨架：`diesel_ros_interfaces_onboard`（ros/interfaces/onboard）、`diesel_ros_interfaces_robolink`（ros/interfaces/robolink）、`diesel_proto_codec_robolink`（proto/codec/robolink）。三者目录基名、`package.xml` 的 `<name>` 与 CMake `project()` 逐字相等；状态为骨架、版本 `0.0.0`、未发布。
- 骨架阶段不预建消息、服务、Action、生成类型、编解码实现或任何字段，不启用 rosidl 生成；首个契约须按 `interface_contract.md` 与 RFC 评审后另行加入。
- 两个 ROS 包使用 `ament_cmake` 构建；`diesel_proto_codec_robolink` 使用纯 CMake（`build_type=cmake`），不依赖 ROS 2 运行时、ROS 消息或 `diesel_ros_*`，允许 `ros → proto` 依赖（D14）。
- `lower_link` 与 `robolink` 维持候选；本轮不批准、不冻结字段、不迁移，处置建议仅记入 `plan.md`，最终归属与迁移待评审。
- D21 的 `diesel_decision → diesel_autonomy` 更名与 `diesel_teleop` / `diesel_safety` 新建不在本仓执行，不声称已发生。

Reason:
- `package_naming.md` 要求新包直接使用四段式命名、仓包分离、包身份三处一致；空骨架可以让名称与构建入口先可校验，而不预占未评审契约。
- `interface_contract.md` 规定候选不冻结、公共契约须有真实跨仓生产者/消费者并按评审准入；提前生成消息会把提案固化成事实契约。
- D14 区分工作空间构建与运行依赖：纯协议包在 ROS 工作空间用 CMake 构建不构成 ROS 运行时依赖。

Alternatives:
- 在骨架中先放 `msg/` 或 rosidl 生成占位：可更早验证生成链，但会引入未经评审的消息/字段，无法通过准入。
- 让 `diesel_proto_codec_robolink` 依赖 `ament_cmake`：构建更统一，但把纯协议包绑到 ROS 构建面，违反 D14 边界。

Rejected:
- 继续使用旧单包 `diesel_interfaces`，或把旧视觉消息/旧分支 RoboLink 成果直接迁入新包（违反 D01/D03/D17，且旧视觉按 D02 退役）。
- 趁建包冻结 `lower_link` 或 `robolink` 字段（超出 #22 范围，字段未经评审）。

Source: [diesel_interfaces#22](https://github.com/ZQU-Foray/diesel_interfaces/issues/22)；[foray_docs/package_naming.md](https://github.com/ZQU-Foray/foray_docs/blob/main/package_naming.md)；[foray_docs/interface_contract.md](https://github.com/ZQU-Foray/foray_docs/blob/main/interface_contract.md)；[foray_docs/diesel_2027_traceability.md](https://github.com/ZQU-Foray/foray_docs/blob/main/diesel_2027_traceability.md)；基线 `448ba54`；#20 RFC（字段未冻结）。

---

## Decision

Date: 2026-12-19

Context: 旧视觉前后端契约在 2026-12-06 冻结为 v1.0.0，但 `foray_docs` Phase 1 的 D02/D06 将其五类型列为待退役旧公共契约；#22 要求在 `dev` 派生分支移除在役定义、生成物、脚本、测试与 CI 引用，不保留归档副本，也不改未合并旧分支；同时 D11 把机间直接通信（含机间态势协议）移出 2027 范围。D06 的退役顺序要求通知与下游确认，目前尚未完成。

Decision:
- 旧视觉契约的五个类型（`Observation` / `ObservationArray` / `TrackedTarget` / `WorldSnapshot` / `GimbalCommand`）退出在役：在本次分支移除 `protocol/vision.md`、`protocol/vision.yaml`、`scripts/gen_vision.py`、`generated/vision.hpp`、`generated/vision_table.md`、对应五个 `.msg`、`tests/test_gen_vision.py`、`tests/vision_test.cpp` 及相关 CI/生成器引用；不保留归档副本，仅以 Git 历史追溯。
- 不删改旧分支，不动其他仓，不退役视觉业务；不预设替代类型。
- `README.md` / `tree.md` / `plan.md` / `decision.md` / `AGENTS.md` 不再把旧视觉契约列为现行接口，旧名仅作历史；退役整体状态保持“未完成（D06）”，不得宣称“已退役/已迁移/已冻结”。
- README 不把机间态势协议列为本仓 2027 范围；D11 职责保留，另行评审，本仓不承载。
- 本条取代 2026-12-06 的视觉冻结决定，原条目保留为历史。

Reason:
- D02/D06 与 `interface_contract.md` §14 要求退役对象退出在役定义/生成/构建，且不以归档副本代替清理；保留 frozen 表述会误导下游继续依赖。
- D06 下游确认未完成，若把“本分支移除”写成“退役完成”会跳级记录，违反状态必须按事实写作的要求。
- D11 是范围裁决，不是赛规结论；README 写为 2027 范围会错误占用规划。

Alternatives:
- 保留旧视觉文件或归档副本并标 deprecated：违反 D02 不保留归档副本，且旧定义可能被误用。
- 在移除前等待 D06 全部确认：顺序更完整，但本分支的退役执行是 #22 明确范围；本决策只把组织级完成状态保持未完成。

Rejected:
- 以新名称重建替代类型（如重命名 `Observation`）：#22 不批准新契约，`interface_contract.md` 不预设替代类型。
- 把机间态势协议迁到别处或保留在 README 待冻结：D11 移出 2027 范围，另议。

Source: #22；`foray_docs/interface_contract.md` §14.3/§14.4；`diesel_2027_traceability.md` D02/D06/D11；`foray_docs/AGENTS.md`；2026-12-06 视觉冻结 Decision（历史）。

---

## Decision: 2026-12-20 视觉消息契约落地

Context: #21 经决策侧与视觉侧定稿，视觉目标态势与视觉内部观测需要在 `diesel_ros_interfaces_onboard` 形成可编译消息；旧视觉契约已按 #22 退役。

Decision: 在 onboard 包落地 `VisionTarget` / `VisionTargetArray`（`vision/targets`，QoS(10) reliable VOLATILE，250 ms 时效）与 `VisionObservation` / `VisionObservationArray`（`vision/observations`，SensorDataQoS）；ROS 枚举采用 fail-closed（0 为 UNKNOWN），字段/单位/坐标系/NaN 语义见 #21 定稿与 PR #24。

Reason: 决策与视觉后端需要同一份最小跨仓目标态势；视觉内部前后端也需要稳定的逐帧观测。

Source: #21；PR #24（`feat/vision-target-messages`）；`foray_docs/interface_contract.md`。

## PR #23：保留 ROS 非零测试门禁

独立 pytest 不会向 colcon 提交结果。两个 ROS 包在 `BUILD_TESTING` 下通过 `ament_cmake_pytest` 各验证自身目录名、清单名、CMake 项目名和构建类型。仓库 pytest 使用同一测试覆盖三个包；纯 CMake 包不引入 ROS 依赖。不豁免 `require-tests`，也不为测试新增消息契约。
