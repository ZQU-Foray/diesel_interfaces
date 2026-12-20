# diesel_ros_interfaces_onboard

> 包身份：`family=ros` · `role=interfaces` · `domain=onboard`（D17 目标包名）
> 状态：**骨架（Phase 2）**——未发布；当前无 `msg`/`srv`/`action` 定义、无字段、无 rosidl 生成。

本包是 `diesel_interfaces` 仓根容器内的目标 ROS 2 接口包，规划承载机内跨包公共接口（onboard 域）。

## 当前内容

- `package.xml`：`<name>` 与包目录基名一致；构建类型 `ament_cmake`；仅声明 `ament_cmake` 构建依赖，未声明 rosidl/消息依赖。
- `CMakeLists.txt`：`project(diesel_ros_interfaces_onboard)`；仅 `find_package(ament_cmake)` 与 `ament_package()`，不调用 `rosidl_generate_interfaces`。
- `README.md`：本状态说明。

本目录**不预建**消息、服务、Action、头文件或字段；骨架不代表任何契约已批准。

## 目标职责与边界

- 首个机内公共契约由 #20/#21 等 RFC 确认真实生产者/消费者、维护者与最小接口，并按 `foray_docs/interface_contract.md` 评审通过后，才在本包新增类型。
- 生成类型路径为 `diesel_ros_interfaces_onboard::msg::<Type>`（rosidl 自动生成，不套用 `diesel::` 别名）；若含手写 C++，公开命名空间为 `diesel::ros::interfaces::onboard`，公开头文件根为 `include/diesel/ros/interfaces/onboard/`。
- 可依赖 `diesel_proto_*`；依赖方向只能是 `ros → proto`（D14）。
- 字段的语义、单位、坐标系、取值范围、缺失表示与版本兼容由契约源与评审记录定义；本 README 不是契约。

## 验证骨架

在仓库根（已 source ROS 2 Humble）：

```bash
colcon build --symlink-install --packages-select diesel_ros_interfaces_onboard
```

## 命名与权威

- 命名权威：[软件包命名规范](https://github.com/ZQU-Foray/foray_docs/blob/main/package_naming.md)（D17：本包名为初始规划名，非已发布产物）
- 契约治理：[公共契约治理](https://github.com/ZQU-Foray/foray_docs/blob/main/interface_contract.md)
- 追溯：[2027 追溯矩阵](https://github.com/ZQU-Foray/foray_docs/blob/main/diesel_2027_traceability.md)
