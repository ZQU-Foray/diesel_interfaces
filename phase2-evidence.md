# Phase 2 交付证据（diesel_interfaces#22）

> 记录时间：2026-12-19（Asia/Shanghai）；2026-12-24 收尾注记：PR #23 已于 2026-12-20 合入 `dev`（merge `91e061c`；8 个提交、32 个文件；1 APPROVED；CI run 50493665588 四个 job 通过）；收尾文档已由 [PR #26](https://github.com/ZQU-Foray/diesel_interfaces/pull/26) 合入 `dev`（merge `8f61fae`，2026-12-24）；PR #7 已合入 `dev`（merge `fe4a1bb`，2026-12-24）。本文以下为 2026-12-19 的本地交付证据与历史记录；过时的“尚未推送/远端 CI 未运行”标注见各节注记。
> 基线：2026-12-19 集成前 `origin/dev` `448ba545d91d8dc08d6531b22d3290c78dc2f335`，从该提交切出 `feat/interfaces-phase2`；当前（2026-12-24 合并后回读）`origin/dev` 为 `8f61fae`（收尾 PR #26 merge；此前 PR #23 merge 为 `91e061c5398f57f2ae580a8788e70f4056dac154`）。
> 依据公告：<https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-7866386761>（公告正文不在本仓逐字复制；以下校正事实以该链接与任务分派为准）；收尾评论：<https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-7867210337>。
> 范围：全部写入仅在 `/home/ryanz/Projects/diesel_interfaces-phase2`；旧树与其他仓只读；集成成员未执行 push、建远端 PR、删分支、prune、改写历史或远端评论。公告与收尾评论已由 Captain 按授权在 #22 发布（链接见上；仅 Captain 可发 #22 评论）；2026-12-19 时推送与创建 PR 待用户再次明确确认——后续已由 [PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23) 完成（2026-12-20 合入 `dev`）。2026-12-24 收尾文档已由 [PR #26](https://github.com/ZQU-Foray/diesel_interfaces/pull/26) 合入 `dev`（merge `8f61fae`）；收尾评论见 [Issue #22 评论 8033195227](https://github.com/ZQU-Foray/diesel_interfaces/issues/22#issuecomment-8033195227)。

## 1. 本地提交

| 顺序 | type | 提交哈希 | 内容 |
|---|---|---|---|
| 1 | `chore` | `0323696e4b0b55e806a35e46d21936e57c447b12` | 建立三个 D17 目标包骨架（9 文件；无消息/字段/实现） |
| 2 | `refactor` | `79b97e239bac2bcbe7a6c00c2a296d304ae0ff81` | 移除旧视觉在役定义、生成物与测试链（12 文件） |
| 3 | `test` | `d73d1324239c38c7aa551581a30155ae13187ad2` | 修正测试与 CI 中过时的 gen-check 说明（仅注释） |
| 4 | `docs` | `80d6b395405e1df43599357e118af87a3ff18dc5` | 对齐 README 的 Phase 2 需求与状态 |
| 5 | `docs` | `71bf08f1e74680a837fcfe3bcf8414587f4b3968` | 同步 tree/plan/decision/AGENTS 治理文档 |
| 6 | `docs` | `7c97643a6addd1cde6023b527be7afe40ca51d40` | 集成快照交付提交：归档 `PR_DRAFT.md`、`phase2-evidence.md` 并更新 plan/tree 最终本地状态 |
| 7 | `docs` | 本文件所在提交（t14 文档补证，不自引哈希） | 更正公告/权限描述，记录两条 #22 评论与集成快照 `7c97643`；不改实现 |

- 基线：`448ba54`；前 6 个提交构成集成快照 `7c97643`，`feat/interfaces-phase2` 相对 `origin/dev` 领先 6、落后 0；其后第 7 个提交为本次 t14 文档补证（提交后领先 7、落后 0）。
- 提交类型按组织 Conventional Commits；文档/构建/测试类无贴切 scope，故省略 scope。
- 集成快照提交后工作树 clean；本次文档补证提交后再次复核 `git status --short -uall` 无输出。第 7 个提交自身的哈希不在本文件自引，提交后由 `git log -1 -- phase2-evidence.md` 读取（最终为 `27e0579`）。PR #23 还包含第 8 个提交 `1c23d82`（`test: 将 ROS 接口包身份校验接入 colcon 测试门禁`，新增 `tests/test_package_layout.py` 并调整三包测试接入），故 PR 共 8 个提交、32 个文件（`gh pr view` changedFiles=32）。
- 变更范围（2026-12-19 集成快照）：5 份文档、3 处测试/CI 文件、12 项旧视觉删除、9 个三包新增文件、2 个交付文档；第 7 项仅修订 3 份文档，不新增文件。PR #23 第 8 个提交另新增 `tests/test_package_layout.py` 并调整三包测试接入，合计 32 个文件。

## 2. 旧分支清点（脱敏）

> 负责人一栏均为**待确认**；不在本仓/本阶段确定归属。旧分支一律保留、不删除、不改写、不 push、不 prune。

公告校正：远端 5 条旧线；`origin/feat/lower-link-protocol` 仅为残留跟踪引用，远端已无此分支，禁止 prune；本地 3 条旧线；去重后 6 条旧线 + 1 条残留跟踪引用。旧树 `feat/robolink-rebase` 相对 `origin/dev` 独有 29 个提交，`git rev-list HEAD --not --remotes` 为 28（合并提交 `8d550ad` 可达远端分支），指定的 4 个提交均在旧树且不在任何远端分支。

| ref | 位置 | tip | 相对 `origin/dev` 独有 | 状态 / 备注 | 负责人 | 处置 |
|---|---|---|---|---|---|---|
| `origin/chore/update-codeowners` | 远端 | `92f0c763f7cb560a4ae00abba2c0588af02a26f8` | 1 | PR #8 已合并；无实质未合并成果 | 待确认 | 保留远端旧线 |
| `docs/robolink-status-accuracy` | 本地 + 远端 | `f238ab2a13d48956cafd916600547a8b70acb15c` | 1 | 2026-12-19 时 PR #7 OPEN；2026-12-24 已合入 `dev`（merge `fe4a1bb`）；协议状态修正 1 个提交 | 待确认 | PR #7 处置已完成 |
| `origin/feat/vision-contract` | 远端 | `0ed16a4d4d716fdb1e9d24c52baaeb0ab1d8707b` | 0 | PR #5 已合并 | 待确认 | 保留远端旧线 |
| `feat/vision-contract-freeze` | 本地 + 远端 | `0c5e3d8d22d93cec982047fb5e01c31c1273c179` | 0 | PR #6 已合并 | 待确认 | 保留 |
| `origin/feat/vision-msgs` | 远端 | `da374d46ad6e59beb82a42d14b064577d261b7ae` | 1 | 未发现对应 PR；旧视觉 ROS 打包试验，不继承 | 待确认 | 保留远端旧线 |
| `feat/robolink-rebase` | 本地（旧树） | `bea6e7258ce05728ee77c42a70e236a58354d722` | 29（`--not --remotes` 28） | 无 PR；含旧 PR 草案 4 个提交，旧树只读保全 | 待确认 | 保留，不合并、不删除 |
| `origin/feat/lower-link-protocol` | 仅本地残留跟踪引用（远端无此分支） | `9bd1e24f436dd5c7f338db42a0aafa6da4d22268` | 7 | 历史 PR #1 已合并、PR #3 已关闭；**禁止 prune** | 待确认 | 保留跟踪引用 |

> 2026-12-24 合并后回读：`docs/robolink-status-accuracy` 的 [PR #7](https://github.com/ZQU-Foray/diesel_interfaces/pull/7) 已合入 `dev`（merge `fe4a1bb`）；本表其余状态为 2026-12-19 清点快照。

其他核对：远端当前共有 7 个 heads（含 `dev` `448ba54` 与 `main` `4005096`）；本地 `dev` 为 `9235f49`（落后 `origin/dev` 4 个提交）。`origin/feat/lower-link-protocol` 经 `git ls-remote --heads origin feat/lower-link-protocol` 复核为空（0 行）。

旧树保全复核：`/home/ryanz/Projects/diesel_interfaces` 仍为分支 `feat/robolink-rebase`、HEAD `bea6e7258ce05728ee77c42a70e236a58354d722`；`git status --porcelain=v1 -uall` 仅 `?? PR_DRAFT.md`；该文件 sha256 `ddc20ebfe5f581286872ae6d3af5ad7e12e2ec7845ffe4a6a8210ccd0b576500` 未变。

旧树 4 个指定提交均在旧 HEAD 祖先内、且均不在任何远端分支可达范围：`5f3a5e0f43753ce7c0e1bbcbf44523c7b50f6dd0`、`06e6944cb0a82935b262e12fd032a29df9f142b2`、`067dd6d99929915873c4758b4cbd18cd89a0adc1`、`bea6e7258ce05728ee77c42a70e236a58354d722`。

### 跨仓扫描局限

- 仅对本机现有工作树与默认/已拉取分支做只读文本扫描；未覆盖全部远端旧分支、未合并 PR diff、未检出的 worktree。
- grep 使用默认忽略规则；未扫描组织审计归档目录；`foray_docs` 本地检出落后，规范以 `origin/main` `fcc3d1f` 为准。
- 只验证文本引用，未做运行时验证；其他仓的残留注释/规划文档（视觉后端、导航、元仓历史文档、组织仓审计证据等）仍存在，由各仓负责人后续清理，本仓不修改。
- 旧分支负责人均未在本次任务中确认，故全部标为“待确认”。

## 3. 修订整合与 t4 差异

- **t4（早期独立验证）**：验证的是当时 15 个修改/新增文件（5 份文档、`tests/test_gen.py`、9 个三包文件）与 12 个删除文件；当时 `ci.yml` 与 `tests/lower_link_test.cpp` 尚与 `448ba54` 相同，README/plan 也未包含后续修订。
- **t8（第二轮修复）**：修正 F1–F4——提交 type/scope 说明、裁判协议改为“待 #20 确认”并删除越权归因、`tests/lower_link_test.cpp` 与 `ci.yml` 的 gen-check 注释改为“当前无 gen-check/需手动”、plan 快照与验收项更新。
- **t10（第三轮修复）**：修正 F5–F6——scope 仅用本仓授权词表或省略；docs 与 test/CI 注释拆分清楚。
- **t12（Captain 裁决后修订）**：修正 F7–F8——改为工程里程碑、清除过期待办状态、补记集成前实测 8M/12D/9??。
- **t13（独立收尾验收）**：只读复核通过——F1–F8 全部关闭、计数相符、D06 与 CI 未虚报、测试/构建证据可信、原树与 refs 未变。
- **t7（本地集成）**：按最终树重新验证 CI YAML、C++、pytest、三包构建、生成一致性/金丝雀、格式与保全，并补齐交付文档。最终差异比 t4 多出：`ci.yml` 与 `tests/lower_link_test.cpp` 的注释修订、README/plan 的 t8/t10/t12 修订、以及 `PR_DRAFT.md` 与 `phase2-evidence.md` 两个交付文档。
- **t14（最终文档补证）**：Captain 终检指出公告/评论描述与既成事实不符；仅修正 `PR_DRAFT.md`、`phase2-evidence.md`、`plan.md` 的评论/权限描述与提交快照，未改实现，未执行远端操作。
- **t11 失败记录**保留在任务历史，不计入通过记录；t12 仅修 F7/F8，未自行验收。

受保护文件核对：`protocol/lower_link.md`、`protocol/lower_link.yaml`、`protocol/robolink.md`、`scripts/gen_lower_link.py`、`generated/lower_link.hpp`、`generated/message_table.md`、`tests/fixtures/sample.yaml`、`.diesel-layer`、`requirements.txt` 与基线 `448ba54` 完全一致；`scripts/gen_lower_link.py:15` 与 `protocol/lower_link.yaml:8` 的旧注释留待 #15，未改候选与生成器。

## 4. 最终验证记录（t7 复核）

以下命令均在 `/home/ryanz/Projects/diesel_interfaces-phase2` 执行。

| 项目 | 命令 | 结果 |
|---|---|---|
| diff 空白检查 | `git diff 448ba54..HEAD --check` | exit 0，无输出 |
| Python 测试 | `PYTHONDONTWRITEBYTECODE=1 python3 -m pytest tests -q -p no:cacheprovider` | 19 passed in 0.29s，exit 0 |
| YAML 解析 | PyYAML `safe_load` 解析 `.github/workflows/ci.yml` 与 `protocol/lower_link.yaml` | 均成功，exit 0 |
| C++ 契约测试 | `g++ -std=c++17 -Wall -Wextra -Werror -I generated tests/lower_link_test.cpp -o /tmp/lower_link_test_final && /tmp/lower_link_test_final` | 编译 exit 0；运行 3 项 ok、“全部通过”，exit 0 |
| ROS 包发现 | `colcon list`（source ROS 2 Humble） | 恰 3 包：`diesel_proto_codec_robolink (ros.cmake)`、两个 ROS 包 `(ros.ament_cmake)` |
| 三包构建 | `colcon build --symlink-install --packages-select diesel_ros_interfaces_onboard diesel_ros_interfaces_robolink diesel_proto_codec_robolink`（build/install/log 指向 /tmp） | `Summary: 3 packages finished [1.44s]`，exit 0 |
| 旧视觉路径 | `find` 查 `*.msg`/`*.srv`/`*.action`/`*.idl`、`msg/srv/action` 目录与 `*vision*` | 全部无输出（仅历史说明文字保留） |
| 三包结构 | 核对目录基名、`<name>`、`project()`、版本与包内文件数 | 三者逐字一致；`0.0.0`；每包恰 3 个文件；无消息/字段/实现 |
| 编码/空白 | 对最终修改/新增文件检查 UTF-8、LF、末尾换行、行尾空白 | 全部通过，无异常 |

### 生成一致性与 `--check` 隔离记录

`--check` 当前**不是真实校验**：两个生成器都不解析参数，传入 `--check` 仍会重写生成物并退出 0。t7 在 `/tmp` 隔离副本复跑，未触碰工作树：

- 隔离副本执行 `python3 scripts/gen_lower_link.py --check`：exit 0，输出“生成 generated/lower_link.hpp”“生成 generated/message_table.md”，即忽略 `--check` 并重写；重生成后与工作树 `cmp` 均逐字节一致。
- 工作树与隔离重生成哈希一致：`generated/lower_link.hpp` `9138150833e89606f750dddd4c4c27e0348985c071d361f0db0db6be44d3775a`；`generated/message_table.md` `d9ffa74b9dd6fa1ec6d3108e051a776315f018ed9435e2dd80bedb80d88ea8a6`；`protocol/lower_link.yaml` `420f7ad2815218a65111babe8080bc394d3f7d45ac4db7b825d0c79f01d720df`。
- 金丝雀：隔离副本把 `protocol/lower_link.yaml` 的 `max_payload: 250` 改为 `251` 后重生成，`generated/lower_link.hpp` 变为 `243a4893371b746e7110ffe0885d195192a1d8a59fad1cc27108f40070d51899`（可被 diff 检出）。
- 还原：恢复原 YAML 并重生成后，`lower_link.hpp`、`message_table.md`、`lower_link.yaml` 均复原为上述哈希，`cmp` 与工作树一致。
- 结论：当前只能人工重生成并核对 `git diff`；补生成器 `--check` 与 CI gen-check 门禁列入 Phase 3 / #15，不声称已有自动门禁或 CI 绿灯。

## 5. 遗留与待确认

- **D06**：PR #23 已完成本仓在役文件移除，但移除早于 E1 要求的下游确认链闭合（平台/装配/裁判等下游未确认）；D06 下游确认、跨仓清理、组织记录与全量迁移尚未完成；整体保持“退役中/未完成”，不得宣称退役完成。
- **#15**：`scripts/gen_lower_link.py:15` 与 `protocol/lower_link.yaml:8` 的旧注释未改；补生成器 `--check` 与 CI gen-check 门禁待另行评审。
- **#20**：2027 裁判协议版本、官方消息清单与消费者待确认；`V1.7.0 (20241225)` 仅为仓内旧记录版本。确认后需同步 `foray_docs`（`algorithm_structure.md` 仍钉 V1.7.0、2027 追溯矩阵需更新），本仓不直接改该仓。
- **lower_link / robolink 候选**：`lower_link` 消息表待算法组 + 电控组填写；`robolink` v0.2 三个待裁决点（帧层归属/时间戳/消息号分段）未决；是否及如何迁入 `diesel_proto_codec_robolink` / `diesel_ros_interfaces_robolink` 仅作建议，未批准、未冻结、未迁移。
- **跨组待确认**：周期与超时/失效阈值权威落点、`frame_id` 是否采用与表示、下位机绝对时间来源。
- **旧分支**：6 条旧线 + 1 条残留跟踪引用的归属/清理待负责人确认；本阶段不删、不 prune、不 push。
- **#22 评论**：公告与收尾评论由 Captain 按授权发布（链接见文件头）；仅 Captain 可发 #22 评论，集成成员未直接发表评论。
- **PR（2026-12-19 状态）**：`PR_DRAFT.md` 当时仅为本地草案，推送分支与创建目标为 `dev` 的 PR 待用户再次确认；后续已由 [PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23) 完成（2026-12-20 合入 `dev`，merge `91e061c`；8 个提交、32 个文件；1 APPROVED）。
- **CI（2026-12-19 状态）**：当时远端 CI 未运行，不声称绿灯；最终 [run 50493665588](https://github.com/ZQU-Foray/diesel_interfaces/actions/runs/50493665588) 四个 job 通过（`cxx / lint-c`、`lint-python / lint-python`、`ros2 / build-ros2`、`test-python / test-python`），仍不声称有自动 gen-check。本机 `rosdep` 未初始化，未运行 rosdep，`README.md` 也未声称已验证 rosdep install。
- **其他仓**：残留文本引用由各仓负责人后续处理，本次未修改任何其他仓。

## 6. Phase 3 移交清单

- [ ] 首个机内公共契约：由 #20/#21 等 RFC 确认真实生产者/消费者、维护者与最小接口，按 `interface_contract.md` 评审后进入 `diesel_ros_interfaces_onboard`
- [ ] 填写 `lower_link` 消息表（算法组 + 电控组）
- [ ] 评审 `robolink` v0.2 三个待裁决点（帧层归属/时间戳/消息号分段）
- [ ] 决定 `lower_link` / `robolink` 到 `diesel_proto_codec_robolink` / `diesel_ros_interfaces_robolink` 的归位与迁移（现仅建议）
- [ ] 补生成器 `--check` 与 CI gen-check 门禁，并处理 `scripts/gen_lower_link.py:15`、`protocol/lower_link.yaml:8` 旧注释（#15）
- [ ] 待 #20 确认后同步 `foray_docs`（`algorithm_structure.md` 与 2027 追溯矩阵），并决定裁判系统消息入库
- [ ] 完成 D06 下游确认与组织记录，更新旧视觉退役状态
- [ ] 确认旧分支负责人与处置（含 PR #7、#15 Issue、残留跟踪引用禁止 prune）
- [ ] 复核并清理其他仓残留引用（视觉后端/导航/元仓/组织仓审计证据等；截至 2026-12-24 仍未完成）
- [x] 经用户再次明确确认后，由 Captain/负责人推送 `feat/interfaces-phase2` 并按 `PR_DRAFT.md` 创建目标为 `dev` 的 PR，记录 PR 编号与 CI 结果——已完成：[PR #23](https://github.com/ZQU-Foray/diesel_interfaces/pull/23)（2026-12-20 合入 `dev`，merge `91e061c`；8 个提交、32 个文件；CI run 50493665588 四个 job 通过）
- [ ] 保持 Phase 2 的 `t11` 失败记录与 `t13` 验收记录可追溯，不将未完成事项改写为已完成
