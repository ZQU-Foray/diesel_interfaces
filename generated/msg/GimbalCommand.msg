# 本文件由 scripts/gen_vision.py 自动生成，禁止手写。
# 改协议请改 protocol/vision.yaml。
# 云台角指令（后端 → 链路）；yaw 左正、pitch 下正，全队统一

# 指令生成时刻，绝对时间、Unix 纪元；链路侧据它与当前时间判断指令是否过期。缺失即本指令无效。
builtin_interfaces/Time stamp
# 指令坐标系帧名，取值 gimbal（云台系，REP-103 右手系）；全队约定本字段恒为 gimbal，换坐标系属不兼容变更，须升主版本。
string frame_id
# 目标 yaw，云台系，向左为正；范围 (-π, π]，不记圈数，执行侧按最短路径跟踪。
# 单位: rad
float32 yaw
# 目标 pitch，云台系，向下为正；范围 (-π/2, π/2)。
# 单位: rad
float32 pitch
# 目标距离，范围 [0, +∞)，单位 m；无法测距时填 NaN（0 表示目标就在云台原点），下游据 NaN 判无距离。
# 单位: m
float32 distance_m
# 目标轨迹号（对应 TrackedTarget.id），范围 0–255；-1 表示直瞄无轨迹。
# 单位: 1
int16 target_id
# 指令是否有效；false 时上层必须保持当前姿态，其余字段一律无意义。
bool valid
