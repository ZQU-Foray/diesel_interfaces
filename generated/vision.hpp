// 本文件由 scripts/gen_vision.py 自动生成，禁止手写。
// 改协议请改 protocol/vision.yaml。
// 协议 vision 1.0.0（frozen）
#ifndef DIESEL_VISION_GENERATED_VISION_HPP
#define DIESEL_VISION_GENERATED_VISION_HPP

#include <array>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <string>
#include <string_view>

namespace diesel_vision {

inline constexpr char kVisionProtocolVersion[] = "1.0.0";
inline constexpr std::size_t kVisionMaxObservations = 32;
inline constexpr std::size_t kVisionMaxTracks = 8;
inline constexpr std::size_t kVisionMaxObservationItems = 32;
inline constexpr std::size_t kVisionMaxObservationArrayItems = 1;
inline constexpr std::size_t kVisionMaxTrackedTargetItems = 8;
inline constexpr std::size_t kVisionMaxWorldSnapshotItems = 1;
inline constexpr std::size_t kVisionMaxGimbalCommandItems = 1;

/// 绝对时间（Unix 纪元），与 lower_link 的 time 表示一致。
struct Time {
  std::int32_t sec{0};
  std::uint32_t nanosec{0};
};

/// 目标类别；前端按类别装配检测器，后端按类别选解算策略
enum class TargetClass : std::uint8_t {
  Armor = 0,  ///< 装甲板
  EnergyMechanism = 1,  ///< 能量机关
  Outpost = 2,  ///< 前哨站
  Base = 3,  ///< 基地
  Unknown = 4,  ///< 未识别
};

inline constexpr std::size_t kTargetClassCount = 5;
inline constexpr std::string_view kTargetClassNames[] = {
    "Armor",
    "EnergyMechanism",
    "Outpost",
    "Base",
    "Unknown",
};

inline std::string_view to_string(TargetClass value) {
  return kTargetClassNames[static_cast<std::size_t>(value) % kTargetClassCount];
}

inline std::optional<TargetClass> target_class_from_string(
    std::string_view text) {
  for (std::size_t i = 0; i < kTargetClassCount; ++i) {
    if (kTargetClassNames[i] == text) {
      return static_cast<TargetClass>(i);
    }
  }
  return std::nullopt;
}

/// 观测来源；用于后端融合时区分自车与他车
enum class ObservationSource : std::uint8_t {
  OwnCamera = 0,  ///< 自车相机
  AllyShared = 1,  ///< 友军共享
};

inline constexpr std::size_t kObservationSourceCount = 2;
inline constexpr std::string_view kObservationSourceNames[] = {
    "OwnCamera",
    "AllyShared",
};

inline std::string_view to_string(ObservationSource value) {
  return kObservationSourceNames[static_cast<std::size_t>(value) % kObservationSourceCount];
}

inline std::optional<ObservationSource> observation_source_from_string(
    std::string_view text) {
  for (std::size_t i = 0; i < kObservationSourceCount; ++i) {
    if (kObservationSourceNames[i] == text) {
      return static_cast<ObservationSource>(i);
    }
  }
  return std::nullopt;
}

/// 轨迹状态机：Detecting → Tracking → TempLost →（重新命中）Tracking /（超保留期）Lost → 删除
enum class TrackState : std::uint8_t {
  Lost = 0,  ///< 丢失：保留期内仍为最长丢失，置信度极低
  Detecting = 1,  ///< 检测中：刚建立、尚未连续命中足够帧
  Tracking = 2,  ///< 跟踪中：正常预测与更新
  TempLost = 3,  ///< 短暂丢失：本帧未命中但在保留期内
};

inline constexpr std::size_t kTrackStateCount = 4;
inline constexpr std::string_view kTrackStateNames[] = {
    "Lost",
    "Detecting",
    "Tracking",
    "TempLost",
};

inline std::string_view to_string(TrackState value) {
  return kTrackStateNames[static_cast<std::size_t>(value) % kTrackStateCount];
}

inline std::optional<TrackState> track_state_from_string(
    std::string_view text) {
  for (std::size_t i = 0; i < kTrackStateCount; ++i) {
    if (kTrackStateNames[i] == text) {
      return static_cast<TrackState>(i);
    }
  }
  return std::nullopt;
}

/// 单个目标的单帧观测（前端 → 后端）
struct Observation {
  /// 图像采集时刻（不是处理完成时刻），绝对时间、Unix 纪元；int32 秒 + uint32 纳秒，范围 [0, 2147483647] 秒。缺失不得发送本观测，无默认值。
  Time stamp;
  /// 相机光学系帧名，REP-105 约定、全小写、`_frame` 结尾，如 camera_optical_frame；同一条话题上恒定，取值为该相机标定时的光学系名。未知时不得填空串，发观测前必须解算。
  std::string frame_id;
  /// 目标类别，取值见枚举 TargetClass（0 装甲板 · 1 能量机关 · 2 前哨站 · 3 基地 · 4 未识别）；分不清类别时填 Unknown，不得猜成 Armor。
  TargetClass target_class;
  /// 观测来源，取值见枚举 ObservationSource（0 自车相机 · 1 友军共享）；无「未知」值，观测必须标明来源。
  ObservationSource source;
  /// 装甲板编号 0–2；-1 表示未编号（含非装甲板类别）。不得用 0 混充「第一号板」。
  std::int8_t armor_id{-1};
  /// 像素四角 u0,v0,u1,v1,u2,v2,u3,v3，单位为像素；顺序恒为左上/右上/右下/左下（图像坐标，u 向右、v 向下），即与法向成右手系（逆时针）排列。尺寸固定 8 个，无观测时整条 Observation 不发送，不存在缺省角点。
  std::array<float, 8> corners;
  /// 目标位置，相机光学系（+z 沿光轴向前、+x 向右、+y 向下）；未解算时三个分量均填 NaN（0x7FC00000），且 normal_valid 为 false。禁止填 0，0 是光学系原点。
  std::array<float, 3> xyz_camera;
  /// 装甲板法向（外法向），相机光学系，单位向量；未解算时三分量均填 NaN 且 normal_valid 为 false。禁止填 0，零向量不是合法方向。
  std::array<float, 3> normal_camera;
  /// 法向是否可信；PnP 镜像解、未标定或未解算时为 false，此时 normal_camera 与 yaw 均无意义。
  bool normal_valid;
  /// 目标自转角，目标自身系相对相机光学系、绕相机 y 轴的旋转角，左正；范围 (-π, π]，是定义域上界而不是可达上界：板面朝向决定该角只能观测到有限子集。未知或 normal_valid 为 false 时填 NaN，不得填 0 冒充。
  float yaw;
  /// 检测置信度，闭区间 [0, 1]，两端都含；0 表示检测器完全不确定、1 表示达到标定阈值的最高置信。未知时不得填 1，应填 0 或不下发本观测。
  float confidence;
  /// PnP 重投影误差，单位为像素，范围 [0, +∞)（float32 上界）；未解算时填 NaN，禁止填 0（0 表示完美解算）。
  float reprojection_error;
};

/// 单帧观测集合；一帧一条，保持检测输出顺序
struct ObservationArray {
  /// 本帧图像采集时刻，绝对时间、Unix 纪元，取该帧全部观测中最早的 stamp。缺失不得发送本帧。
  Time stamp;
  /// 本帧观测统一的相机光学系帧名，取值范围与语义同 `Observation.frame_id`；一帧内所有观测必须同帧，不同帧的观测不得混入同一数组。
  std::string frame_id;
  /// 本帧全部观测，保持检测输出顺序（按 confidence 降序，同值按检测框左上 u 升序）；容量固定 32，超过时丢弃置信度最低者。空帧表示本帧无检测，仍需发送。
  std::array<Observation, kVisionMaxObservationItems> observations;
  std::uint8_t observation_count{0};
};

/// 后端维护的单条目标轨迹
struct TrackedTarget {
  /// 轨迹号，仓内唯一且单调递增；0–254 循环使用，255 保留表示无效轨迹。轨迹删除后其号不得在保留期内复用给新轨迹。
  std::uint8_t id;
  /// 目标类别，取值见枚举 TargetClass；轨迹建立时确定，类别改变时须新建轨迹而不是原地改写。
  TargetClass target_class;
  /// 轨迹当前估计位置，世界系（REP-105 map）；从未解算到世界系时三分量均填 NaN，由 state 判定含义。禁止填 0，0 是场地原点。
  std::array<float, 3> xyz_world;
  /// 轨迹当前估计速度，世界系；不可观测时三分量均填 NaN（0 表示静止，是有意义的真值）。
  std::array<float, 3> velocity_world;
  /// 当前瞄准的装甲板编号 0–2；-1 表示未选板（未判别或非装甲板目标）。
  std::int8_t armor_id{-1};
  /// 轨迹置信度，闭区间 [0, 1]，由融合与预测质量决定；未知时不得填 1，填 0 表示不可用。
  float confidence;
  /// 轨迹自建立以来的时长，范围 [0, +∞)；不随丢失清零，轨迹删除才终止。
  float age_s;
  /// 连续未命中帧数 0–65535，按帧为单位累积；达到后端删除门限时轨迹被删而不是回绕，故 65535 实际不可达。
  std::uint16_t missed_frames;
  /// 轨迹状态，取值见枚举 TrackState（0 丢失 · 1 检测中 · 2 跟踪中 · 3 短暂丢失）；Lost 只用于保留期的最后阶段。
  TrackState state;
};

/// 后端输出的世界模型快照；决策层与自瞄共用同一份
struct WorldSnapshot {
  /// 快照生成时刻，绝对时间、Unix 纪元；下游据此判断新鲜度。缺失不得发送本快照。
  Time stamp;
  /// 世界系帧名，REP-105 约定，通常为 map；赛前确定的场地坐标系，全队统一。
  std::string frame_id;
  /// 当前全部轨迹，按 confidence 降序（同值按 id 升序）；容量固定 8，超过时只保留置信度最高的 8 条。空数组表示此刻无轨迹。
  std::array<TrackedTarget, kVisionMaxTrackedTargetItems> tracks;
  std::uint8_t track_count{0};
};

/// 云台角指令（后端 → 链路）；yaw 左正、pitch 下正，全队统一
struct GimbalCommand {
  /// 指令生成时刻，绝对时间、Unix 纪元；链路侧据它与当前时间判断指令是否过期。缺失即本指令无效。
  Time stamp;
  /// 指令坐标系帧名，取值 gimbal（云台系，REP-103 右手系）；全队约定本字段恒为 gimbal，换坐标系属不兼容变更，须升主版本。
  std::string frame_id;
  /// 目标 yaw，云台系，向左为正；范围 (-π, π]，不记圈数，执行侧按最短路径跟踪。
  float yaw;
  /// 目标 pitch，云台系，向下为正；范围 (-π/2, π/2)。
  float pitch;
  /// 目标距离，范围 [0, +∞)，单位 m；无法测距时填 NaN（0 表示目标就在云台原点），下游据 NaN 判无距离。
  float distance_m;
  /// 目标轨迹号（对应 TrackedTarget.id），范围 0–255；-1 表示直瞄无轨迹。
  std::int16_t target_id{-1};
  /// 指令是否有效；false 时上层必须保持当前姿态，其余字段一律无意义。
  bool valid;
};

}  // namespace diesel_vision

#endif  // DIESEL_VISION_GENERATED_VISION_HPP
