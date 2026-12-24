# 视觉前端 → 视觉后端的逐帧观测数组（#21 视觉内部契约）。
# header.frame_id 用相机光学系；header.stamp 用 ROS 时钟域的真实采样时间。
# QoS: SensorDataQoS（best_effort）。
uint8 SOURCE_OWN_CAMERA = 0
uint8 SOURCE_ALLY_SHARED = 1

std_msgs/Header header
# 来源，取 SOURCE_*。
uint8 source
VisionObservation[] observations
