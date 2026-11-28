---
name: opencode-session
description: 查询和管理 OpenCode 所有运行中的 Session。获取每个 Session 的 ID、标题、访问 URL，支持交互式切换、历史对话恢复。当用户问"查看所有 session"、"切换对话"、"恢复历史"等问题时使用。
---

# Skill: opencode-session

## 简介

查询和管理 OpenCode 所有运行中的 Session，获取每个 Session 的 ID、标题、状态、更新时间，生成可点击的访问 URL，支持交互式切换和历史对话恢复。

## 触发场景

当用户问以下问题时使用：

- "查看所有 session"
- "查看 session 列表"
- "切换到另一个对话"
- "恢复历史对话"
- "获取所有 session URL"
- "查看当前有哪些对话在运行"
- "查询 opencode session"
- "查看所有打开的对话"
- "查看我的所有对话"
- "open session list"
- "switch session"
- "how many sessions do I have"

## 工作流程

### Step 1: 查询 Session 列表

调用 API 获取所有 Session：

```bash
curl -s "http://localhost:4096/session?limit=100"
```

### Step 2: 自动编码工作目录

将当前工作目录进行 Base64 URL-safe 编码：

```bash
echo -n "/workspaces/platform" | base64 | tr '+/' '-_' | tr -d '='
# 输出: L3dvcmtzcGFjZXMvcGxhdGZvcm0
```

### Step 3: 格式化输出

每个 Session 输出：
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
标题: xxx
ID:   ses_xxxx
Slug: xxx
状态: active / idle / completed
更新时间: 2026-03-19 14:30:00
URL:  http://localhost:4096/L3dvcmtzcGFjZXMvcGxhdGZvcm0/session/ses_xxxx
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### Step 4: 交互式选择（可选）

使用 Python 脚本可进入交互模式，输入序号直接切换到目标 Session。

## API 端点

| 端点 | 方法 | 说明 |
|------|------|------|
| `/session` | GET | 列出所有 session |
| `/session/<id>` | GET | 获取特定 session 详情 |
| `/session/status` | GET | 获取所有 session 状态统计 |

### 查询参数

- `limit` - 返回数量（默认 50）
- `status` - 按状态过滤（active/idle/completed）

## 核心脚本

### 快速查询（Shell）

```bash
bash /workspaces/.opencode/skills/opencode-session/opencode-session.sh
```

### 交互式切换（Python）

```bash
python3 /workspaces/.opencode/skills/opencode-session/opencode-session.py
```

### PowerShell（Windows）

```powershell
.\opencode-session.ps1 -Workspace "/workspaces/platform"
```

## Session URL 格式

```
http://localhost:4096/<directory_base64>/session/<session_id>
```

## 常见工作目录 Base64 编码

| 工作目录 | URL-Safe Base64 |
|---------|-----------------|
| `/workspaces/platform` | `L3dvcmtzcGFjZXMvcGxhdGZvcm0` |
| `/workspace` | `L3dvcmtzcGFjZXI=` |
| `/` | `Lw==` |

## 注意事项

- Session ID 格式：`ses_<12位时间戳>_<14位随机字符>`
- 通过 URL 直接访问可恢复历史对话
- Session 数据存储在 `~/.opencode/opencode.db`（SQLite）
- API 无法访问时，检查 OpenCode 服务是否正常运行
