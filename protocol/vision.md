# 视觉前后端契约（vision）v1.0.0 · frozen

> 机器可读定义：[`vision.yaml`](vision.yaml)（唯一事实来源）。
> 本文是人读说明；两者冲突时以 `vision.yaml` 与它生成的 `msg/` 为准。

## 定位

`diesel_vision_frontend` 逐帧输出**观测**，`diesel_vision_backend` 消费观测并输出**世界快照**与**云台指令**。
三个角色各自不关心对方内部实现：

```
相机 → frontend（检测 + PnP）─ ObservationArray ─→ backend（融合 + 跟踪 + 瞄准）
                                                     ├─ WorldSnapshot ─→ decision
                                                     └─ GimbalCommand ─→ 链路
```

## 消息

| 消息 | 方向 | 说明 |
|---|---|---|
| `Observation` | frontend → backend | 单个目标的单帧观测 |
| `ObservationArray` | frontend → backend | 一帧的全部观测 |
| `TrackedTarget` | 内嵌 | 后端维护的单条轨迹 |
| `WorldSnapshot` | backend → decision / 自瞄 | 世界模型快照 |
| `GimbalCommand` | backend → 链路 | 云台角指令 |

字段明细见 [`generated/vision_table.md`](../generated/vision_table.md)（自动生成，禁止手写）。

## 约定

- **坐标系**：观测在相机光学系（`frame_id` 填相机光学系），快照在世界系（REP-105 `map`），
  指令在云台系（`gimbal`）。单位米 / 弧度，遵循 REP-103 / REP-105。
- **云台角**：yaw 向左为正、pitch 向下为正，全队统一（与 DJI NED 不同）。
- **时间**：`stamp` 是图像采集时刻（不是处理完成时刻），绝对时间、Unix 纪元。
  下游据此判断新鲜度，而不是靠「收到就新鲜」。
- **置信度**：估计类消息必须带 `confidence`（0–1），未知时不得填 1。
- **缺失语义**：浮点量（位姿、速度、距离、yaw、重投影误差）未解算时填 NaN，
  并由 `normal_valid` / `valid` / `state` 显式标记——0 是合法真值（原点、静止、完美解算），
  用它表示缺失会让下游分不清「没有」和「就是 0」。整数编号用 `-1` 表示未编号 / 无轨迹，
  不得用 0 混充「第一号板」。
- **取值范围**：`confidence` 是闭区间 [0, 1]，两端都含；`yaw` 与 `pitch` 以弧度给范围；
  `corners` 固定 8 个分量、顺序为左上/右上/右下/左下。逐字段的语义 / 单位 / 取值范围 /
  缺失表示见 `generated/vision_table.md`——它是 `vision.yaml` 的投影，不是第二份定义。
- **固定容量**：C++ 侧一帧最多 32 个观测、快照最多 8 条轨迹（`vision.hpp` 的
  `kVisionMaxObservations` / `kVisionMaxTracks`）。上限固定是为了后端跟踪环
  满足 1–10 ms 的硬实时预算——超限时丢弃置信度最低者并计数，不动态扩容。
- **不定义**：话题名、QoS、发送周期、超时阈值归装配根与各仓运行时配置，本仓只定义字段与语义。

## 版本与状态

`protocol.status` 只有两个取值（定义在 `vision.yaml` 头部）：

| 值 | 含义 |
|---|---|
| `draft` | 草案，字段可自由增减，不承诺任何兼容 |
| `frozen` | 已冻结：加可选字段走 1.x；删除 / 改语义 / 改类型属不兼容，须升 2.0+ 并给兼容期与影响面清单 |

**v1.0.0 是视觉契约的首个冻结版**，冻结字段清单见下。冻结日期与理由见
[`decision.md`](../decision.md) 的「冻结视觉前后端契约为 v1.0.0」条。

冻结的 5 个消息共 34 个字段：`Observation` 12、`ObservationArray` 3、`TrackedTarget` 9、
`WorldSnapshot` 3、`GimbalCommand` 7。**消息尾部追加字段不算破坏**——ROS 2 的 `.msg` 与
`vision.hpp` 的结构体都在末尾扩展，老读者忽略新字段即可；**删字段、改类型、改单位、改坐标系
或改字段顺序都算破坏**，必须升主版本并给兼容期。

## 变更流程

1. 改 `vision.yaml`；
2. `python3 scripts/gen_vision.py` 重新生成（禁止手写 `generated/`）；
3. 同步更新本文与 `generated/vision_table.md` 之外的一切人读说明；
4. 不兼容改动必须给兼容期与影响面清单（见仓库 README 的约定）。

CI 的 `gen-check` 作业会重新生成并 `git diff --exit-code`，不一致即失败；
`tests/vision_test.cpp` 编译并运行真实生成物，`tests/test_gen_vision.py` 测生成器本身。
