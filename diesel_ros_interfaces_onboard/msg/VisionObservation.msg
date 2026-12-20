# 视觉前端 → 视觉后端的单条逐帧观测（#21 视觉内部契约）。
# 相机光学坐标系；位置单位 m，法向单位向量；无 PnP 时 pose_valid=false、xyz_camera 全 0。
# ROS 枚举 fail-closed：
# target_type: 0 UNKNOWN / 1 SENTRY / 2 INFANTRY / 3 HEAVY
# armor_color: 0 UNKNOWN / 1 RED / 2 BLUE
uint8 target_class

geometry_msgs/Point xyz_camera

# 板面法向；normal_valid=false 时全 0，朝向不可信。
geometry_msgs/Vector3 normal_camera

bool pose_valid
bool normal_valid
float32 confidence
# 重投影误差（像素）；无 PnP 时为 0。
float32 reprojection_error
# -1 未编号 / 0..3 局部板号。
int8 armor_id
uint8 target_type
uint8 armor_color
