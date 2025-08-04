@echo off
:: 提升权限检查
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    echo 请以管理员身份运行此脚本。
    pause
    exit /b
)

:: 删除注册表项
reg delete "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}" /f

:: 重启资源管理器
taskkill /f /im explorer.exe
start explorer.exe

echo 已还原为 Windows 11 默认右键菜单。
pause
