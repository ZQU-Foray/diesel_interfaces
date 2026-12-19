# diesel_proto_codec_robolink

> 包身份：`family=proto` · `role=codec` · `domain=robolink`（D17 目标包名）
> 状态：**骨架（Phase 2）**——未发布；当前无协议实现、无字段、无代码生成。

本包是 `diesel_interfaces` 仓根容器内的纯协议库目标包，规划承载 RoboLink 协议编解码。

## 当前内容

- `package.xml`：`<name>` 与包目录基名一致；构建类型 `cmake`；仅声明 `cmake` 构建依赖，不声明 `ament_cmake`、`rclcpp`、ROS 消息或 `diesel_ros_*` 依赖。
- `CMakeLists.txt`：`project(diesel_proto_codec_robolink LANGUAGES CXX)`；无目标、无头文件、无生成步骤。
- `README.md`：本状态说明。

本目录**不预建**协议实现、消息、字段或编解码代码。仓内 `protocol/lower_link.*` 与 `protocol/robolink.md` 仍是候选；现有 `scripts/gen_lower_link.py` 与 `generated/lower_link.hpp` 本轮不迁入本包（仅建议，见仓库根 `plan.md`）。

## 目标职责与边界

- 纯协议边界（D14）：不得依赖 ROS 2 运行时（如 `rclcpp`、`rcl`、`rclpy`）、ROS 消息类型（如 `std_msgs`、rosidl 生成消息）或任何 `diesel_ros_*`；可被 ROS 包依赖，方向只能是 `ros → proto`。
- 允许在 ROS 工作空间由 `colcon` 构建（`build_type=cmake`）；工作空间构建不等于运行依赖。
- 若含手写 C++ 或生成代码，公开命名空间为 `diesel::proto::codec::robolink`，公开头文件根为 `include/diesel/proto/codec/robolink/`（见 `package_naming.md` §8）。
- 首个协议编解码实现的字段、线格式、兼容与退役规则须经 `foray_docs/interface_contract.md` 评审；本骨架不预占契约。

## 验证骨架

在仓库根（已 source ROS 2 Humble 或直接使用 CMake）：

```bash
colcon build --symlink-install --packages-select diesel_proto_codec_robolink
```

## 命名与权威

- 命名权威：[软件包命名规范](https://github.com/ZQU-Foray/foray_docs/blob/main/package_naming.md)（D17：本包名为初始规划名，非已发布产物）
- 契约治理：[公共契约治理](https://github.com/ZQU-Foray/foray_docs/blob/main/interface_contract.md)
- 追溯：[2027 追溯矩阵](https://github.com/ZQU-Foray/foray_docs/blob/main/diesel_2027_traceability.md)
