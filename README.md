# wp-bugs

本仓库用于降低开发者复现成本。

核心流程：
- 先提交 Issue，描述清楚问题与复现信息。
- 若问题需要复现材料，请提交 PR，放入 `bugs/` 目录。

## 依赖与环境
- 需要本项目工具链（用于复现脚本）：`wproj`、`wpgen`、`wparse`
- 若用例提供 `run.sh`，默认依赖上述工具；如有额外依赖请在用例 `README.md` 中说明

## Issue 提交
- 使用 Issue 模板：`.github/ISSUE_TEMPLATE/bug_report.md`
- 一个 Issue 对应一个问题

## 复现材料提交（PR）
复现目录命名：

```
bugs/<YYYYMMDD>-<short-title>/
```

最小必需：
- `README.md`

模板参考：`bugs/_template/`
