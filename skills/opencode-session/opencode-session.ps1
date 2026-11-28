# OpenCode Session 查询工具 (PowerShell 版) v2.0
# 用法: .\opencode-session.ps1 [-Workspace <路径>] [-ApiUrl <API地址>] [-Json] [-Interactive]

param(
    [string]$Workspace = "/workspaces/platform",
    [string]$ApiUrl = "http://localhost:4096",
    [switch]$Json,
    [switch]$Interactive
)

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Get-SessionStatus {
    param([long]$Timestamp)
    $age = ((Get-Date).ToUniversalTime().Ticks / 10000 - $Timestamp) / 1000 / 60
    if ($age -lt 5) { return "🟢 active", "Green" }
    elseif ($age -lt 60) { return "🟡 idle", "Yellow" }
    else { return "⚪ completed", "White" }
}

function Invoke-SessionQuery {
    try {
        $encodedWorkspace = [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($Workspace)) `
            .Replace('+', '-').Replace('/', '_').TrimEnd('=')
        
        $uri = "$ApiUrl/session?limit=100"
        $response = Invoke-RestMethod -Uri $uri -UseBasicParsing -TimeoutSec 10
        
        if ($Json) {
            $response | ConvertTo-Json -Depth 10
            return
        }
        
        Write-Host ""
        Write-Host ("=" * 60) -ForegroundColor Cyan
        Write-Host "  OpenCode Session 查询工具 v2.0" -ForegroundColor Cyan
        Write-Host ("=" * 60) -ForegroundColor Cyan
        Write-Host "工作目录: $Workspace"
        Write-Host "API地址:  $ApiUrl"
        Write-Host ""
        Write-Host "共找到 $($response.Count) 个 Session" -ForegroundColor Green
        Write-Host ""
        
        for ($i = 0; $i -lt $response.Count; $i++) {
            $s = $response[$i]
            $updatedTime = [DateTimeOffset]::FromUnixTimeMilliseconds($s.time.updated).LocalDateTime
            $createdTime = [DateTimeOffset]::FromUnixTimeMilliseconds($s.time.created).LocalDateTime
            $status = Get-SessionStatus $s.time.updated
            $url = "$ApiUrl/$encodedWorkspace/session/$($s.id)"
            
            Write-Host "$($i + 1). $($s.title)" -ForegroundColor Cyan
            Write-Host "   ID:      $($s.id)"
            Write-Host "   状态:    $($status[0])" -ForegroundColor $status[1]
            Write-Host "   创建:    $createdTime"
            Write-Host "   更新:    $updatedTime"
            Write-Host "   URL:     $url"
            Write-Host ""
        }
        
        if ($Interactive) {
            Write-Host "请输入序号切换到对应 Session（输入 q 退出）:" -ForegroundColor Yellow
            $choice = Read-Host ">"
            if ($choice -ne "q" -and $choice -ne "") {
                $idx = [int]$choice - 1
                if ($idx -ge 0 -and $idx -lt $response.Count) {
                    $s = $response[$idx]
                    $url = "$ApiUrl/$encodedWorkspace/session/$($s.id)"
                    Write-Host "切换到: $($s.title)" -ForegroundColor Green
                    Write-Host "URL: $url"
                    Start-Process $url
                }
            }
        }
    }
    catch {
        Write-Host "✗ 错误: 无法连接到 OpenCode API" -ForegroundColor Red
        Write-Host "详情: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host ""
        Write-Host "提示: 确保 OpenCode 服务正在运行" -ForegroundColor Yellow
    }
}

Invoke-SessionQuery
