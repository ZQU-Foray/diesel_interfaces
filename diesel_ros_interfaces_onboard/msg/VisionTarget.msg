# 视觉后端 → 决策的目标态势单条轨迹（#21 定稿）。

# 目标类型；ROS 枚举 fail-closed。
uint8 TARGET_TYPE_UNKNOWN = 0
uint8 TARGET_TYPE_SENTRY = 1
uint8 TARGET_TYPE_INFANTRY = 2
uint8 TARGET_TYPE_HEAVY = 3

# 装甲板颜色；ROS 枚举 fail-closed。
uint8 ARMOR_COLOR_UNKNOWN = 0
uint8 ARMOR_COLOR_RED = 1
uint8 ARMOR_COLOR_BLUE = 2

# 轨迹状态。
uint8 TRACK_STATE_LOST = 0
uint8 TRACK_STATE_DETECTING = 1
uint8 TRACK_STATE_TRACKING = 2
uint8 TRACK_STATE_TEMP_LOST = 3

# 稳定轨迹号；从 1 开始，0 无效；轨迹 Lost 后重建换新号。
uint32 track_id

# 目标类型，取 TARGET_TYPE_*。
uint8 target_type

# 装甲板颜色，取 ARMOR_COLOR_*。
uint8 armor_color

# map 系位置，单位 m；不可解算填 NaN。
geometry_msgs/Point position

# map 系速度，单位 m/s；不可解算单独填 NaN。
geometry_msgs/Vector3 velocity

# 轨迹置信度 0..1；参考阈值 track_state==TRACK_STATE_TRACKING 且 confidence>=0.5，具体联调确定。
float32 confidence

# 轨迹状态，取 TRACK_STATE_*。
uint8 track_state
