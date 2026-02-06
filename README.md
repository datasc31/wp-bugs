# wp-bugs

本仓库用于提交 bug，并为 WarpParse  / wpgen 等相关组件提供可靠复现。

目标：
- 规范 bug 报告
- 确保 bug 可复现
- 减少沟通成本
- 提升排障效率与质量

## 快速链接
- 贡献指南：`CONTRIBUTING.md`
- Bug 模板目录：`bugs/_template/`
- Bug 登记表：`bugs/index.md`

## 1. 范围

本仓库用于跟踪以下相关 bug：
- WarpParse
- wpgen
- 解析规则（WPL / OML）
- 性能问题（EPS / CPU / 内存）
- 稳定性问题（崩溃 / panic / OOM）
- 兼容性问题（OS / 架构 / 版本）

不包含：
- 功能需求
- 优化建议
- 使用或配置问题

上述内容请提交到对应项目仓库。

## 2. 贡献流程（简版）

- 先提交 GitHub Issue（外部贡献者必须）。
- 复杂或已确认的问题，在 `bugs/` 下新增复现目录。
- 提交 PR，并在描述中引用 Issue ID。

## 3. 仓库结构

```
.github/ISSUE_TEMPLATE/bug_report.md  # Issue 提交模板
bugs/                                 # 已确认/复杂复现
  _template/                          # 规范化 bug 目录模板
  index.md                            # 已确认 bug 登记表
connectors/                           # 可复用 connector 配置（可选）
script/                               # 运行/基准/功能脚本
scripts/                              # 仓库维护工具
```

## 4. Bug 提交流程

所有 bug 必须以 GitHub Issue 方式提交到本仓库。

规则：
- 一个 Issue 对应一个 bug
- 不要将多个问题混在一个 Issue
- 必须可复现

## 5. Bug 分类

提交或评审时请添加合适的标签。

Bug 类型标签：
- bug/crash：崩溃、panic、致命错误
- bug/perf：性能回退或资源异常
- bug/logic：解析或转换逻辑错误
- bug/compat：OS/架构/版本兼容问题
- bug/stability：长时间运行不稳定或内存泄漏
- bug/doc：文档问题

优先级标签：
- P0：阻断，生产影响
- P1：高优先级
- P2：普通优先级
- P3：低优先级

## 6. 必填信息

每个 bug 必须包含以下信息。  
缺失必填信息的 Issue 可能会被关闭。

### 6.1 环境

OS:
Kernel:
CPU:
Memory:
Architecture: (x86_64 / arm64)

示例：
OS: Ubuntu 24.04 LTS  
Kernel: 6.8.0-31-generic  
CPU: AMD EPYC 7R32 (8 vCPU)  
Memory: 16 GiB  
Architecture: x86_64  

### 6.2 组件与版本

Component:
Version:
Commit（如从源码构建）:

示例：
Component: wp-engine  
Version: v0.10.0  
Commit: 4a54820  

### 6.3 问题描述

请清晰描述：
- 实际发生了什么
- 期望发生什么
- 发生频率

### 6.4 复现步骤（必填）

这是最重要的部分。

请提供清晰的分步复现说明。

示例：
1. 使用配置 A 启动 wp-engine
2. 运行 wpgen，parallel=2
3. 以约 20k EPS 发送 Nginx 日志
4. 观察 5 分钟后的内存使用

反例：
内存有时会很高

### 6.5 配置与数据

请提供最小可复现配置，例如：
- wpgen.toml
- Engine 配置文件
- 解析规则（WPL / OML）
- Vector 或 Logstash 配置（如用于对比）

请使用代码块或附件。

### 6.6 日志与指标

在适用时提供证据：
- 错误日志
- panic 栈
- EPS、CPU、内存指标
- Prometheus 指标
- pidstat、top 或 ps 输出

优先提供原始数据，必要时可使用截图。

## 7. 复现资产（可选但推荐）

复杂问题请在以下目录提供复现资产：

```
bugs/<YYYYMMDD>-<short-title>/
```

最小模板（必需）：
- `README.md`
- `metadata.yml`

必需文件：
- `README.md`
- `metadata.yml`

可选（按需）：
- `repro.sh`
- `config/`
- `data/`
- `logs/`
- `expected.md` / `actual.md`

规范模板见 `bugs/_template/`。

## 8. Issue 生命周期

open：已提交，待评审  
confirmed：已成功复现  
in-progress：修复中  
blocked：等待更多信息  
fixed：修复已合并  
closed：已验证或无效  

## 9. 维护规则

- 缺少充分复现信息的 Issue 可能在 7 天后关闭
- 标签与优先级可由维护者调整
- 复现结果应记录在 Issue 评论中
- 回归问题应关联相关 Issue 或 PR

## 10. 示例 Bug

标题：
wpgen parallel=2 导致 wp-engine 内存异常增长

标签：
bug/perf, P1

描述摘要：
parallel=1 时内存约 100MB  
parallel=2 时内存约 700MB  
Vector 在相同负载下无显著变化  

## 11. 贡献

本仓库由 QA 维护。

提交 bug 时请遵循 `CONTRIBUTING.md`，以保证高效分流与处理。
