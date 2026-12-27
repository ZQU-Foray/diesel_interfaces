# 视觉前端 → 视觉后端的单条逐帧观测（#21 视觉内部契约）。
# 相机光学坐标系；位置单位 m，法向单位向量；无 PnP 时 pose_valid=false、xyz_camera 全 0。

# 目标类别：0 ARMOR / 1 ENERGY_MECHANISM / 2 OUTPOST / 3 BASE / 4 UNKNOWN。
uint8 TARGET_CLASS_ARMOR = 0
uint8 TARGET_CLASS_ENERGY_MECHANISM = 1
uint8 TARGET_CLASS_OUTPOST = 2
uint8 TARGET_CLASS_BASE = 3
uint8 TARGET_CLASS_UNKNOWN = 4

# 目标类型；ROS 枚举 fail-closed。
uint8 TARGET_TYPE_UNKNOWN = 0
uint8 TARGET_TYPE_SENTRY = 1
uint8 TARGET_TYPE_INFANTRY = 2
uint8 TARGET_TYPE_HEAVY = 3

# 装甲板颜色；ROS 枚举 fail-closed。
uint8 ARMOR_COLOR_UNKNOWN = 0
uint8 ARMOR_COLOR_RED = 1
uint8 ARMOR_COLOR_BLUE = 2

uint8 target_class

geometry_msgs/Point xyz_camera

# 板面法向；normal_valid=false 时全 0，朝向不可信。
geometry_msgs/Vector3 normal_camera

bool pose_valid
bool normal_valid
# 检测置信度，范围 0..1；无效或未提供时为 0。
float32 confidence
# PnP 重投影误差，单位像素，范围 >= 0；无 PnP 或无效时为 0。
float32 reprojection_error
# -1 未编号 / 0..3 局部板号。
int8 armor_id
uint8 target_type
uint8 armor_color
