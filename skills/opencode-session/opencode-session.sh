#!/bin/bash
# OpenCode Session 查询工具 v2.0
# 用法: bash opencode-session.sh [工作目录] [API地址] [--json]
#
# 参数说明:
#   工作目录  - 要查询的工作空间路径（默认: /workspaces/platform）
#   API地址   - OpenCode API 服务器地址（默认: http://localhost:4096）
#   --json    - 输出原始 JSON 格式

set -e

WORKSPACE="${1:-/workspaces/platform}"
API_URL="${2:-http://localhost:4096}"
FORMAT="${3:-}"

if [ "$1" = "--json" ] || [ "$2" = "--json" ]; then
    FORMAT="json"
fi

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

base64_url_encode() {
    echo -n "$1" | base64 | tr '+/' '-_' | tr -d '=\n'
}

echo -e "${CYAN}╔══════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║   OpenCode Session 查询工具 v2.0        ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════╝${NC}"
echo -e "${YELLOW}工作目录:${NC} $WORKSPACE"
echo -e "${YELLOW}API地址:${NC}  $API_URL"
echo ""

RESPONSE=$(curl -s -f -H "Accept: application/json" \
    "$API_URL/session?limit=100" 2>/dev/null) || {
    echo -e "${RED}✗ 无法连接到 OpenCode API${NC}"
    echo -e "${YELLOW}提示: 确保 OpenCode 服务正在运行${NC}"
    exit 1
}

if [ -z "$RESPONSE" ] || [ "$RESPONSE" = "[]" ]; then
    echo -e "${YELLOW}⚠ 未找到任何 Session${NC}"
    exit 0
fi

if [ "$FORMAT" = "json" ]; then
    echo "$RESPONSE"
    exit 0
fi

COUNT=$(echo "$RESPONSE" | python3 -c "import sys,json; print(len(json.load(sys.stdin)))" 2>/dev/null)

echo -e "${GREEN}✓ 共找到 $COUNT 个 Session${NC}"
echo ""

ENCODED_DIR=$(base64_url_encode "$WORKSPACE")

echo "$RESPONSE" | python3 -c "
import sys, json, base64
from datetime import datetime

data = json.load(sys.stdin)
workspace = '$WORKSPACE'
encoded_dir = '$ENCODED_DIR'
base_url = '$API_URL'

def get_status(timestamp):
    age = (datetime.now().timestamp() * 1000 - timestamp) / 1000 / 60
    if age < 5:
        return '🟢 active'
    elif age < 60:
        return '🟡 idle'
    else:
        return '⚪ completed'

for i, s in enumerate(data, 1):
    sid = s.get('id', 'N/A')
    title = s.get('title', '无标题')
    slug = s.get('slug', 'N/A')
    updated = s.get('time', {}).get('updated', s.get('updatedAt', 0))
    created = s.get('time', {}).get('created', 0)
    
    url = f'{base_url}/{encoded_dir}/session/{sid}'
    status = get_status(updated)
    
    updated_time = datetime.fromtimestamp(updated / 1000).strftime('%Y-%m-%d %H:%M:%S')
    
    print(f'{i}. {title}')
    print(f'   ID:      {sid}')
    print(f'   Slug:    {slug}')
    print(f'   状态:    {status}')
    print(f'   更新:    {updated_time}')
    print(f'   URL:     {url}')
    print()
"
