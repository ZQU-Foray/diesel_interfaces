<!-- 本文件由 scripts/gen_vision.py 自动生成，禁止手写。 -->
<!-- 改协议请改 protocol/vision.yaml。 -->

# 视觉契约字段表（自动生成）

协议版本 `1.0.0` · 状态 `frozen`

| 消息 | 字段 | 类型 | 单位 | 语义 |
|---|---|---|---|---|
| `Observation` | `stamp` | `time` | — | 图像采集时刻（不是处理完成时刻），绝对时间、Unix 纪元；int32 秒 + uint32 纳秒，范围 [0, 2147483647] 秒。缺失不得发送本观测，无默认值。 |
| `Observation` | `frame_id` | `string` | — | 相机光学系帧名，REP-105 约定、全小写、`_frame` 结尾，如 camera_optical_frame；同一条话题上恒定，取值为该相机标定时的光学系名。未知时不得填空串，发观测前必须解算。 |
| `Observation` | `target_class` | `TargetClass` | — | 目标类别，取值见枚举 TargetClass（0 装甲板 · 1 能量机关 · 2 前哨站 · 3 基地 · 4 未识别）；分不清类别时填 Unknown，不得猜成 Armor。 |
| `Observation` | `source` | `ObservationSource` | — | 观测来源，取值见枚举 ObservationSource（0 自车相机 · 1 友军共享）；无「未知」值，观测必须标明来源。 |
| `Observation` | `armor_id` | `int8` | 1 | 装甲板编号 0–2；-1 表示未编号（含非装甲板类别）。不得用 0 混充「第一号板」。 |
| `Observation` | `corners` | `float32[8]` | px | 像素四角 u0,v0,u1,v1,u2,v2,u3,v3，单位为像素；顺序恒为左上/右上/右下/左下（图像坐标，u 向右、v 向下），即与法向成右手系（逆时针）排列。尺寸固定 8 个，无观测时整条 Observation 不发送，不存在缺省角点。 |
| `Observation` | `xyz_camera` | `float32[3]` | m | 目标位置，相机光学系（+z 沿光轴向前、+x 向右、+y 向下）；未解算时三个分量均填 NaN（0x7FC00000），且 normal_valid 为 false。禁止填 0，0 是光学系原点。 |
| `Observation` | `normal_camera` | `float32[3]` | 1 | 装甲板法向（外法向），相机光学系，单位向量；未解算时三分量均填 NaN 且 normal_valid 为 false。禁止填 0，零向量不是合法方向。 |
| `Observation` | `normal_valid` | `bool` | — | 法向是否可信；PnP 镜像解、未标定或未解算时为 false，此时 normal_camera 与 yaw 均无意义。 |
| `Observation` | `yaw` | `float32` | rad | 目标自转角，目标自身系相对相机光学系、绕相机 y 轴的旋转角，左正；范围 (-π, π]，是定义域上界而不是可达上界：板面朝向决定该角只能观测到有限子集。未知或 normal_valid 为 false 时填 NaN，不得填 0 冒充。 |
| `Observation` | `confidence` | `float32` | 1 | 检测置信度，闭区间 [0, 1]，两端都含；0 表示检测器完全不确定、1 表示达到标定阈值的最高置信。未知时不得填 1，应填 0 或不下发本观测。 |
| `Observation` | `reprojection_error` | `float32` | px | PnP 重投影误差，单位为像素，范围 [0, +∞)（float32 上界）；未解算时填 NaN，禁止填 0（0 表示完美解算）。 |
| `ObservationArray` | `stamp` | `time` | — | 本帧图像采集时刻，绝对时间、Unix 纪元，取该帧全部观测中最早的 stamp。缺失不得发送本帧。 |
| `ObservationArray` | `frame_id` | `string` | — | 本帧观测统一的相机光学系帧名，取值范围与语义同 `Observation.frame_id`；一帧内所有观测必须同帧，不同帧的观测不得混入同一数组。 |
| `ObservationArray` | `observations` | `Observation[]` | — | 本帧全部观测，保持检测输出顺序（按 confidence 降序，同值按检测框左上 u 升序）；容量固定 32，超过时丢弃置信度最低者。空帧表示本帧无检测，仍需发送。 |
| `TrackedTarget` | `id` | `uint8` | 1 | 轨迹号，仓内唯一且单调递增；0–254 循环使用，255 保留表示无效轨迹。轨迹删除后其号不得在保留期内复用给新轨迹。 |
| `TrackedTarget` | `target_class` | `TargetClass` | — | 目标类别，取值见枚举 TargetClass；轨迹建立时确定，类别改变时须新建轨迹而不是原地改写。 |
| `TrackedTarget` | `xyz_world` | `float32[3]` | m | 轨迹当前估计位置，世界系（REP-105 map）；从未解算到世界系时三分量均填 NaN，由 state 判定含义。禁止填 0，0 是场地原点。 |
| `TrackedTarget` | `velocity_world` | `float32[3]` | m/s | 轨迹当前估计速度，世界系；不可观测时三分量均填 NaN（0 表示静止，是有意义的真值）。 |
| `TrackedTarget` | `armor_id` | `int8` | 1 | 当前瞄准的装甲板编号 0–2；-1 表示未选板（未判别或非装甲板目标）。 |
| `TrackedTarget` | `confidence` | `float32` | 1 | 轨迹置信度，闭区间 [0, 1]，由融合与预测质量决定；未知时不得填 1，填 0 表示不可用。 |
| `TrackedTarget` | `age_s` | `float32` | s | 轨迹自建立以来的时长，范围 [0, +∞)；不随丢失清零，轨迹删除才终止。 |
| `TrackedTarget` | `missed_frames` | `uint16` | 1 | 连续未命中帧数 0–65535，按帧为单位累积；达到后端删除门限时轨迹被删而不是回绕，故 65535 实际不可达。 |
| `TrackedTarget` | `state` | `TrackState` | — | 轨迹状态，取值见枚举 TrackState（0 丢失 · 1 检测中 · 2 跟踪中 · 3 短暂丢失）；Lost 只用于保留期的最后阶段。 |
| `WorldSnapshot` | `stamp` | `time` | — | 快照生成时刻，绝对时间、Unix 纪元；下游据此判断新鲜度。缺失不得发送本快照。 |
| `WorldSnapshot` | `frame_id` | `string` | — | 世界系帧名，REP-105 约定，通常为 map；赛前确定的场地坐标系，全队统一。 |
| `WorldSnapshot` | `tracks` | `TrackedTarget[]` | — | 当前全部轨迹，按 confidence 降序（同值按 id 升序）；容量固定 8，超过时只保留置信度最高的 8 条。空数组表示此刻无轨迹。 |
| `GimbalCommand` | `stamp` | `time` | — | 指令生成时刻，绝对时间、Unix 纪元；链路侧据它与当前时间判断指令是否过期。缺失即本指令无效。 |
| `GimbalCommand` | `frame_id` | `string` | — | 指令坐标系帧名，取值 gimbal（云台系，REP-103 右手系）；全队约定本字段恒为 gimbal，换坐标系属不兼容变更，须升主版本。 |
| `GimbalCommand` | `yaw` | `float32` | rad | 目标 yaw，云台系，向左为正；范围 (-π, π]，不记圈数，执行侧按最短路径跟踪。 |
| `GimbalCommand` | `pitch` | `float32` | rad | 目标 pitch，云台系，向下为正；范围 (-π/2, π/2)。 |
| `GimbalCommand` | `distance_m` | `float32` | m | 目标距离，范围 [0, +∞)，单位 m；无法测距时填 NaN（0 表示目标就在云台原点），下游据 NaN 判无距离。 |
| `GimbalCommand` | `target_id` | `int16` | 1 | 目标轨迹号（对应 TrackedTarget.id），范围 0–255；-1 表示直瞄无轨迹。 |
| `GimbalCommand` | `valid` | `bool` | — | 指令是否有效；false 时上层必须保持当前姿态，其余字段一律无意义。 |
