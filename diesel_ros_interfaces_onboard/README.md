# diesel_ros_interfaces_onboard

> 包身份：`family=ros` · `role=interfaces` · `domain=onboard`（D17 目标包名）
> 状态：**包含视觉目标态势与逐帧观测契约**——`msg/VisionTargetArray.msg`、`msg/VisionObservationArray.msg` 等（按 #21 定稿）。

本包是 `diesel_interfaces` 仓根容器内的目标 ROS 2 接口包，规划承载机内跨包公共接口（onboard 域）。

## 当前内容

- `msg/VisionTarget.msg`：单条目标轨迹（`track_id / target_type / armor_color / position / velocity / confidence / track_state`）。
- `msg/VisionTargetArray.msg`：目标态势数组（`std_msgs/Header header` + `VisionTarget[] targets`）。
- `msg/VisionObservation.msg` / `msg/VisionObservationArray.msg`：前端 → 后端逐帧观测（视觉内部使用，`vision/observations`）。
- `package.xml` / `CMakeLists.txt`：接入 `rosidl_generate_interfaces`，依赖 `std_msgs`、`geometry_msgs`；包身份仍为 `diesel_ros_interfaces_onboard`。
- `README.md`：本说明。

字段语义、枚举值、QoS 与时效以 #21 定稿评论为准。

## 目标职责与边界

- 声明归属：视觉链路涉及的全部消息定义都放在本公共接口仓，包括仅视觉内部使用的逐帧观测。
- 使用边界：`VisionTargetArray` / `VisionTarget` 生产者视觉后端、消费者决策；
  `VisionObservationArray` / `VisionObservation` 仅用于视觉前端 → 视觉后端，决策不依赖。
- 规则范围：按 RMUC 当前规则，目标类别保留装甲板、前哨站、基地；能量机关不是当前规则目标，
  不进入契约。观测来源只有自车相机，友军共享来源（D11）已移出 2027 范围。
  声明放公共仓不等于所有组必须依赖；依赖此两类的只有视觉前后端的可选 ROS 薄壳。
- 解耦边界：视觉核心算法包（`diesel_vision_frontend` / `diesel_vision_backend`）不依赖 ROS 或本接口包；
  步兵/重装不构建 ROS 薄壳；哨兵才构建 `*_ros` 薄壳并依赖本接口包。
- 后续新增类型仍需按 `foray_docs/interface_contract.md` 评审。
- 生成类型路径为 `diesel_ros_interfaces_onboard::msg::<Type>`（rosidl 自动生成，不套用 `diesel::` 别名）；若含手写 C++，公开命名空间为 `diesel::ros::interfaces::onboard`，公开头文件根为 `include/diesel/ros/interfaces/onboard/`。
- 可依赖 `diesel_proto_*`；依赖方向只能是 `ros → proto`（D14）。
- 字段的语义、单位、坐标系、取值范围、缺失表示与版本兼容由契约源与评审记录定义；本 README 不是契约。

## 验证

在仓库根（已 source ROS 2 Humble）：

```bash
colcon build --symlink-install --packages-select diesel_ros_interfaces_onboard
```

## 命名与权威

- 命名权威：[软件包命名规范](https://github.com/ZQU-Foray/foray_docs/blob/main/package_naming.md)（D17：本包名为初始规划名，非已发布产物）
- 契约治理：[公共契约治理](https://github.com/ZQU-Foray/foray_docs/blob/main/interface_contract.md)
- 追溯：[2027 追溯矩阵](https://github.com/ZQU-Foray/foray_docs/blob/main/diesel_2027_traceability.md)
