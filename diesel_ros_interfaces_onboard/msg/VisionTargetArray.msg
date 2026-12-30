# 视觉后端 → 决策的目标态势快照（#21 定稿）。
# header.frame_id 固定 "map"；header.stamp 为 ROS 时钟域的真实观测源时间。
# 发布频率 15–60 Hz；QoS(10) reliable，VOLATILE；250 ms 内有效。
std_msgs/Header header

# 目标列表；空数组表示此刻无目标；LOST 轨迹不发布；当前后端单目标至多 1 条。
VisionTarget[] targets
