@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 936 >nul
title A Sky Full of Stars 画廊补丁 v1.2 - 安装

cd /d "%~dp0"

set "GAME="
set "FROM_ARG="
if not "%~1"=="" set "GAME=%~1"
if not "%~1"=="" set "FROM_ARG=1"
if defined GAME goto normalize

if exist "D:\steam\steamapps\common\A Sky Full of Stars\AdvHD.exe" set "GAME=D:\steam\steamapps\common\A Sky Full of Stars"
if defined GAME goto auto_found
if exist "C:\Program Files (x86)\Steam\steamapps\common\A Sky Full of Stars\AdvHD.exe" set "GAME=C:\Program Files (x86)\Steam\steamapps\common\A Sky Full of Stars"
if defined GAME goto auto_found
if exist "C:\Program Files\Steam\steamapps\common\A Sky Full of Stars\AdvHD.exe" set "GAME=C:\Program Files\Steam\steamapps\common\A Sky Full of Stars"
if defined GAME goto auto_found
if exist "D:\SteamLibrary\steamapps\common\A Sky Full of Stars\AdvHD.exe" set "GAME=D:\SteamLibrary\steamapps\common\A Sky Full of Stars"
if defined GAME goto auto_found
if exist "E:\SteamLibrary\steamapps\common\A Sky Full of Stars\AdvHD.exe" set "GAME=E:\SteamLibrary\steamapps\common\A Sky Full of Stars"
if defined GAME goto auto_found

set "STEAMPATH="
for /f "tokens=2,*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul ^| find /I "SteamPath"') do set "STEAMPATH=%%B"
if not defined STEAMPATH goto manual_path
set "STEAMPATH=%STEAMPATH:/=\%"
if exist "%STEAMPATH%\steamapps\common\A Sky Full of Stars\AdvHD.exe" set "GAME=%STEAMPATH%\steamapps\common\A Sky Full of Stars"
if defined GAME goto auto_found
goto manual_path

:auto_found
echo.
echo 自动检测到游戏目录：
echo   !GAME!
echo.
echo 按回车直接使用这个目录；如果要装到别的位置，请把游戏文件夹拖入本窗口，
echo 或粘贴完整路径，然后按回车。
set "INPUT="
set /p "INPUT=游戏目录（留空使用上面的路径）: "
if not defined INPUT goto normalize
set "GAME=!INPUT!"
goto normalize

:manual_path
echo.
echo 没有自动检测到游戏目录。
echo 请把游戏安装文件夹拖入本窗口，或粘贴完整路径，然后按回车。
set "INPUT="
set /p "INPUT=游戏目录: "
if not defined INPUT goto not_found
set "GAME=!INPUT!"
goto normalize

:normalize
set "GAME=!GAME:"=!"
set "GAME=!GAME:/=\!"
if "!GAME:~-1!"=="\" set "GAME=!GAME:~0,-1!"
if not exist "!GAME!\AdvHD.exe" goto bad_game

if not exist "files\Rio.arc" goto missing_files
if not exist "files\SysGraphic.arc" goto missing_files
if not exist "files\Script.arc" goto missing_files
if not exist "files\zh-CN\Script.arc" goto missing_files
if not exist "files\zh-CN\SysGraphic.arc" goto missing_files

tasklist /FI "IMAGENAME eq AdvHD.exe" 2>nul | find /I "AdvHD.exe" >nul
if not errorlevel 1 goto running

set "BAK=!GAME!\_GalleryCG_Patch_Backup"
if exist "!BAK!\Rio.arc" if exist "!BAK!\SysGraphic.arc" if exist "!BAK!\Script.arc" if exist "!BAK!\zh-CN\Script.arc" if exist "!BAK!\zh-CN\SysGraphic.arc" goto have_backup
if exist "!BAK!" goto bad_backup

echo.
echo 首次安装：正在备份游戏原版文件...
mkdir "!BAK!" 2>nul
if errorlevel 1 goto backup_failed
mkdir "!BAK!\zh-CN" 2>nul
copy /Y "!GAME!\Rio.arc" "!BAK!\Rio.arc" >nul
if errorlevel 1 goto backup_failed
copy /Y "!GAME!\SysGraphic.arc" "!BAK!\SysGraphic.arc" >nul
if errorlevel 1 goto backup_failed
copy /Y "!GAME!\Script.arc" "!BAK!\Script.arc" >nul
if errorlevel 1 goto backup_failed
copy /Y "!GAME!\zh-CN\Script.arc" "!BAK!\zh-CN\Script.arc" >nul
if errorlevel 1 goto backup_failed
copy /Y "!GAME!\zh-CN\SysGraphic.arc" "!BAK!\zh-CN\SysGraphic.arc" >nul
if errorlevel 1 goto backup_failed
echo 原版备份已保存到：!BAK!
goto install_copy

:have_backup
echo.
echo 检测到已有原版备份，将继续使用它。

:install_copy
echo 正在写入补丁文件...
copy /Y "files\Rio.arc" "!GAME!\Rio.arc" >nul
if errorlevel 1 goto copy_failed
copy /Y "files\SysGraphic.arc" "!GAME!\SysGraphic.arc" >nul
if errorlevel 1 goto copy_failed
copy /Y "files\Script.arc" "!GAME!\Script.arc" >nul
if errorlevel 1 goto copy_failed
copy /Y "files\zh-CN\Script.arc" "!GAME!\zh-CN\Script.arc" >nul
if errorlevel 1 goto copy_failed
copy /Y "files\zh-CN\SysGraphic.arc" "!GAME!\zh-CN\SysGraphic.arc" >nul
if errorlevel 1 goto copy_failed

echo.
echo 安装完成。请从 Steam 启动游戏：画廊第 8-10 页有新增的 33 个 CG 条目；
echo 画廊顶部还会出现「场景 / SCENE」标签，里面有 17 个场景回放。
echo 手动替换：也可把 files 文件夹里的文件按相同路径直接复制覆盖到游戏目录。
echo 备份目录：!BAK!
echo 提示：Steam 验证游戏文件完整性会还原补丁，之后重新运行本脚本即可。
echo.
if not defined SKY_PATCH_NO_PAUSE pause
exit /b 0

:not_found
echo.
echo [错误] 没有输入游戏目录，已退出。
echo 可重新运行本脚本并粘贴游戏目录，或使用手动替换方式。
goto fail

:bad_game
echo.
echo [错误] 在这个目录里找不到 AdvHD.exe：
echo   !GAME!
if defined FROM_ARG goto bad_game_arg
echo 请重新输入正确的游戏目录。
goto manual_path

:bad_game_arg
echo 请把包含 AdvHD.exe 的游戏文件夹拖到本脚本上运行。
goto fail

:missing_files
echo [错误] 补丁文件缺失，请确认 files 文件夹完整。
goto fail

:running
echo [错误] 检测到游戏正在运行，请先关闭游戏后再安装。
goto fail

:bad_backup
echo [错误] 已存在备份目录，但里面的原版文件不完整：
echo   !BAK!
echo 为避免覆盖备份，安装已停止。请先手动检查这个目录。
goto fail

:backup_failed
echo [错误] 创建或写入原版备份失败，安装已停止。
goto fail

:copy_failed
echo [错误] 写入补丁文件失败，请确认游戏已关闭，并检查文件权限。
goto fail

:fail
echo.
if not defined SKY_PATCH_NO_PAUSE pause
exit /b 1
