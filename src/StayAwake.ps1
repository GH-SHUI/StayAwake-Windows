$ErrorActionPreference = "Stop"

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$native = @"
using System;
using System.Runtime.InteropServices;

public static class AwakeNative {
    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern uint SetThreadExecutionState(uint esFlags);

    [DllImport("user32.dll", CharSet = CharSet.Auto, SetLastError = true)]
    public static extern IntPtr SendMessageTimeout(
        IntPtr hWnd,
        uint Msg,
        IntPtr wParam,
        IntPtr lParam,
        uint fuFlags,
        uint uTimeout,
        out IntPtr lpdwResult
    );

    [DllImport("user32.dll", SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    public static extern bool LockWorkStation();

    public const uint ES_CONTINUOUS = 0x80000000;
    public const uint ES_SYSTEM_REQUIRED = 0x00000001;

    public const uint WM_SYSCOMMAND = 0x0112;
    public const int SC_MONITORPOWER = 0xF170;

    public const uint SMTO_ABORTIFHUNG = 0x0002;
    public static readonly IntPtr HWND_BROADCAST = new IntPtr(0xffff);
}
"@

try {
    Add-Type -TypeDefinition $native -Language CSharp

    function Enable-AwakeMode {
        [AwakeNative]::SetThreadExecutionState(
            [AwakeNative]::ES_CONTINUOUS -bor [AwakeNative]::ES_SYSTEM_REQUIRED
        ) | Out-Null
    }

    function Disable-AwakeMode {
        [AwakeNative]::SetThreadExecutionState(
            [AwakeNative]::ES_CONTINUOUS
        ) | Out-Null
    }

    function Turn-OffDisplay {
        $result = [IntPtr]::Zero

        # Use a timeout-protected synchronous broadcast instead of PostMessage.
        # This avoids leaving asynchronous monitor-power messages queued after
        # StayAwake exits, while SMTO_ABORTIFHUNG prevents a hung window from
        # blocking the UI indefinitely.
        [void][AwakeNative]::SendMessageTimeout(
            [AwakeNative]::HWND_BROADCAST,
            [AwakeNative]::WM_SYSCOMMAND,
            [IntPtr][AwakeNative]::SC_MONITORPOWER,
            [IntPtr]2,
            [AwakeNative]::SMTO_ABORTIFHUNG,
            250,
            [ref]$result
        )
    }

    Enable-AwakeMode

    $form = New-Object System.Windows.Forms.Form
    $form.Text = "StayAwake Windows"
    $form.Size = New-Object System.Drawing.Size(590, 360)
    $form.StartPosition = "CenterScreen"
    $form.FormBorderStyle = "FixedDialog"
    $form.MaximizeBox = $false
    $form.MinimizeBox = $true

    $title = New-Object System.Windows.Forms.Label
    $title.Text = "保持唤醒模式已开启"
    $title.Font = New-Object System.Drawing.Font("Microsoft YaHei UI", 15, [System.Drawing.FontStyle]::Bold)
    $title.AutoSize = $true
    $title.Location = New-Object System.Drawing.Point(32, 25)
    $form.Controls.Add($title)

    $status = New-Object System.Windows.Forms.Label
    $status.Text = "✓ 电脑不会因空闲自动睡眠`r`n✓ 锁屏后后台任务继续运行`r`n✓ 屏幕可以熄灭`r`n✓ 关闭本程序后恢复 Windows 原来的睡眠行为"
    $status.Font = New-Object System.Drawing.Font("Microsoft YaHei UI", 10)
    $status.AutoSize = $true
    $status.Location = New-Object System.Drawing.Point(35, 75)
    $form.Controls.Add($status)

    $note = New-Object System.Windows.Forms.Label
    $note.Text = "推荐离开电脑前点击：锁屏并熄屏。`r`n锁屏不是睡眠；只要电脑没有进入睡眠或休眠，并且网络正常，后台任务可以继续执行。"
    $note.Font = New-Object System.Drawing.Font("Microsoft YaHei UI", 8.5)
    $note.ForeColor = [System.Drawing.Color]::DimGray
    $note.AutoSize = $true
    $note.Location = New-Object System.Drawing.Point(35, 165)
    $form.Controls.Add($note)

    $screenBtn = New-Object System.Windows.Forms.Button
    $screenBtn.Text = "仅关闭屏幕"
    $screenBtn.Size = New-Object System.Drawing.Size(145, 42)
    $screenBtn.Location = New-Object System.Drawing.Point(35, 245)
    $screenBtn.Add_Click({ Turn-OffDisplay })
    $form.Controls.Add($screenBtn)

    $lockBtn = New-Object System.Windows.Forms.Button
    $lockBtn.Text = "锁屏并熄屏（推荐）"
    $lockBtn.Size = New-Object System.Drawing.Size(170, 42)
    $lockBtn.Location = New-Object System.Drawing.Point(205, 245)
    $lockBtn.Add_Click({
        Enable-AwakeMode
        [void][AwakeNative]::LockWorkStation()
        Start-Sleep -Milliseconds 1500
        Turn-OffDisplay
    })
    $form.Controls.Add($lockBtn)

    $exitBtn = New-Object System.Windows.Forms.Button
    $exitBtn.Text = "退出并恢复正常"
    $exitBtn.Size = New-Object System.Drawing.Size(155, 42)
    $exitBtn.Location = New-Object System.Drawing.Point(395, 245)
    $exitBtn.Add_Click({ $form.Close() })
    $form.Controls.Add($exitBtn)

    $timer = New-Object System.Windows.Forms.Timer
    $timer.Interval = 30000
    $timer.Add_Tick({ Enable-AwakeMode })
    $timer.Start()

    $form.Add_FormClosed({
        if ($null -ne $timer) {
            $timer.Stop()
            $timer.Dispose()
        }
        Disable-AwakeMode
    })

    try {
        [void]$form.ShowDialog()
    }
    finally {
        if ($null -ne $timer) {
            $timer.Stop()
        }
        Disable-AwakeMode
    }
}
catch {
    $logPath = Join-Path $PSScriptRoot "..\StayAwake_error.log"
    $msg = @"
Time: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
Error: $($_.Exception.Message)

Full:
$($_ | Out-String)
"@
    Set-Content -Path $logPath -Value $msg -Encoding UTF8

    try {
        [System.Windows.Forms.MessageBox]::Show(
            "程序启动失败。错误日志已写入：`r`n$logPath`r`n`r`n$($_.Exception.Message)",
            "StayAwake Windows",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Error
        ) | Out-Null
    }
    catch {}
}
