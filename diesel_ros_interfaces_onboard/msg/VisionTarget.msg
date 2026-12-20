# 视觉后端 → 决策的目标态势单条轨迹（#21 定稿）。

# 稳定轨迹号；从 1 开始，0 无效；轨迹 Lost 后重建换新号。
uint32 track_id

# 目标类型；ROS 枚举 fail-closed：
# 0 UNKNOWN / 1 SENTRY / 2 INFANTRY / 3 HEAVY
uint8 target_type

# 装甲板颜色；ROS 枚举 fail-closed：
# 0 UNKNOWN / 1 RED / 2 BLUE
uint8 armor_color

# map 系位置，单位 m；不可解算填 NaN。
geometry_msgs/Point position

# map 系速度，单位 m/s；不可解算单独填 NaN。
geometry_msgs/Vector3 velocity

# 轨迹置信度 0..1；参考阈值 track_state==2 且 confidence>=0.5，具体联调确定。
float32 confidence

# 轨迹状态：0 LOST / 1 DETECTING / 2 TRACKING / 3 TEMP_LOST
uint8 track_state
