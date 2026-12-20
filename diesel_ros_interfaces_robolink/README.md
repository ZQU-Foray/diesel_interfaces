# diesel_ros_interfaces_robolink

> 包身份：`family=ros` · `role=interfaces` · `domain=robolink`（D17 目标包名）
> 状态：**骨架（Phase 2）**——未发布；当前无 `msg`/`srv`/`action` 定义、无字段、无 rosidl 生成。

本包是 `diesel_interfaces` 仓根容器内的目标 ROS 2 接口包，规划承载 RoboLink 相关的 ROS 2 公共接口（robolink 域）。

## 当前内容

- `package.xml`：`<name>` 与包目录基名一致；构建类型 `ament_cmake`；仅声明 `ament_cmake` 构建依赖，未声明 rosidl/消息依赖。
- `CMakeLists.txt`：`project(diesel_ros_interfaces_robolink)`；仅 `find_package(ament_cmake)` 与 `ament_package()`，不调用 `rosidl_generate_interfaces`。
- `README.md`：本状态说明。

本目录**不预建**消息、服务、Action、头文件或字段；骨架不代表任何契约已批准。

## 目标职责与边界

- 仓内 `protocol/lower_link.*` 与 `protocol/robolink.md` 仍是协议候选（未冻结）；其 ROS 接口映射以及是否进入本包**待评审**，本轮不迁移（处置建议见仓库根 `plan.md`）。
- 首个 RoboLink 公共 ROS 2 契约须按 `foray_docs/interface_contract.md` 评审通过后，才在本包新增类型。
- 生成类型路径为 `diesel_ros_interfaces_robolink::msg::<Type>`（rosidl 自动生成，不套用 `diesel::` 别名）；若含手写 C++，公开命名空间为 `diesel::ros::interfaces::robolink`，公开头文件根为 `include/diesel/ros/interfaces/robolink/`。
- 可依赖 `diesel_proto_codec_robolink`；依赖方向只能是 `ros → proto`（D14）。
- 字段的语义、单位、坐标系、取值范围、缺失表示与版本兼容由契约源与评审记录定义；本 README 不是契约。

## 验证骨架

在仓库根（已 source ROS 2 Humble）：

```bash
colcon build --symlink-install --packages-select diesel_ros_interfaces_robolink
```

## 命名与权威

- 命名权威：[软件包命名规范](https://github.com/ZQU-Foray/foray_docs/blob/main/package_naming.md)（D17：本包名为初始规划名，非已发布产物）
- 契约治理：[公共契约治理](https://github.com/ZQU-Foray/foray_docs/blob/main/interface_contract.md)
- 追溯：[2027 追溯矩阵](https://github.com/ZQU-Foray/foray_docs/blob/main/diesel_2027_traceability.md)
