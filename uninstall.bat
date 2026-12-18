@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 936 >nul
title A Sky Full of Stars 画廊补丁 v1.2 - 卸载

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
echo 按回车直接使用这个目录；如果要操作别的位置，请把游戏文件夹拖入本窗口，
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

tasklist /FI "IMAGENAME eq AdvHD.exe" 2>nul | find /I "AdvHD.exe" >nul
if not errorlevel 1 goto running

set "BAK=!GAME!\_GalleryCG_Patch_Backup"
if not exist "!BAK!\Rio.arc" goto no_backup
if not exist "!BAK!\SysGraphic.arc" goto no_backup
if not exist "!BAK!\Script.arc" goto no_backup
if not exist "!BAK!\zh-CN\Script.arc" goto no_backup
if not exist "!BAK!\zh-CN\SysGraphic.arc" goto no_backup

echo.
echo 正在从原版备份恢复文件...
copy /Y "!BAK!\Rio.arc" "!GAME!\Rio.arc" >nul
if errorlevel 1 goto restore_failed
copy /Y "!BAK!\SysGraphic.arc" "!GAME!\SysGraphic.arc" >nul
if errorlevel 1 goto restore_failed
copy /Y "!BAK!\Script.arc" "!GAME!\Script.arc" >nul
if errorlevel 1 goto restore_failed
copy /Y "!BAK!\zh-CN\Script.arc" "!GAME!\zh-CN\Script.arc" >nul
if errorlevel 1 goto restore_failed
copy /Y "!BAK!\zh-CN\SysGraphic.arc" "!GAME!\zh-CN\SysGraphic.arc" >nul
if errorlevel 1 goto restore_failed

echo.
echo 卸载完成，已恢复为原版文件。
echo 备份目录仍然保留：!BAK!
echo 手动恢复：也可以把备份目录里的 5 个文件按相对路径复制回游戏目录。
echo.
if not defined SKY_PATCH_NO_PAUSE pause
exit /b 0

:not_found
echo.
echo [错误] 没有输入游戏目录，已退出。
echo 可重新运行本脚本并粘贴游戏目录，或使用 Steam 验证文件完整性。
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

:running
echo [错误] 检测到游戏正在运行，请先关闭游戏后再卸载。
goto fail

:no_backup
echo [错误] 没有找到完整的原版备份目录：
echo   !BAK!
echo 无法自动恢复。可以通过 Steam 的「验证游戏文件完整性」还原原版文件。
goto fail

:restore_failed
echo [错误] 恢复原版文件失败，请确认游戏已关闭，并检查文件权限。
goto fail

:fail
echo.
if not defined SKY_PATCH_NO_PAUSE pause
exit /b 1
