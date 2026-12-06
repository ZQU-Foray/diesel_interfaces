# 本文件由 scripts/gen_vision.py 自动生成，禁止手写。
# 改协议请改 protocol/vision.yaml。
# 单帧观测集合；一帧一条，保持检测输出顺序

# 本帧图像采集时刻，绝对时间、Unix 纪元，取该帧全部观测中最早的 stamp。缺失不得发送本帧。
builtin_interfaces/Time stamp
# 本帧观测统一的相机光学系帧名，取值范围与语义同 `Observation.frame_id`；一帧内所有观测必须同帧，不同帧的观测不得混入同一数组。
string frame_id
# 本帧全部观测，保持检测输出顺序（按 confidence 降序，同值按检测框左上 u 升序）；容量固定 32，超过时丢弃置信度最低者。空帧表示本帧无检测，仍需发送。
Observation[] observations
