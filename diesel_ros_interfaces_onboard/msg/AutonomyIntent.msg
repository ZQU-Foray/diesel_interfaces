# 决策 → 哨兵视觉后端可选薄壳（以及安全门/平台仲裁/黑匣子）的自主意图（#25 提案）。
# 话题 autonomy/intent，20 Hz，QoS(10) reliable / VOLATILE。
# header.stamp 为 ROS 时钟域意图生成时间，header.frame_id 固定 map。
#
# 消费边界：
# - 哨兵视觉后端薄壳：消费常规 aim_policy 目标偏好 / preferred_target_id 做目标选择；
#   AIM_TURN_TO_HURT_ARMOR 的云台转向由控制链路结合 hurt_armor_hint 执行。
#   目标发布层没有瞄准/火控输出，不执行 fire_policy / hurt_armor_hint。
# - 安全门/平台仲裁/火控/云台控制：消费 fire_policy / hurt_armor_hint 等控制建议。
# - 黑匣子：记录全部字段用于复盘。

# ---- 任务技能意图（0 = 安全保持）----
uint8 SKILL_HOLD = 0
uint8 SKILL_PATROL = 1
uint8 SKILL_PURSUE = 2
uint8 SKILL_RETREAT = 3
uint8 SKILL_OPENING_CAPTURE = 4
uint8 SKILL_DEFEND_CENTRAL = 5
uint8 SKILL_RECAPTURE_CENTRAL = 6
uint8 SKILL_RECOVER_WEAKNESS = 7

# ---- 底盘高层运动模式 ----
uint8 CHASSIS_STOP = 0
uint8 CHASSIS_ALIGN_STRAIGHT = 1
uint8 CHASSIS_FAST_MOVE = 2
uint8 CHASSIS_SPIN_VARIABLE = 3
uint8 CHASSIS_ECO_SAVE = 4

# ---- 自瞄目标偏好（哨兵视觉后端消费 aim_policy / preferred_target_id 做目标选择）----
uint8 AIM_NONE = 0
uint8 AIM_SCAN_360 = 1
uint8 AIM_PREFER_ZONE_INTRUDER = 2
uint8 AIM_PREFER_HEAVY_42MM = 3
uint8 AIM_PREFER_NEAREST = 4
uint8 AIM_TURN_TO_HURT_ARMOR = 5

# ---- 火控节流建议（供安全门/火控消费；仅建议，不是发射授权）----
uint8 FIRE_HOLD_FIRE = 0
uint8 FIRE_CONSERVE = 1
uint8 FIRE_BURST_FULL = 2

# ---- 诊断主因（0 = UNKNOWN）----
uint8 REASON_UNKNOWN = 0
uint8 REASON_SELECTED = 1
uint8 REASON_EMERGENCY_STOP = 2
uint8 REASON_INVALID_WORLD = 3
uint8 REASON_STALE_WORLD = 4
uint8 REASON_MASKED_ACTION = 5
uint8 REASON_NAV_UNAVAILABLE = 6
uint8 REASON_MATCH_NOT_RUNNING = 7
uint8 REASON_ROBOT_DEAD = 8
uint8 REASON_ROBOT_WEAK = 9
uint8 REASON_LIFECYCLE_UNKNOWN = 10
uint8 REASON_OPENING_CAPTURE = 11
uint8 REASON_DEFEND_CENTRAL = 12
uint8 REASON_RECAPTURE_CENTRAL = 13
uint8 REASON_CENTRAL_ZONE_UNOBSERVED = 14
uint8 REASON_RECOVER_WEAKNESS = 15
uint8 REASON_LOW_HP_RETREAT = 16
uint8 REASON_HIGH_THREAT_RETREAT = 17
uint8 REASON_ENDGAME_HOLD_CENTRAL = 18
uint8 REASON_SHORT_PURSUE = 19
uint8 REASON_TUNNEL_BYPASSED = 20
uint8 REASON_RECOVERY_COOLDOWN = 21

# 0 表示不指定目标；与 VisionTarget.track_id 同类型。
uint32 TARGET_ID_UNSPECIFIED = 0
# 0..3 为板号，255 表示无受击转向提示；供云台/火控在无目标时转向使用。
uint8 HURT_ARMOR_NONE = 255

std_msgs/Header header

uint8 skill
uint8 chassis_mode
uint8 aim_policy
uint8 fire_policy
uint8 reason
uint32 preferred_target_id
uint8 hurt_armor_hint
