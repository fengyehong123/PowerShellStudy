<#
    用来控制显示器亮度的项目：https://github.com/emoacht/Monitorian
#>

# 为当前用户安装控制显示器的模块
# 😯注意：该模块通过【DDC/CI】来控制显示器的亮度
#         显示器需要开启此功能并且hdmi线也需支持
#           显示器一般都会开启此功能
#           部分hdmi线使用了转接头, 有些转接头不支持【DDC/CI】
Install-Module -Name MonitorConfig -Scope CurrentUser

# 获取显示器的名称
Get-Monitor
<#
    LogicalDisplay    FriendlyName           InstanceName
    --------------    ------------           ------------
    \\.\DISPLAY5      Generic PnP Monitor    DISPLAY\DELF09E\5&461f14f&0&UID4356
    \\.\DISPLAY6      Generic PnP Monitor    DISPLAY\HPNF26E\5&461f14f&0&UID4352
#>

# 将戴尔显示器的亮度调整为50
Set-MonitorBrightness -Monitor "\\.\DISPLAY5" -Value 50
# 将惠普显示器的亮度调整为100
Set-MonitorBrightness -Monitor "\\.\DISPLAY6" -Value 100

# MonitorConfig 模块是使用powershell7安装的, 所以使用 pwsh.exe 来运行
pwsh.exe -NoProfile -Command "Set-MonitorBrightness -Monitor '\\.\DISPLAY5' -Value '100'"

#############################
# 结合Listary来使用
# 参数替换为查询参数 {query}
#############################
pwsh.exe -NoProfile -Command "Set-MonitorBrightness -Monitor '\\.\DISPLAY5' -Value '{query}'"
pwsh.exe -NoProfile -Command " '\\.\DISPLAY5', '\\.\DISPLAY6' | ForEach-Object { Set-MonitorBrightness -Monitor $_ -Value '{query}' } "