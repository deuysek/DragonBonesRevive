@echo off
chcp 65001
title 创建快捷方式

@REM ================自定义设置================

@REM 导出快捷方式名称
set NAME_64=Debug64
set NAME_32=Debug32
@REM 启动文件名称
set DEBUG_64=Debug64.bat
set DEBUG_32=Debug32.bat
@REM 图标文件名称
set ICON_NAME_64=icon\icon.ico
set ICON_NAME_32=icon\icon.ico

@REM ================自定义设置================



@REM 启动文件路径
set DEBUG_FILE_64=%~dp0%DEBUG_64%
set DEBUG_FILE_32=%~dp0%DEBUG_32%
@REM 导出快捷方式路径
set PATH_64=%~dp0%NAME_64%.lnk
set PATH_32=%~dp0%NAME_32%.lnk
@REM 工作路径
set WORKING_DIR=%~dp0
@REM 图标文件
set ICON_PATH_64=%~dp0%ICON_NAME_64%
set ICON_PATH_32=%~dp0%ICON_NAME_32%

if not exist "%ICON_PATH_64%" (
    echo 缺少64位图标文件 %icon_path%
    timeout /t 5 /nobreak >nul
    exit /b 1
)

if not exist "%ICON_PATH_32%" (
    echo 缺少32位图标文件 %icon_path%
    timeout /t 5 /nobreak >nul
    exit /b 1
)

if exist "%PATH_64%" (
    del "%PATH_64%"
)

if exist "%PATH_32%" (
    del "%PATH_32%"
)

powershell -command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%PATH_64%'); $s.TargetPath = '%DEBUG_FILE_64%'; $s.IconLocation = '%ICON_PATH_64%'; $s.WorkingDirectory = '%WORKING_DIR%'; $s.Save()"
powershell -command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%PATH_32%'); $s.TargetPath = '%DEBUG_FILE_32%'; $s.IconLocation = '%ICON_PATH_32%'; $s.WorkingDirectory = '%WORKING_DIR%'; $s.Save()"
echo Create Complete
pause
