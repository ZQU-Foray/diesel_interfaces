# diesel_interfaces

> **X2** · owner 角色：架构

Diesel 2027 接口契约仓库：仓根作为容器，按代码职能承载目标软件包；`README.md` 是本仓唯一需求来源。

被所有仓依赖，**不依赖任何自研仓**。变更代价全组织最高。

---

## 状态用语

| 用语 | 含义 |
|---|---|
| **现状** | 当前分支中可核验的文件与包 |
| **候选** | 已入仓但未评审/未冻结的协议或接口，不代表可依赖的契约 |
| **目标** | 已裁决的规划，尚未落地或尚未完整落地 |
| **历史** | 已退役或被取代，仅通过 Git 历史追溯 |

本仓当前已有按 #21 定稿的视觉目标态势与内部观测消息（`VisionTargetArray` / `VisionObservationArray`）；其余目标包仍为骨架。

## 快速开始

> 当前 `diesel_ros_interfaces_onboard` 已定义视觉目标态势与内部观测消息；其余两包仍为骨架，本仓不提供可运行节点。

```bash
# 1. 拉取
git clone git@github.com:ZQU-Foray/diesel_interfaces.git
cd diesel_interfaces

# 2. 环境
#    需 ROS 2 Humble（两个 ROS 包使用 ament_cmake；纯协议包只需 CMake + C++）
source /opt/ros/humble/setup.bash

# 3. 构建三包
colcon build --symlink-install \
  --packages-select diesel_ros_interfaces_onboard \
                   diesel_ros_interfaces_robolink \
                   diesel_proto_codec_robolink

# 4. 运行
#    本仓提供接口与协议库，没有可运行节点；首个契约落地后补充。
```

## 依赖

| 类型 | 依赖 |
|---|---|
| **自研仓** | **无**（依赖链最底层） |
| **第三方** | ROS 2 Humble（`ament_cmake` + `rosidl_default_generators`）；CMake 与 C++ 工具链（`diesel_proto_codec_robolink` 为纯 CMake 包） |

`diesel_proto_*` 不得依赖 ROS 2 运行时、ROS 消息或 `diesel_ros_*`；依赖方向只能是 `ros → proto`（D14）。

## 软件包

仓根是容器，不是 ROS 2 包。三个目录按 D17 目标包名管理；包目录基名、`package.xml` 的 `<name>` 与 CMake `project()` 三者一致。

| 包 | family / role / domain | 状态 | 职责 |
|---|---|---|---|
| [`diesel_ros_interfaces_onboard`](diesel_ros_interfaces_onboard/README.md) | `ros` / `interfaces` / `onboard` | 已含 `VisionTargetArray` / `VisionTarget` 与 `VisionObservationArray` / `VisionObservation`（#21 定稿） | 机内跨包公共 ROS 2 接口（onboard 域）目标落点 |
| [`diesel_ros_interfaces_robolink`](diesel_ros_interfaces_robolink/README.md) | `ros` / `interfaces` / `robolink` | 骨架：未发布，无 msg/srv/action、无字段 | RoboLink 相关 ROS 2 接口（robolink 域）目标落点 |
| [`diesel_proto_codec_robolink`](diesel_proto_codec_robolink/README.md) | `proto` / `codec` / `robolink` | 骨架：未发布，无编解码实现、无字段 | RoboLink 协议编解码目标落点 |

包名来自 [`foray_docs/package_naming.md`](https://github.com/ZQU-Foray/foray_docs/blob/main/package_naming.md) 的 D17 初始规划名；**不表示已发布或已批准任何契约**。命名、边界与状态见各包 `README.md`。

## 接口

当前 `diesel_ros_interfaces_onboard` 已定义 `VisionTargetArray` / `VisionTarget` 与 `VisionObservationArray` / `VisionObservation`；其余两包仍未定义 msg/srv/action。以下为本仓承载的协议候选与目标接口规划。

### 现状（候选）

| 对象 | 内容 | 状态 / 位置 |
|---|---|---|
| 上位机 ↔ 下位机内容层协议 `lower_link` | 仅内容层，YAML 单源；消息表待算法组 + 电控组填写 | 候选（未冻结）→ [`protocol/lower_link.md`](protocol/lower_link.md) · [`protocol/lower_link.yaml`](protocol/lower_link.yaml) |
| 上下位机链路协议 `robolink` v0.2 | 全栈候选稿：帧层 + 内容层，含云台角与姿态反馈；帧层归属/时间戳/消息号分段三个待裁决点 | 候选（未评审冻结）→ [`protocol/robolink.md`](protocol/robolink.md) |
| 内容层生成链 | `scripts/gen_lower_link.py` → `generated/lower_link.hpp`、`generated/message_table.md`（有消息定义时另产出 `generated/msg/<Name>.msg`）；测试 `tests/test_gen.py` | 现状（生成器无 `--check`，CI 无 gen-check） |

候选的处置建议见 [`plan.md`](plan.md)；本阶段**不批准、不冻结字段**，也不把候选迁入新包。

### 目标与候选（未冻结）

- **机内公共接口（`onboard` 域）**：`VisionTargetArray` / `VisionTarget` 与 `VisionObservationArray` / `VisionObservation` 已按 #21 定稿并落入 `diesel_ros_interfaces_onboard`；其他候选待 #20/#21 后续评审。字段语义以 #21 结论为准，不在 README 重复字段表。
- **RoboLink 相关接口与编解码（`robolink` 域）**：ROS 2 接口规划进入 `diesel_ros_interfaces_robolink`，协议编解码规划进入 `diesel_proto_codec_robolink`；现有 `lower_link` / `robolink` 候选的归位与迁移只作建议，待评审。
- **裁判系统消息**：2027 赛季采用的裁判协议版本、官方消息清单与各消费者**待 #20 确认**；当前无已批准候选。仓内旧记录版本为 `V1.7.0 (20241225)`（7 条消息）。

### 历史

- 旧视觉前后端契约（`Observation` / `ObservationArray` / `TrackedTarget` / `WorldSnapshot` / `GimbalCommand`）及其定义、生成器、生成物与测试按 D02/D06 退出在役；**仅 Git 历史可追溯**，仓内不保留归档副本，也不预设替代类型。退役全流程（下游确认等）尚未完成，不宣称“已退役完成”。视觉业务本身不因该退役而退役。
- 旧单包名 `diesel_interfaces` 与旧功能分支成果仅作历史/评审输入，不是本仓基线。

### 不在 2027 范围

- 机器人之间的直接通信与机间态势协议（D11）：移出 2027 范围，本仓不承载；职责保留，另行评审。本 README 不将其列为本仓接口。

## 约定（具体字段以契约评审结论为准）

- 单位与坐标系遵循 **REP-103 / REP-105**
- 公共消息需带时间戳与坐标系；字段名（如 `stamp` / `time` / `frame_id`）与缺失表示随契约评审确定，未评审前不视为已冻结
- **估计类数据必须带置信度**
- 云台角正方向（yaw 左正、pitch 下正）是当前候选协议沿用的约定；是否冻结以对应契约评审为准
- 语义版本化；不兼容改动必须给**兼容期** + 影响面清单；退役按 `foray_docs/interface_contract.md` §14
- 唯一契约源由各契约明确记录；规范文档与生成物必须同步更新。`README.md` 只写定位、包与接口清单、上下游，不复制字段表

## 接口字段必须写清

每个字段都要写：**语义 / 单位 / 坐标系 / 取值范围 / 缺失时如何表示**。
`VisionTargetArray` / `VisionTarget` 与 `VisionObservationArray` / `VisionObservation` 的字段按 #21 定稿；其余候选字段以各自 `protocol/*.md` / `*.yaml` 为候选文本，待评审。

## 上下游

| 方向 | 对象 |
|---|---|
| **上游**（本仓依赖谁） | 无自研依赖 |
| **下游**（谁依赖本仓） | 现状：`diesel_platform` · `diesel_localization` · `diesel_vision_frontend` · `diesel_vision_backend` · `diesel_navigation` · `diesel_decision` · `diesel_robots` · `diesel_ws`；`diesel_decision → diesel_autonomy` 目标更名与 `diesel_teleop` / `diesel_safety` 新建按 D21 另行跟进，本仓不执行 |

## 参考

- [算法结构](https://github.com/ZQU-Foray/foray_docs/blob/main/algorithm_structure.md)
- [仓库结构](https://github.com/ZQU-Foray/foray_docs/blob/main/repository_structure.md)
- [软件包命名](https://github.com/ZQU-Foray/foray_docs/blob/main/package_naming.md)
- [公共契约治理](https://github.com/ZQU-Foray/foray_docs/blob/main/interface_contract.md)
- [2027 追溯矩阵](https://github.com/ZQU-Foray/foray_docs/blob/main/diesel_2027_traceability.md)
- [组织贡献指南](https://github.com/ZQU-Foray/.github/blob/main/CONTRIBUTING.md)
