#!/usr/bin/env python3
"""
OpenCode Session 管理工具 v2.0
功能: 查询、切换、删除 Session
"""

import argparse
import base64
import json
import subprocess
import sys
import urllib.request
import urllib.parse
from datetime import datetime
from typing import Optional, List, Dict, Any

try:
    import readline
except ImportError:
    pass

DEFAULT_API_URL = "http://localhost:4096"
DEFAULT_WORKSPACE = "/workspaces/platform"


def get_workspace() -> str:
    """自动检测工作目录"""
    import os
    for path in ["/workspaces/platform", "/workspace", os.getcwd()]:
        if os.path.exists(path):
            return path
    return DEFAULT_WORKSPACE


def base64_url_encode(text: str) -> str:
    """URL-safe Base64 编码"""
    return base64.b64encode(text.encode()).decode().replace('+', '-').replace('/', '_').rstrip('=')


def fetch_sessions(api_url: str, limit: int = 100) -> List[Dict[str, Any]]:
    """获取 Session 列表"""
    url = f"{api_url}/session?limit={limit}"
    try:
        with urllib.request.urlopen(url, timeout=10) as response:
            return json.loads(response.read().decode())
    except Exception as e:
        print(f"✗ API 请求失败: {e}", file=sys.stderr)
        sys.exit(1)


def get_session_status(timestamp: int) -> tuple:
    """根据时间戳判断状态"""
    age = (datetime.now().timestamp() * 1000 - timestamp) / 1000 / 60
    if age < 5:
        return ("🟢 active", "green")
    elif age < 60:
        return ("🟡 idle", "yellow")
    else:
        return ("⚪ completed", "white")


def print_sessions(sessions: List[Dict], workspace: str, api_url: str, show_all: bool = True):
    """格式化打印 Session 列表"""
    encoded_dir = base64_url_encode(workspace)
    
    print()
    print(f"╔{'═' * 60}╗")
    print(f"║  OpenCode Session 管理工具 v2.0{' ' * 21}║")
    print(f"╚{'═' * 60}╝")
    print(f"工作目录: {workspace}")
    print(f"API地址:  {api_url}")
    print(f"共找到 {len(sessions)} 个 Session")
    print()
    
    for i, s in enumerate(sessions, 1):
        sid = s.get('id', 'N/A')
        title = s.get('title', '无标题')
        slug = s.get('slug', 'N/A')
        time_data = s.get('time', {})
        updated = time_data.get('updated', time_data.get('updatedAt', 0))
        created = time_data.get('created', 0)
        
        status, _ = get_session_status(updated)
        updated_time = datetime.fromtimestamp(updated / 1000).strftime('%Y-%m-%d %H:%M:%S')
        created_time = datetime.fromtimestamp(created / 1000).strftime('%Y-%m-%d %H:%M:%S')
        
        url = f"{api_url}/{encoded_dir}/session/{sid}"
        
        print(f"  {i}. {title}")
        print(f"     ID:      {sid}")
        print(f"     状态:    {status}")
        print(f"     创建:    {created_time}")
        print(f"     更新:    {updated_time}")
        print(f"     URL:     {url}")
        print()


def interactive_select(sessions: List[Dict], workspace: str, api_url: str):
    """交互式选择 Session"""
    encoded_dir = base64_url_encode(workspace)
    
    print()
    print("请输入序号切换到对应 Session（输入 q 退出，输入 d + 序号删除）:")
    print()
    
    for i, s in enumerate(sessions, 1):
        title = s.get('title', '无标题')[:40]
        sid = s.get('id', 'N/A')
        status, _ = get_session_status(s.get('time', {}).get('updated', 0))
        print(f"  [{i:2d}] {status} {title}")
    
    print()
    while True:
        try:
            choice = input("> ").strip().lower()
            
            if choice == 'q':
                print("已退出")
                return
            
            if choice.startswith('d '):
                idx = int(choice[2:]) - 1
                if 0 <= idx < len(sessions):
                    confirm = input(f"确定删除 Session '{sessions[idx].get('title')}'? [y/N]: ")
                    if confirm.lower() == 'y':
                        print(f"删除功能需要通过 API 实现，请访问: {api_url}/session/{sessions[idx].get('id')}/delete")
                continue
            
            idx = int(choice) - 1
            if 0 <= idx < len(sessions):
                session = sessions[idx]
                url = f"{api_url}/{encoded_dir}/session/{session['id']}"
                print(f"\n✓ 切换到: {session.get('title', '无标题')}")
                print(f"  URL: {url}")
                
                try:
                    import webbrowser
                    webbrowser.open(url)
                    print(f"  已在浏览器中打开")
                except:
                    print(f"  请手动访问上方 URL")
                return
            else:
                print(f"无效序号，有效范围: 1-{len(sessions)}")
        except ValueError:
            print("请输入有效数字")
        except (EOFError, KeyboardInterrupt):
            print("\n已退出")
            return


def copy_to_clipboard(text: str):
    """复制到剪贴板"""
    try:
        if sys.platform == 'darwin':
            subprocess.run(['pbcopy'], input=text.encode(), check=True)
        elif sys.platform == 'linux':
            subprocess.run(['xclip', '-selection', 'clipboard'], input=text.encode(), check=True)
        elif sys.platform == 'win32':
            subprocess.run(['clip'], input=text.encode(), check=True)
        print("✓ 已复制到剪贴板")
    except:
        print(f"复制命令: {text}")


def main():
    parser = argparse.ArgumentParser(description="OpenCode Session 管理工具")
    parser.add_argument('-w', '--workspace', default=get_workspace(), help='工作目录')
    parser.add_argument('-a', '--api', default=DEFAULT_API_URL, help='API 地址')
    parser.add_argument('-j', '--json', action='store_true', help='输出 JSON 格式')
    parser.add_argument('-i', '--interactive', action='store_true', help='交互式选择')
    parser.add_argument('-c', '--copy', metavar='ID', help='复制指定 Session URL 到剪贴板')
    parser.add_argument('-l', '--limit', type=int, default=100, help='返回数量')
    parser.add_argument('-f', '--filter', choices=['active', 'idle', 'completed'], help='按状态过滤')
    
    args = parser.parse_args()
    
    sessions = fetch_sessions(args.api, args.limit)
    
    if args.filter:
        sessions = [s for s in sessions 
                   if get_session_status(s.get('time', {}).get('updated', 0))[0].startswith(
                       {'active': '🟢', 'idle': '🟡', 'completed': '⚪'}[args.filter])]
    
    if args.json:
        print(json.dumps(sessions, indent=2, ensure_ascii=False))
        return
    
    if args.copy:
        encoded_dir = base64_url_encode(args.workspace)
        url = f"{args.api}/{encoded_dir}/session/{args.copy}"
        copy_to_clipboard(url)
        return
    
    if args.interactive:
        interactive_select(sessions, args.workspace, args.api)
    else:
        print_sessions(sessions, args.workspace, args.api)


if __name__ == '__main__':
    main()
