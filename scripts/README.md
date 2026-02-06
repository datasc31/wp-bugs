# 仓库工具

本仓库的维护类工具。

## 区分说明
- `script/`：复现使用的运行/基准/功能脚本。
- `scripts/`：仓库维护工具（校验、辅助工具等）。

## validate_bug.sh
校验 bug 目录结构及 `metadata.yml` 字段。

用法：

```
./scripts/validate_bug.sh bugs/20260203-space-line
```

退出码：
- 0：成功
- 1：校验失败
