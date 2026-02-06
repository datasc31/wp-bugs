# Bugs 用例

用于复现BUG

## 用例清单

### 1) space_line（wpgen.toml parallel error）
- 目的：复现 wpgen paralell参数导致复制错误的问题。
- 入口：`bugs/20260206-space-line/run.sh`
- WPL：`bugs/20260206-space-line/models/wpl/apache/parse.wpl`
- OML：`bugs/20260206-space-line/models/oml/apache.oml`
