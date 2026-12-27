# 目录结构说明

> 状态截至 2026-12-24（Phase 2 收尾；`origin/dev` `8f61fae`；Phase 2 分支已通过 PR #23 合入，收尾文档已通过 PR #26 合入；下文集成前证据以 2026-12-19 为界）。
> 仓根为容器，三包为 D17 目标包名骨架；旧视觉契约按 D02 退出在役，不在本树中保留。

## 目录结构

```
.
├── README.md                本仓定位、软件包与接口清单、上下游（唯一需求来源）
├── AGENTS.md                AI 协作规范
├── plan.md                  开发计划、进度与候选处置建议
├── decision.md              关键工程决策日志（含退役留痕）
├── PR_DRAFT.md              Phase 2 PR 草案（2026-12-19 本地草案；PR #23 已于 2026-12-20 合入 `dev`）
├── phase2-evidence.md       Phase 2 证据归档（分支清点、验证记录与 Phase 3 移交）
├── tree.md                  本文件
├── CODEOWNERS               Review 自动分派
├── .diesel-layer             所属层与依赖边界
├── .clang-format            C++ 格式配置
├── .gitignore
├── requirements.txt         Python 依赖（PyYAML，供生成器测试）
├── protocol/                协议契约候选（未冻结）
│   ├── lower_link.md            上位机 ↔ 下位机内容层协议（人读，候选）
│   ├── lower_link.yaml          机器可读候选定义（生成器输入）
│   └── robolink.md              上下位机链路协议 v0.2（全栈候选稿：帧层 + 内容层）
├── scripts/
│   └── gen_lower_link.py    内容层生成器（当前无 --check）
├── generated/               由生成器产出——禁止手写
│   ├── lower_link.hpp           裸机 C++：MsgId + POD 结构体 + 载荷编解码
│   └── message_table.md         消息表（防文档漂移）
├── tests/
│   ├── lower_link_test.cpp      生成物的契约测试
│   ├── test_gen.py              生成器测试（CI 的 test-python 作业跑）
│   ├── test_package_layout.py   三包身份与构建类型；两个 ROS 包分别通过 ament 注册
│   └── fixtures/sample.yaml     生成器测试样例——非真实协议
├── diesel_ros_interfaces_onboard/     ROS 2 接口包（onboard 域）
│   ├── package.xml
│   ├── CMakeLists.txt
│   ├── README.md                     包状态与边界说明
│   └── msg/
│       ├── VisionTarget.msg
│       ├── VisionTargetArray.msg
│       ├── VisionObservation.msg
│       ├── VisionObservationArray.msg
│       └── AutonomyIntent.msg
├── diesel_ros_interfaces_robolink/    ROS 2 接口包骨架（robolink 域）
│   ├── package.xml
│   ├── CMakeLists.txt
│   └── README.md
├── diesel_proto_codec_robolink/      纯协议编解码包骨架（robolink 域）
│   ├── package.xml
│   ├── CMakeLists.txt
│   └── README.md
└── .github/
    └── workflows/
        └── ci.yml           CI 工作流（组织可复用工作流；当前无 gen-check 作业）
```

> `diesel_ros_interfaces_onboard` 已有 `VisionTarget*` / `VisionObservation*` 四个消息（#21 定稿）；其余两个包无 `msg/`、`srv/`、`action/` 与字段定义；`diesel_proto_codec_robolink` 不依赖 ROS 2 运行时/ROS 消息。
> **禁止直接修改 `generated/` 下的任何文件**——改 `protocol/lower_link.yaml` 后运行 `python3 scripts/gen_lower_link.py` 并人工核对 `git diff`；当前生成器无 `--check`，CI 也未配置一致性检查。
> `lower_link` 定义消息后，生成器会产出 `generated/msg/<Name>.msg`。`protocol/lower_link.*` 与 `protocol/robolink.md` 均为候选，不代表已评审冻结。

## 已不在本树（仅历史）

- 旧视觉前后端契约的 `protocol/vision.md`、`protocol/vision.yaml`、`scripts/gen_vision.py`、`generated/vision.hpp`、`generated/vision_table.md`、`generated/msg/{GimbalCommand,Observation,ObservationArray,TrackedTarget,WorldSnapshot}.msg`、`tests/test_gen_vision.py`、`tests/vision_test.cpp` 按 D02/D06 退出在役；仓内不保留归档副本，仅 Git 历史可追溯。
- 退役全流程（D06 下游确认等）尚未完成；这里描述的是本仓在役文件范围，不是“退役完成”声明。

## 记录约束

MUST NOT 记录以下内容：

- `build/`、`install/`、`log/`、`.git/` 等依赖与产物目录
- 临时文件、缓存文件、日志文件
