# AGENTS.md — AI 协作规范

本仓遵循组织 [贡献指南](https://github.com/ZQU-Foray/.github/blob/main/CONTRIBUTING.md)，
以及 [`foray_docs`](https://github.com/ZQU-Foray/foray_docs) 的权威规范。规范内容只引用、不复制；如有冲突以 `foray_docs` 为准。

## 需求来源

**`README.md` 是本仓唯一的需求来源。** 不得实现 `README.md` 中不存在的需求。
组织级规则（算法结构、仓库结构、包命名、公共契约治理、2027 追溯）的唯一权威在 `foray_docs`。

## 必读

| 文档 | 内容 |
|---|---|
| `README.md` | 本仓定位、软件包与接口清单、上下游 |
| `tree.md` | 目录结构与各目录职责 |
| `plan.md` | 当前计划、进度与候选处置建议 |
| `decision.md` | 关键工程决策（含破坏性接口变更与退役留痕） |
| `protocol/lower_link.md` · `protocol/robolink.md` | 上下位机协议**候选**（未冻结） |
| `foray_docs/algorithm_structure.md` | 全局算法结构 |
| `foray_docs/repository_structure.md` | 全局仓库结构与 Git 工作流 |
| `foray_docs/package_naming.md` | 软件包四段式命名、family/role 词典与依赖边界 |
| `foray_docs/interface_contract.md` | 公共契约准入、版本兼容与退役流程 |
| `foray_docs/diesel_2027_traceability.md` | 2027 规范落点与追溯矩阵 |

## 必须

- **Conventional Commits**——scope 见 `foray_docs/repository_structure.md` §6.6
  （本仓词表 `msg` `srv` `action` `referee` `map`；`comms` 仅历史/未来；文档与构建类不套用未授权 scope）
- 按逻辑单元**小步提交**，不得一次性提交全部代码
- 维护 `plan.md` 最新状态，任意时刻可中断恢复
- 每完成一个逻辑单元，同步更新 `tree.md` 与 `decision.md`
- **状态用语区分现状 / 候选 / 目标 / 历史**；候选不写成已批准/已冻结，未完成不写成已完成
- 新包按 `foray_docs/package_naming.md` 四段式命名；包目录基名、`package.xml` `<name>`、CMake `project()` 三者一致；包内显式目标名等于包名或 `<包名>_` 前缀
- **依赖方向**：`ros → proto` 单向；`diesel_proto_*` 不得依赖 ROS 2 运行时、ROS 消息或 `diesel_ros_*`（D14）
- 公共 API（ROS 2 话题/服务/参数）必须有 Docstring / Doxygen；字段写清**语义 / 单位 / 坐标系 / 取值范围 / 缺失表示**
- **魔法数字必须注释来源**（规则手册页码、标定值、赛季）
- 4 空格缩进 · LF · UTF-8 · 文件末尾一个空行
- **不得手改 `generated/` 下的任何文件**——改 `protocol/lower_link.yaml` 后运行 `python3 scripts/gen_lower_link.py` 并人工核对 `git diff`；当前生成器没有 `--check`，CI 也没有 gen-check，不得声称自动门禁会拦截

## 禁止

- 修改与任务无关的文件
- 删除用户提供的源材料
- 破坏性 Git 操作（`reset --hard` / `push --force` / 非必要 `rebase`）
- 引入无必要依赖
- **违反 `.diesel-layer` 声明的依赖方向**
- 预建未经评审的消息、服务、Action、字段或编解码实现（包骨架不得带契约）
- 把候选写成现行/冻结，或把旧视觉契约当作现行接口；旧视觉退役按 D02/D06，不保留归档副本
- 把机间直接通信/机间态势协议写成本仓 2027 范围（D11）；该职责保留，另行评审
- 复制 `foray_docs` 的规范文本充当本仓第二权威

## Git Workflow

```
main          ← 稳定版本，经过测试与 Review
  └─ dev      ← 开发分支，所有更改在此分支调试
       └─ feat/xxx · fix/xxx · docs/xxx
```

- **所有 PR 的目标分支是 `dev`，不是 `main`**（文档类仓库除外）
- 功能分支从**最新 `origin/dev`** 切出，用 `git rebase dev` 同步上游；不以旧功能分支为基线（D03）
- 旧工作分支按 D04 保留、清点并标记停用；不删除、不改写历史、不 force push
