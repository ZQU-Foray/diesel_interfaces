cmake_minimum_required(VERSION 3.16)
project(diesel_ros_interfaces_robolink)

find_package(ament_cmake REQUIRED)

# 骨架阶段：尚无已评审的 msg/srv/action；不生成接口，不声明消息字段。
# 后续按 foray_docs/interface_contract.md 评审通过后，再在此接入 rosidl 生成。

ament_package()
