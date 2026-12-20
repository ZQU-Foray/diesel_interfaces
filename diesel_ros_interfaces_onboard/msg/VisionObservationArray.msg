# 视觉前端 → 视觉后端的逐帧观测数组（#21 视觉内部契约）。
# header.frame_id 用相机光学系；header.stamp 用 ROS 时钟域的真实采样时间。
# QoS: SensorDataQoS（best_effort）。
std_msgs/Header header
# 0 自车 / 1 友军。
uint8 source
VisionObservation[] observations
