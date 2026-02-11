#!/usr/bin/env bash
set -euo pipefail

# 强制使用 bash（避免用户用 ash/sh 执行导致路径/数组问题）
if [ -z "${BASH_VERSION:-}" ]; then
  exec bash "$0" "$@"
fi

# 进入脚本所在目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# 加载 benchmark 公共函数库
BENCHMARK_LIB="$(cd "$SCRIPT_DIR/../.." && pwd)/script/benchmark_common.sh"
source "$BENCHMARK_LIB"
export COMMON_LIB="$(cd "$SCRIPT_DIR/../.." && pwd)/script/common.sh"

# 显示用法（包含 -f 选项）
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  benchmark_usage "$0" "-f"
  exit 0
fi

# 解析参数（支持 -m 和 -f）
benchmark_parse_args "$@"

# 初始化环境
benchmark_init_env

# 解析 WPL 路径（bugs 用例目录结构与 benchmark 不同）
if [[ -z "${WPL_DIR:-}" ]]; then
  WPL_DIR="apache"
fi
WPL_PATH="./models/wpl/${WPL_DIR}"
if [[ ! -d "$WPL_PATH" ]]; then
  echo "wpl dir not found: $WPL_PATH" >&2
  echo "available wpl dirs:" >&2
  ls -1 "./models/wpl" 2>/dev/null || echo "Cannot list ./models/wpl"
  exit 2
fi
echo "Using WPL path: $WPL_PATH"

# 初始化配置（显式指定工作目录）
wproj check --work-root "$SCRIPT_DIR"
wproj data clean --work-root "$SCRIPT_DIR"
wpgen data clean

# 设置数据规模
benchmark_set_line_cnt

# 检查数据文件（使用单个配置 "gen"）
benchmark_check_data_files "gen"

# 防止未设置导致 set -u 报错
DATA_FILES_EXIST="${DATA_FILES_EXIST:-false}"

# 执行 daemon 模式测试（运行 30 秒）
#benchmark_run_daemon "$WPL_PATH" "$SPEED_MAX" "$LINE_CNT" "conf/wpgen.toml" "wpgen2.toml"
benchmark_run_daemon "$WPL_PATH" "$SPEED_MAX" "$LINE_CNT" "wpgen.toml"
