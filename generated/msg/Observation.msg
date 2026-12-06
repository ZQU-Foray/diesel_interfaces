# 本文件由 scripts/gen_vision.py 自动生成，禁止手写。
# 改协议请改 protocol/vision.yaml。
# 单个目标的单帧观测（前端 → 后端）

# 图像采集时刻（不是处理完成时刻），绝对时间、Unix 纪元；int32 秒 + uint32 纳秒，范围 [0, 2147483647] 秒。缺失不得发送本观测，无默认值。
builtin_interfaces/Time stamp
# 相机光学系帧名，REP-105 约定、全小写、`_frame` 结尾，如 camera_optical_frame；同一条话题上恒定，取值为该相机标定时的光学系名。未知时不得填空串，发观测前必须解算。
string frame_id
# 目标类别，取值见枚举 TargetClass（0 装甲板 · 1 能量机关 · 2 前哨站 · 3 基地 · 4 未识别）；分不清类别时填 Unknown，不得猜成 Armor。
TargetClass target_class
# 观测来源，取值见枚举 ObservationSource（0 自车相机 · 1 友军共享）；无「未知」值，观测必须标明来源。
ObservationSource source
# 装甲板编号 0–2；-1 表示未编号（含非装甲板类别）。不得用 0 混充「第一号板」。
# 单位: 1
int8 armor_id
# 像素四角 u0,v0,u1,v1,u2,v2,u3,v3，单位为像素；顺序恒为左上/右上/右下/左下（图像坐标，u 向右、v 向下），即与法向成右手系（逆时针）排列。尺寸固定 8 个，无观测时整条 Observation 不发送，不存在缺省角点。
# 单位: px
float32[8] corners
# 目标位置，相机光学系（+z 沿光轴向前、+x 向右、+y 向下）；未解算时三个分量均填 NaN（0x7FC00000），且 normal_valid 为 false。禁止填 0，0 是光学系原点。
# 单位: m
float32[3] xyz_camera
# 装甲板法向（外法向），相机光学系，单位向量；未解算时三分量均填 NaN 且 normal_valid 为 false。禁止填 0，零向量不是合法方向。
# 单位: 1
float32[3] normal_camera
# 法向是否可信；PnP 镜像解、未标定或未解算时为 false，此时 normal_camera 与 yaw 均无意义。
bool normal_valid
# 目标自转角，目标自身系相对相机光学系、绕相机 y 轴的旋转角，左正；范围 (-π, π]，是定义域上界而不是可达上界：板面朝向决定该角只能观测到有限子集。未知或 normal_valid 为 false 时填 NaN，不得填 0 冒充。
# 单位: rad
float32 yaw
# 检测置信度，闭区间 [0, 1]，两端都含；0 表示检测器完全不确定、1 表示达到标定阈值的最高置信。未知时不得填 1，应填 0 或不下发本观测。
# 单位: 1
float32 confidence
# PnP 重投影误差，单位为像素，范围 [0, +∞)（float32 上界）；未解算时填 NaN，禁止填 0（0 表示完美解算）。
# 单位: px
float32 reprojection_error
