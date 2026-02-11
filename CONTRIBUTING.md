# 贡献指南

本仓库只做两件事：
1. 提交 Issue（问题描述与复现信息）
2. 提交 PR（复现材料）

## 依赖与环境
- 需要本项目工具链（用于复现脚本）：`wproj`、`wpgen`、`wparse`
- 若用例提供 `run.sh`，默认依赖上述工具；如有额外依赖请在用例 `README.md` 中说明

## Issue
- 请使用 Issue 模板：`.github/ISSUE_TEMPLATE/bug_report.md`
- 一个 Issue 仅对应一个问题

## PR（复现材料）
- 仅在需要复现材料时提交 PR
- 复现目录放在 `bugs/` 下
- 目录命名：`bugs/<YYYYMMDD>-<short-title>/`

最小必需文件：
- `README.md`

模板参考：`bugs/_template/`
