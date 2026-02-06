# 贡献指南

感谢你帮助改进 wp-bugs。本仓库是一个轻量、可复现的 bug 归档库。Issue 是主要入口；bug 目录用于已确认或复杂的情况。

## 流程
1. 先提交 GitHub Issue（外部贡献者必须）。
2. 确认后，添加包含复现材料的 bug 目录。
3. 提交 PR，并引用 Issue ID。

## Bug 目录命名
使用：

```
bugs/<YYYYMMDD>-<short-title>/
```

示例：

```
bugs/20260203-space-line/
```

## 必需文件
- `README.md` — 复现方式、命令、期望/实际、备注。
- `metadata.yml` — 跟踪字段（见模板）。

## 可选（按需）
- `repro.sh` — 一键复现脚本。
- `config/` — 配置（wp-engine/wpgen/vector/logstash 等）。
- `data/` — 小规模样例日志（大数据请提供链接，勿提交）。
- `logs/` — 关键日志片段（完整日志过大请提供链接）。
- `expected.md` / `actual.md` — 复杂问题使用。

## 数据与日志
- 保持样例小且已脱敏。
- 大文件或完整日志请提供链接。
- 不要包含密钥、令牌或客户数据。

## 校验（可选）
提交 PR 前运行校验脚本：

```
./scripts/validate_bug.sh bugs/20260203-space-line
```

当第一个真实 bug 登记后，请移除 `bugs/index.md` 中的示例条目。

## 评审标准
- Issue 已存在并在 `metadata.yml` 中引用。
- 复现步骤清晰且最小化。
- 资产组织合理且不超大。
- 可选脚本/配置在 `README.md` 中有说明。
