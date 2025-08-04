@echo off
:: 提升权限
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    echo 请以管理员身份运行此脚本。
    pause
    exit /b
)

:: 创建临时reg文件
set "regfile=%temp%\classic_menu.reg"
echo Windows Registry Editor Version 5.00 > "%regfile%"
echo. >> "%regfile%"
echo [HKEY_CURRENT_USER\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}] >> "%regfile%"
echo @="LegacyContextMenus" >> "%regfile%"
echo. >> "%regfile%"
echo [HKEY_CURRENT_USER\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32] >> "%regfile%"
echo @="" >> "%regfile%"

:: 导入注册表
regedit /s "%regfile%"

:: 删除临时reg文件
del "%regfile%"

:: 重启资源管理器
taskkill /f /im explorer.exe
start explorer.exe

echo 已启用传统右键菜单（Windows 10 风格）。
pause
