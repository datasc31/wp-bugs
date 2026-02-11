# wpgen.parallel=2 导致 WarpParse 内存异常增长

本用例对应 GitHub issue #146（2026-01-30）：在相同拓扑与参数下，仅调整 `conf/wpgen.toml` 中的 `parallel` 值，WarpParse 会出现显著的内存增长；Vector 对照组未出现同类异常。Issue 链接：https://github.com/wp-labs/warp-parse/issues/146

## 快速开始

```bash
cd bugs/20260211-wpgen-paralell
./run.sh apache 1000000
```
示例：

## 执行流程

1. 在`parallel`参数为1的情况下运行 `./run.sh apache 1000000`
2. 把`parallel`调整为3运行`./run.sh apache 1000000`。
3. 使用`./monitor.sh wparse` 观察内存消耗

