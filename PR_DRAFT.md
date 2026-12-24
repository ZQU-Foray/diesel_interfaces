# PR 草案：Phase 2 隔离基线、三包骨架与旧视觉在役退役

> **状态（2026-12-24 合并后回读）**：本文是 2026-12-19 的本地 PR 草案与历史记录；[PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23) 已于 2026-12-20 合入 `dev`（merge `91e061c`；8 个提交、32 个文件；1 APPROVED；CI run 50493665588 四个 job 通过）。原文“尚未 push、尚未创建远端 PR”是 2026-12-19 当时状态，现已过时。收尾文档已由 [PR #26](https://github.com/ZQU-Foray/diesel_interfaces/pull/26) 合入 `dev`（merge `8f61fae`，2026-12-24）；PR #7 已合入 `dev`（merge `fe4a1bb`，2026-12-24）；当前状态见 `plan.md`。
> **标题**：`chore: 建立 Phase 2 隔离基线、三包骨架与治理文档并移除旧视觉在役文件`
> **目标分支**：`dev`
> **源分支**：`feat/interfaces-phase2`（本地，基于 `origin/dev` `448ba545d91d8dc08d6531b22d3290c78dc2f335`）
> **关联**：diesel_interfaces#22；校正公告 <https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-7866386761>；收尾评论 <https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-7867210337>；相关 #15、#20（均不因本 PR 关闭）
> **证据与移交**：见仓内 `phase2-evidence.md`

## 摘要

按 `foray_docs` Phase 1 裁决（`fcc3d1f`）与 #22 要求，在最新 `origin/dev` 上重建隔离基线并完成 Phase 2 本地交付：

- 建立三个 D17 目标包骨架：`diesel_ros_interfaces_onboard`、`diesel_ros_interfaces_robolink`（`ament_cmake`）与 `diesel_proto_codec_robolink`（纯 CMake，D14）；仅 `package.xml`、`CMakeLists.txt`、包内 `README.md`，无 msg/srv/action、无字段、无编解码实现，版本 `0.0.0`、未发布。
- 按 D02/D06 移除旧视觉契约在役的 12 个文件（定义、生成器、生成物、五个 `.msg`、测试），不保留归档副本；仅 Git 历史可追溯，不预设替代类型。
- 对齐 `README.md`、`tree.md`、`plan.md`、`decision.md`、`AGENTS.md`：区分现状/候选/目标/历史；声明当前无已冻结公共契约；D11 排除机间直接通信与态势协议；裁判系统协议与消息清单待 #20 确认；旧视觉仅作历史。
- 修正 `tests/test_gen.py`、`tests/lower_link_test.cpp`、`.github/workflows/ci.yml` 中过时的 gen-check 说明（仅注释，不改行为，不新增 CI）。
- 归档本地提交证据、脱敏分支清点、验证记录、PR 草案与 Phase 3 移交。

## 提交与变更统计

前 6 个提交构成集成快照 `7c97643`；第 7 个为后续文档补证 `27e0579`（2026-12-19，不自引哈希）。PR #23 最终还包含第 8 个提交 `1c23d82`（`test: 将 ROS 接口包身份校验接入 colcon 测试门禁`，新增 `tests/test_package_layout.py` 并调整三包测试接入），故 PR 共 8 个提交、32 个文件；下表 1–7 保留 2026-12-19 原记录。

| 顺序 | type | 提交 | 内容 |
|---|---|---|---|
| 1 | `chore` | `0323696` | 建立三个 D17 目标包骨架 |
| 2 | `refactor` | `79b97e2` | 移除旧视觉契约在役定义、生成物与测试链 |
| 3 | `test` | `d73d132` | 修正测试与 CI 中过时的 gen-check 说明 |
| 4 | `docs` | `80d6b39` | 对齐 README 的 Phase 2 需求与状态 |
| 5 | `docs` | `71bf08f` | 同步 tree/plan/decision/AGENTS 治理文档 |
| 6 | `docs` | `7c97643` | 集成快照交付提交：归档 PR 草案与 Phase 2 证据，更新 plan/tree 最终本地状态 |
| 7 | `docs` | 本文件所在提交（t14 文档补证，不自引哈希） | 更正公告/权限描述，记录两条 #22 评论与集成快照；不改实现 |

相对基线 `448ba54`：5 份文档修改、3 处测试/CI 文件修改、12 项删除、9 个三包文件新增、2 个交付文档新增，第 8 个提交另新增 `tests/test_package_layout.py`；合计 8 修改 + 12 删除 + 12 新增 = 32 个文件（与 `gh pr view` changedFiles=32 一致）。第 7 项仅修订文档，不新增文件。提交类型符合组织 Conventional Commits；文档/构建/测试类无贴切 scope 时省略 scope。

## 验证（2026-12-19 本地验证；当时远端 CI 未运行，最终结果见页首状态）

- `git diff 448ba54..HEAD --check`：exit 0，无输出。
- `PYTHONDONTWRITEBYTECODE=1 python3 -m pytest tests -q -p no:cacheprovider`：19 passed（2026-12-19 快照；第 8 个提交接入包身份测试后为 22 passed，见 `plan.md` 页首）。
- PyYAML `safe_load`：`.github/workflows/ci.yml`、`protocol/lower_link.yaml` 均解析成功。
- `g++ -std=c++17 -Wall -Wextra -Werror -I generated tests/lower_link_test.cpp` 编译并运行：3 项 ok、“全部通过”。
- ROS 2 Humble：`colcon list` 恰 3 包；`colcon build --symlink-install --packages-select` 三包 → `Summary: 3 packages finished`。
- 生成一致性：隔离副本重生成与工作树逐字节一致；`--check` 被忽略且仍重写生成物（exit 0）；`max_payload 250→251` 金丝雀使 `lower_link.hpp` 变为 `243a4893371b746e7110ffe0885d195192a1d8a59fad1cc27108f40070d51899`，恢复 YAML 后所有哈希复原。详见 `phase2-evidence.md`。
- 受保护文件：`protocol/lower_link.*`、`protocol/robolink.md`、`scripts/gen_lower_link.py`、两个生成物、`tests/fixtures/sample.yaml`、`.diesel-layer`、`requirements.txt` 与基线一致；`scripts/gen_lower_link.py:15` 与 `protocol/lower_link.yaml:8` 旧注释留待 #15。
- 旧树 `/home/ryanz/Projects/diesel_interfaces` 仍 `bea6e72`、仅未跟踪 `PR_DRAFT.md`（sha256 未变）；未删分支、未 prune、未改其他仓。
- **不声称**：远端 CI 绿灯、自动 gen-check、rosdep 已验证、旧视觉退役全流程完成。

## 评审记录

- 首轮评审 F1–F4（提交类型/scope、裁判协议状态、校验注释、plan 快照与验收）已修；第二轮 F5–F6（授权 scope 词表与省略、docs/test 拆分）已修；第三轮 F7–F8（过期状态、8M 计数）已修；F1–F8 全部关闭。
- t11 失败记录保留在任务历史，不计入通过记录；t12 仅修 F7/F8；t13 用户裁决后的独立收尾验收**通过**（只读，未改实现）；t7 完成本地集成与最终复核；t14 仅做最终文档补证（公告/权限与提交快照），不改实现。本 PR 草案不代替独立评审。

## 未完成、待确认与不在本 PR 范围

- **D06**：本分支移除在役文件不等于退役全流程完成；PR #23 的仓内移除早于 E1 要求的下游确认链闭合（平台/装配/裁判等下游未确认），跨仓清理与组织记录仍待完成，整体保持“退役中/未完成”。
- **#15**：生成器 `--check` 与 CI gen-check 门禁未实现；旧注释未改。
- **#20**：2027 裁判协议版本、官方消息清单与消费者未确认；`V1.7.0` 仅为旧记录版本；`foray_docs` 同步待办。
- **候选协议**：`lower_link` 消息表未填、`robolink` 三个待裁决点未决；不批准、不冻结、不迁移字段。
- **旧分支**：远端 5 条旧线 + 本地 3 条旧线去重为 6 条 + `origin/feat/lower-link-protocol` 残留跟踪引用；负责人待确认，全部保留，不删、不 prune。旧树 `feat/robolink-rebase` 相对 `origin/dev` 独有 29 个提交（`--not --remotes` 28），指定 4 个提交均在。PR #23 之后新增 `feat/autonomy-intent`（4 提交，无 PR）与 `feat/vision-target-messages`（7 提交，PR #24），不在 D04 旧线清单，不并入旧线处理。
- **其他仓**：跨仓残留引用仅做只读调查，未修改；扫描局限见 `phase2-evidence.md`。
- **#22 评论**：公告与收尾评论已由 Captain 按授权发布（链接见上）；仅 Captain 可发 #22 评论，集成成员未直接发表评论。
- **CI**：2026-12-19 时待推送后由远端运行判定；最终 [run 50493665588](https://github.com/ZQU-Foray/diesel_interfaces/actions/runs/50493665588) 四个 job 通过（`cxx / lint-c`、`lint-python / lint-python`、`ros2 / build-ros2`、`test-python / test-python`）。

## Phase 3 移交清单

- [ ] 首个机内公共契约经 #20/#21 与 `interface_contract.md` 评审后进入 `diesel_ros_interfaces_onboard`
- [ ] 填写 `lower_link` 消息表（算法组 + 电控组）
- [ ] 评审 `robolink` v0.2 三个待裁决点
- [ ] 决定 `lower_link` / `robolink` 到 `diesel_proto_codec_robolink` / `diesel_ros_interfaces_robolink` 的归位与迁移
- [ ] 补生成器 `--check` 与 CI gen-check 门禁，处理 #15 旧注释
- [ ] 待 #20 确认后同步 `foray_docs` 与裁判系统消息入库
- [ ] 完成 D06 下游确认与组织记录
- [ ] 确认旧分支负责人与处置（PR #7、#15 Issue、残留跟踪引用禁止 prune）
- [ ] 清理其他仓残留引用
- [x] 经用户再次明确确认后，由 Captain/负责人推送分支、创建目标为 `dev` 的 PR、记录 PR 编号与 CI 结果——已完成：[PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23)（2026-12-20 合入 `dev`，merge `91e061c`，8 个提交、32 个文件；CI run 50493665588 四个 job 通过；1 APPROVED）

## 提交前检查

- [x] 2026-12-19 仅本地写入 `/home/ryanz/Projects/diesel_interfaces-phase2`（集成成员；历史检查）；2026-12-24 收尾在独立 worktree `/home/ryanz/Projects/diesel_interfaces-closeout` 修订，未动旧树
- [x] 2026-12-19 当时未 push、未创建远端 PR、未删分支、未 prune、未改写历史、未改其他仓；集成成员未直接发 #22 评论（后续 PR #23 由 Captain/负责人按用户确认推送、创建并合入）
- [x] #22 公告与收尾评论由 Captain 按授权发布（链接见上）；仅 Captain 可发 #22 评论
- [x] 旧树与 refs 保全复核通过
- [x] 推送 `feat/interfaces-phase2`——已完成：[PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23)（2026-12-20 合入 `dev`，merge `91e061c`）
- [x] 创建 PR → `dev`——已完成：[PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23)；8 个提交、32 个文件；CI run 50493665588 四个 job 通过
- [x] 2026-12-24 收尾：在 `docs/phase2-closeout-status` 修订收尾文档，后由 [PR #26](https://github.com/ZQU-Foray/diesel_interfaces/pull/26) 合入 `dev`（merge `8f61fae`，2026-12-24）
