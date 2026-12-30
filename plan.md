# 开发计划

> `feat/interfaces-phase2` 基于 `448ba54`；PR #23 已合入 `dev`（[PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23)，merge `91e061c`，2026-12-20；CI run 50493665588 四个 job 通过）；收尾 PR #26 已合入 `dev`（[PR #26](https://github.com/ZQU-Foray/diesel_interfaces/pull/26)，merge `8f61fae`，2026-12-24）；PR #7 已合入 `dev`（[PR #7](https://github.com/ZQU-Foray/diesel_interfaces/pull/7)，merge `fe4a1bb`，2026-12-24）。
> 发布前状态与授权公告见交付快照；下文原集成记录以 `27e0579` 为界，是 2026-12-19 的集成历史，合并与 CI 记录见 [PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23) 与 [CI run 50493665588](https://github.com/ZQU-Foray/diesel_interfaces/actions/runs/50493665588)。
> - 公告：<https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-7866386761>
> - 收尾：<https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-7867210337>
> 规范以 `foray_docs` 为准，本文件只记录本仓计划与待确认项。

## 任务列表

### Phase 2（#22）

- [x] 以最新 `origin/dev` 建立独立基线；不继承旧功能分支（D03/D04）
- [x] 建立三个 D17 目标包骨架（命名、包身份与构建入口可校验；无消息、无字段）
- [x] `README.md` / `tree.md` / `plan.md` / `decision.md` / `AGENTS.md` 对齐 Phase 1 规范；区分现状/候选/目标/历史；D11 排除机间态势
- [x] 旧视觉契约退役——本分支在役移除：定义/生成物/脚本/测试及相关 CI 引用移除（D02/D06）
- [ ] 旧视觉契约退役——D06 下游确认与组织记录：尚未完成，整体状态保持“退役中”，不得宣称退役完成
- [x] Phase 2 独立评审与验证：t4 生成/构建验证、t6 旧视觉退役评审、t13 独立收尾验收通过；t7 本地集成复核见 `phase2-evidence.md`

### Phase 3 及以后（待评审/待确认）

- [x] 首个机内公共契约：按 #21 定稿在 `diesel_ros_interfaces_onboard` 增加 `VisionTargetArray` / `VisionTarget` 与 `VisionObservationArray` / `VisionObservation`（PR #24）
- [ ] 其余机内公共契约：由 #20/#21/#25 等 RFC 确认后，按 `interface_contract.md` 评审再进入 onboard 包
- [ ] 填写 `lower_link` 消息表（算法组 + 电控组共同确定）
- [ ] 评审 `robolink` v0.2 的三个待裁决点（帧层归属/时间戳/消息号分段）
- [ ] 决定 `lower_link` / `robolink` 候选到 `diesel_proto_codec_robolink` / `diesel_ros_interfaces_robolink` 的归位与迁移（见下方建议）
- [ ] 跨组待确认（沿用现状，不在本仓强写）：周期与超时/失效阈值的权威落点（链路实现侧）；`frame_id` 是否采用与表示方式；下位机绝对时间来源
- [ ] 裁判系统消息：2027 裁判协议版本、官方消息清单与各消费者待 #20 确认；当前无已批准候选（仓内旧记录版本 `V1.7.0 (20241225)`，7 条消息）
- [ ] 待 #20 确认后同步 `foray_docs`：`algorithm_structure.md` 当前仍钉 `V1.7.0`，2027 追溯矩阵需同步更新（本仓只登记待办，不直接改该仓）
- [ ] 生成链与 CI 门禁：当前 `gen_lower_link.py` 无 `--check`、CI 无 gen-check；补生成器 `--check` 与 CI gen-check 门禁另行评审（本阶段不新增 CI）
- [x] 经用户授权发布分支并创建 PR #23 → `dev`。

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

### 实际本地提交（2026-12-19）

| 顺序 | type | 提交 | 内容 |
|---|---|---|---|
| 1 | `chore` | `0323696` | 建立三个 D17 目标包骨架（9 文件，无消息/字段/实现） |
| 2 | `refactor` | `79b97e2` | 移除旧视觉在役定义、生成物与测试链（12 文件） |
| 3 | `test` | `d73d132` | 修正测试与 CI 中过时的 gen-check 说明（仅注释） |
| 4 | `docs` | `80d6b39` | 对齐 README 的需求与状态 |
| 5 | `docs` | `71bf08f` | 同步 tree/plan/decision/AGENTS 治理文档 |
| 6 | `docs` | `7c97643` | 集成快照交付提交：归档 `PR_DRAFT.md`、`phase2-evidence.md` 并更新 plan/tree 最终本地状态 |
| 7 | `docs` | 本文件所在提交（t14 文档补证，不自引哈希） | 更正公告/权限描述，记录两条 #22 评论与集成快照 `7c97643`；不改实现 |

前 6 个提交构成集成快照 `7c97643`；第 7 个为后续文档补证。提交信息均按组织 Conventional Commits；无贴切 scope 时省略。最终复核、原树保全与命令结果见 `phase2-evidence.md`。

## 当前 Agent State

MERGED / 收尾文档已合入——PR #23 已于 2026-12-20 合入 `dev`（merge `91e061c`；8 个提交；1 APPROVED，`taozibb23`，2026-12-20T02:17:10Z；CI run 50493665588 四个 job 全绿：`cxx / lint-c`、`lint-python / lint-python`、`ros2 / build-ros2`、`test-python / test-python`；`gh pr view` 记录 changedFiles=32）；收尾 PR #26 已合入 `dev`（merge `8f61fae`，2026-12-24）；PR #7 已合入 `dev`（merge `fe4a1bb`，2026-12-24）。合并前 Humble 本地验证：`colcon build` 三包成功，`colcon test --return-code-on-test-failure` 通过，`colcon test-result --all` 4 条结果零错误、失败、跳过，`python3 -m pytest tests -q` 22 passed。

历史：PR #23 首次 ROS CI 曾因零测试失败；接入包身份测试后本地通过；PR #23 合并时远端 CI 四个 job 已通过，不再存在“待远端复验”。

当前实际待办（2026-12-24 合并后回读）：

- D06 下游确认及组织记录仍未完成：`diesel_interfaces` 仓内旧视觉在役文件已随 PR #23 移除；平台/装配/裁判等下游确认、跨仓文档/规划清理、旧分支引用清理与组织记录未完成；视觉停止旧引用时间未给出；#21 目标态势接口仍开放。整体状态保持“退役中”，不得宣称退役完成；跟踪：[#28](https://github.com/ZQU-Foray/diesel_interfaces/issues/28)。
- D04 旧分支：7 条旧线无负责人/备份确认回复；其中 PR #7（head `docs/robolink-status-accuracy`）已合入 `dev`（merge `fe4a1bb`，2026-12-24）；其余旧线一律保留、不删除、不改写历史。`feat/autonomy-intent`（4 提交，无 PR）与 `feat/vision-target-messages`（7 提交，PR #24）是 PR #23 之后的新增线，不在旧线清单；跟踪：[#27](https://github.com/ZQU-Foray/diesel_interfaces/issues/27)。
- PR #7 已合入 `dev`（merge `fe4a1bb`，2026-12-24）；Issue #15 保持开放。
- 收尾 PR #26 已合入 `dev`（merge `8f61fae`，2026-12-24）；Issue #22 收尾评论已发布（[评论 8033195227](https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-8033195227)）。
- 后续跟踪 Issue：#27（D04 旧分支确认）与 #28（D06 下游确认与跨仓清理）已创建；#15（CI gen-check）与 #21 保持开放。

评审记录（2026-12-19 集成历史）：首轮 F1–F4 修正提交类型、裁判协议状态、校验注释和进度；第二轮 F5–F6 修正提交范围与注释拆分，第三轮确认已修复。第三轮 F7–F8 修正过期状态与漏计本文件的问题：集成前 `git status --short -uall` 实测 8 项修改（5 份文档、3 处测试及 CI 文件）、12 项删除、9 个新增文件。t11 失败记录保留在任务历史，不计入通过记录。t13 独立收尾验收通过（只读复核 F1–F8 全部关闭、计数相符、D06/CI 未虚报、测试与构建证据可信）；t7 完成本地集成与最终复核；t14 仅做最终文档补证（公告/权限与提交快照），不改实现；详见 `phase2-evidence.md`。

## Before Snapshot（集成前）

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

## Integration Result（本地集成后）

base:         448ba54
branch:       feat/interfaces-phase2
commits:      集成快照 7c97643（0323696, 79b97e2, d73d132, 80d6b39, 71bf08f, 7c97643）+ t14 文档补证提交（本文件所在提交，不自引哈希）
working tree: clean（补证提交后复核 `git status --short -uall` 无输出）
remote:       （2026-12-19 集成前）快照未推送；PR #23 已合入 `dev`（`91e061c`，2026-12-20），CI run 50493665588 四个 job 通过。
handoff:      PR_DRAFT.md（目标 dev）、phase2-evidence.md（分支清点、验证、Phase 3 移交）

## 模糊点与待确认项

- 本仓接口尚未评审冻结，任务清单为方向性的；落地顺序以 `foray_docs/algorithm_structure.md` §9 演进阶段与各 RFC 结论为准
- 三包仅建立骨架与状态说明；首次消息/字段需经 `interface_contract.md` 准入评审
- 旧视觉退役的 D06 下游确认与全量迁移未完成；本分支移除在役文件不等于退役全流程完成
- 不得声称有自动 gen-check；CI 结果以实际 run 为准（PR #23 run 50493665588 四个 job 通过）

## Vector Backend Status

Backend: Markdown
Status:  ready
Environment: 仓库内 Markdown 文档（无外部向量后端）
Index: 本仓 `README.md` / `tree.md` / `decision.md`
Initialization: 2026-02-19
Commit: 448ba54

## Acceptance Criteria

> 以下为 2026-12-19 本地集成快照的验收记录；PR #23 已于 2026-12-20 合并，合并与 CI 证据见页首。

- [x] 三包骨架可被 `colcon build` 构建（无消息/字段/实现）——t4：`Summary: 3 packages finished`
- [x] `python3 -m pytest tests/test_gen.py -q` 通过——t4：19 passed（t8 修订后复跑见验证证据）
- [x] `git diff --check` 无输出——t4：`git diff HEAD --check` exit 0（t8 复跑）
- [x] 旧视觉在役引用清零——t4：12 个旧视觉文件删除、在役目录零引用，仅历史说明保留
- [ ] D06 下游确认与组织记录——旧视觉退役全流程尚未完成，不宣称退役完成
- [x] Phase 2 独立验收——t13 通过（只读复核）；结论随 `phase2-evidence.md` 归档
- [x] 本地逻辑提交与交付文档——集成快照 `7c97643`（6 个单元提交）+ t14 文档补证提交；仅含已审 t2/t3 文件与交付文档；提交哈希见上表与 `phase2-evidence.md`
- [x] 原树保全复核——旧树仍 `bea6e72`、仅未跟踪 `PR_DRAFT.md`（sha256 未变），未改其他仓
- [x] 交付物不声称 CI 绿灯、不声称退役完成（仅列本地验证证据；CI 需 PR 后判定）
