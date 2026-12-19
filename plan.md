# 开发计划

> 状态截至 2026-12-19：基线 `feat/interfaces-phase2`（自最新 `origin/dev` `448ba54` 切出）。
> 规范以 `foray_docs` 为准，本文件只记录本仓计划与待确认项。

## 任务列表

### Phase 2（#22）

- [x] 以最新 `origin/dev` 建立独立基线；不继承旧功能分支（D03/D04）
- [x] 建立三个 D17 目标包骨架（命名、包身份与构建入口可校验；无消息、无字段）
- [x] `README.md` / `tree.md` / `plan.md` / `decision.md` / `AGENTS.md` 对齐 Phase 1 规范；区分现状/候选/目标/历史；D11 排除机间态势
- [ ] 旧视觉契约退役（D02/D06）：本分支执行在役定义/生成物/脚本/测试/CI 引用移除；D06 下游确认与组织记录尚未完成，状态保持“退役中”，不得宣称完成
- [ ] Phase 2 独立评审与验证（构建、生成一致性、退役与保全证据由验证/评审单元给出）

### Phase 3 及以后（待评审/待确认）

- [ ] 首个机内公共契约：由 #20/#21 等 RFC 确认真实生产者/消费者、维护者与最小接口后，按 `interface_contract.md` 评审，再进入 `diesel_ros_interfaces_onboard`
- [ ] 填写 `lower_link` 消息表（算法组 + 电控组共同确定）
- [ ] 评审 `robolink` v0.2 的三个待裁决点（帧层归属/时间戳/消息号分段）
- [ ] 决定 `lower_link` / `robolink` 候选到 `diesel_proto_codec_robolink` / `diesel_ros_interfaces_robolink` 的归位与迁移（见下方建议）
- [ ] 跨组待确认（沿用现状，不在本仓强写）：周期与超时/失效阈值的权威落点（链路实现侧）；`frame_id` 是否采用与表示方式；下位机绝对时间来源
- [ ] 裁判系统消息：2027 裁判协议版本、官方消息清单与各消费者待 #20 确认；当前无已批准候选（仓内旧记录版本 `V1.7.0 (20241225)`，7 条消息）
- [ ] 待 #20 确认后同步 `foray_docs`：`algorithm_structure.md` 当前仍钉 `V1.7.0`，2027 追溯矩阵需同步更新（本仓只登记待办，不直接改该仓）
- [ ] 生成链与 CI 门禁：当前 `gen_lower_link.py` 无 `--check`、CI 无 gen-check；补生成器 `--check` 与 CI gen-check 门禁另行评审（本阶段不新增 CI）

## 候选内容处置建议（仅建议，未批准；不冻结字段）

| 内容 | 现状 | 建议 |
|---|---|---|
| `protocol/lower_link.md` + `protocol/lower_link.yaml` | 内容层候选；消息表未填写 | **保留**为候选，由算法组 + 电控组补消息表并走契约评审；**待评审**后再决定内容层定义是否迁移，本轮不迁 |
| `protocol/robolink.md` v0.2 | 帧层 + 内容层全栈候选；三个待裁决点未决 | **保留**为候选待评审；帧层/内容层拆分及与 `lower_link` 收敛后再定归位 |
| `scripts/gen_lower_link.py` + `generated/lower_link.hpp` + `generated/message_table.md` + `tests/test_gen.py` | 当前在役生成链（无 `--check`） | 暂留原位，避免与候选评审耦合；迁入 `diesel_proto_codec_robolink` 需另行评审生成链、C++ 命名空间/include 根与测试落点（**迁移建议**，待评审） |
| 旧视觉五类型及生成链 | 按 D02/D06 退出在役（本分支执行移除；仅 Git 历史） | **不迁移**；不预设替代类型；视觉业务另议 |

> 以上均为**建议**，不构成批准、冻结或迁移决定；字段与类型以各自契约评审结论为准。

## 提交拆分建议（供集成）

按逻辑单元拆分。`docs` / `chore` / `refactor` 是**提交 type**；组织允许的 type 为 feat/fix/docs/style/refactor/perf/test/chore（没有 `build`；构建/工具/依赖类归 `chore`，若按新功能交付则用 `feat`）。scope 只使用本仓授权词表 `msg` `srv` `action` `referee` `map`（`comms` 仅历史/未来，当前不用）；文档、构建、测试/CI 类单元没有贴切 scope 时**省略 scope**，不得套用未授权 scope。subject 在提交前按组织规范核对（§6.2 与组织 CONTRIBUTING）。

1. `docs`: README 需求与状态对齐（D11 排除、旧视觉仅历史、三包状态与接口口径）
2. `docs`: 治理文档同步（`tree.md` / `plan.md` / `decision.md` / `AGENTS.md`）
3. `chore`: 三包骨架（`package.xml` / `CMakeLists.txt` / 包内 `README.md`，无消息/字段；若按新功能交付用 `feat`）
4. `refactor`: 旧视觉契约退役（独立单元；仅移除在役引用，不保留归档）
5. `test`: 测试与 CI 注释修订（`tests/test_gen.py` / `tests/lower_link_test.cpp` / `.github/workflows/ci.yml` 中过时的 gen-check 说明；仅注释、不改行为；或按集成单元评审结论单列）

实际拆分与提交信息由集成单元按评审结果确定。

## 当前 Agent State

REVIEW——三包构建、本地验证及仓内旧视觉移除评审已通过。治理文档已按三轮意见修订，独立验收通过后方可集成。D06 下游确认和组织记录仍待完成，远端 CI 未运行。

评审记录：首轮 F1–F4 修正提交类型、裁判协议状态、校验注释和进度；第二轮 F5–F6 修正提交范围与注释拆分，第三轮确认已修复。第三轮 F7–F8 修正过期状态与漏计本文件的问题：集成前 `git status --short -uall` 实测 8 项修改（5 份文档、3 处测试及 CI 文件）、12 项删除、9 个新增文件。

## Before Snapshot

commit hash:   448ba54
branch:        feat/interfaces-phase2
modified files:
- 文档：README.md, tree.md, plan.md, decision.md, AGENTS.md
- 测试/CI 注释：tests/test_gen.py, tests/lower_link_test.cpp, .github/workflows/ci.yml
- 退役删除（12）：protocol/vision.md, protocol/vision.yaml, scripts/gen_vision.py, generated/vision.hpp,
  generated/vision_table.md, generated/msg/{GimbalCommand,Observation,ObservationArray,TrackedTarget,
  WorldSnapshot}.msg, tests/test_gen_vision.py, tests/vision_test.cpp
- 新增三包骨架（9）：diesel_ros_interfaces_onboard/, diesel_ros_interfaces_robolink/,
  diesel_proto_codec_robolink/ 各 CMakeLists.txt, package.xml, README.md
risk level:    L1

## 模糊点与待确认项

- 本仓接口尚未评审冻结，任务清单为方向性的；落地顺序以 `foray_docs/algorithm_structure.md` §9 演进阶段与各 RFC 结论为准
- 三包仅建立骨架与状态说明；首次消息/字段需经 `interface_contract.md` 准入评审
- 旧视觉退役的 D06 下游确认与全量迁移未完成；本分支移除在役文件不等于退役全流程完成
- 不得声称 CI 绿灯或有自动 gen-check；验证以实际命令与证据为准

## Vector Backend Status

Backend: Markdown
Status:  ready
Environment: 仓库内 Markdown 文档（无外部向量后端）
Index: 本仓 `README.md` / `tree.md` / `decision.md`
Initialization: 2026-02-19
Commit: 448ba54

## Acceptance Criteria

- [x] 三包骨架可被 `colcon build` 构建（无消息/字段/实现）——t4：`Summary: 3 packages finished`
- [x] `python3 -m pytest tests/test_gen.py -q` 通过——t4：19 passed（t8 修订后复跑见验证证据）
- [x] `git diff --check` 无输出——t4：`git diff HEAD --check` exit 0（t8 复跑）
- [x] 旧视觉在役引用清零——t4：12 个旧视觉文件删除、在役目录零引用，仅历史说明保留
- [ ] D06 下游确认与组织记录——旧视觉退役全流程尚未完成，不宣称退役完成
- [ ] Phase 2 独立验收：核对治理文档修订、变更清单及验证证据，验收结论随集成记录归档
- [x] 交付物不声称 CI 绿灯、不声称退役完成（仅列本地验证证据；CI 需 PR 后判定）
