param(
    [string]$ApiBase = "http://127.0.0.1:8080/api",
    [string]$User = "demo",
    [string]$UserPassword = "demo123",
    [string]$Admin = "admin",
    [string]$AdminPassword = "admin123"
)

$ErrorActionPreference = "Stop"
$script:passed = 0
$script:failed = 0

function Assert-True {
    param(
        [bool]$Condition,
        [string]$Name
    )
    if ($Condition) {
        $script:passed++
        Write-Host "[PASS] $Name" -ForegroundColor Green
    } else {
        $script:failed++
        Write-Host "[FAIL] $Name" -ForegroundColor Red
    }
}

function Invoke-Api {
    param(
        [string]$Method,
        [string]$Path,
        [hashtable]$Headers = @{},
        [object]$Body = $null
    )
    $params = @{
        Uri         = "$ApiBase$Path"
        Method      = $Method
        Headers     = $Headers
        ContentType = "application/json; charset=utf-8"
    }
    if ($null -ne $Body) {
        $params.Body = ($Body | ConvertTo-Json -Depth 10)
    }
    return Invoke-RestMethod @params
}

function Login {
    param([string]$Username, [string]$Password)
    return Invoke-Api -Method "POST" -Path "/auth/login" -Body @{
        username = $Username
        password = $Password
    }
}

try {
    $userLogin = Login -Username $User -Password $UserPassword
    Assert-True ($userLogin.code -eq 0) "普通用户登录"
    $userHeaders = @{ Authorization = "Bearer $($userLogin.data.token)" }

    $plans = Invoke-Api -Method "GET" -Path "/plans" -Headers $userHeaders
    Assert-True ($plans.code -eq 0 -and $plans.data.Count -ge 1) "训练计划列表"

    $sessions = Invoke-Api -Method "GET" -Path "/sessions?page=1&size=10" -Headers $userHeaders
    Assert-True ($sessions.code -eq 0 -and $null -ne $sessions.data.records) "训练历史列表"

    $overview = Invoke-Api -Method "GET" -Path "/stats/overview?weeks=12" -Headers $userHeaders
    Assert-True ($overview.code -eq 0 -and $null -ne $overview.data.totalVolumeKg) "统计总览"
    Assert-True ($null -ne $overview.data.extraSets) "统计总览包含额外组数"

    $weight = Invoke-Api -Method "GET" -Path "/stats/weight" -Headers $userHeaders
    Assert-True ($weight.code -eq 0 -and $null -ne $weight.data.points) "体重趋势"

    $calendar = Invoke-Api -Method "GET" -Path "/stats/calendar?year=2026&month=11" -Headers $userHeaders
    Assert-True ($calendar.code -eq 0 -and $calendar.data.days.Count -ge 28) "训练日历"

    $metrics = Invoke-Api -Method "GET" -Path "/metrics" -Headers $userHeaders
    Assert-True ($metrics.code -eq 0) "身体数据列表"

    $advice = Invoke-Api -Method "GET" -Path "/advice" -Headers $userHeaders
    Assert-True ($advice.code -eq 0) "智能建议历史"

    $forbidden = Invoke-Api -Method "GET" -Path "/admin/platform" -Headers $userHeaders
    Assert-True ($forbidden.code -eq 403) "普通用户访问管理端被拒绝"

    $adminLogin = Login -Username $Admin -Password $AdminPassword
    Assert-True ($adminLogin.code -eq 0) "管理员登录"
    $adminHeaders = @{ Authorization = "Bearer $($adminLogin.data.token)" }

    $platform = Invoke-Api -Method "GET" -Path "/admin/platform" -Headers $adminHeaders
    Assert-True ($platform.code -eq 0 -and $platform.data.userCount -ge 1) "管理端平台概览"

    $users = Invoke-Api -Method "GET" -Path "/admin/users?page=1&size=10" -Headers $adminHeaders
    Assert-True ($users.code -eq 0 -and $null -ne $users.data.records) "管理端用户列表"

    Write-Host ""
    Write-Host "Interface smoke test finished: passed=$script:passed, failed=$script:failed"
    if ($script:failed -gt 0) {
        exit 1
    }
} catch {
    Write-Host "[FAIL] 接口测试执行异常：$($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
