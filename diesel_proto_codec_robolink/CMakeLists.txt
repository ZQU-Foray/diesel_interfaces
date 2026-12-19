cmake_minimum_required(VERSION 3.16)
project(diesel_proto_codec_robolink LANGUAGES CXX)

# 骨架阶段：尚无已评审协议与编解码实现；不预建头文件、目标或字段。
# 纯协议包：不得依赖 ROS 2 运行时、ROS 消息或 diesel_ros_*（D14）。

install(FILES package.xml README.md DESTINATION share/${PROJECT_NAME})
