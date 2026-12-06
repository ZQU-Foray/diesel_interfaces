# 本文件由 scripts/gen_vision.py 自动生成，禁止手写。
# 改协议请改 protocol/vision.yaml。
# 后端输出的世界模型快照；决策层与自瞄共用同一份

# 快照生成时刻，绝对时间、Unix 纪元；下游据此判断新鲜度。缺失不得发送本快照。
builtin_interfaces/Time stamp
# 世界系帧名，REP-105 约定，通常为 map；赛前确定的场地坐标系，全队统一。
string frame_id
# 当前全部轨迹，按 confidence 降序（同值按 id 升序）；容量固定 8，超过时只保留置信度最高的 8 条。空数组表示此刻无轨迹。
TrackedTarget[] tracks
