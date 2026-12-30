# 视觉前端 → 视觉后端的逐帧观测数组（视觉内部使用）。
# header.frame_id 用相机光学系；header.stamp 用 ROS 时钟域的真实采样时间。
# QoS: SensorDataQoS（best_effort）。
# RMUL 3V3 当前只消费自车相机；友军共享来源（D11）已移出 2027 范围，不在消息内。
std_msgs/Header header
VisionObservation[] observations
