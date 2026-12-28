@echo off
setlocal EnableExtensions DisableDelayedExpansion
title iCloud Passwords for Edge - undo fix
rem SPDX-License-Identifier: MIT
rem
rem Removes only what apply_fix.bat created.

set "NAME=com.apple.passwordmanager"
set "KEY=HKCU\Software\Microsoft\Edge\NativeMessagingHosts\%NAME%"
set "FOLDER=%LOCALAPPDATA%\iCloudPasswordsEdge"
set "FILE=%FOLDER%\%NAME%.json"
chcp 65001 >nul 2>&1

reg query "%KEY%" /ve 2>nul | findstr /i /l /c:"\iCloudPasswordsEdge\%NAME%.json" >nul
if errorlevel 1 goto remove_file
reg delete "%KEY%" /f >nul
if errorlevel 1 goto failed

:remove_file
if exist "%FILE%" del "%FILE%"
if exist "%FILE%" goto failed
rem Removes the folder only when it is empty.
if exist "%FOLDER%" rmdir "%FOLDER%" 2>nul

echo Done. The fix is no longer on this computer.
echo Restart Edge to finish.
pause
exit /b 0

:failed
echo The fix could not be fully removed. Close Edge and try again.
pause
exit /b 1
