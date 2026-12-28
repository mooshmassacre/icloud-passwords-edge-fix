@echo off
setlocal EnableExtensions DisableDelayedExpansion
title iCloud Passwords for Edge - apply fix
rem SPDX-License-Identifier: MIT
rem
rem Tells Edge to open Apple's password helper through the shortcut (app
rem execution alias) that iCloud for Windows installs. Changes only the current
rem user's settings. Does not read or change any password.

set "NAME=com.apple.passwordmanager"
set "KEY=HKCU\Software\Microsoft\Edge\NativeMessagingHosts\%NAME%"
set "FOLDER=%LOCALAPPDATA%\iCloudPasswordsEdge"
set "FILE=%FOLDER%\%NAME%.json"
set "ALIAS=%LOCALAPPDATA%\Microsoft\WindowsApps\iCloudPasswordsExtensionHelper.exe"
chcp 65001 >nul 2>&1

if not exist "%ALIAS%" goto no_alias

rem Never replace an entry that another program created.
reg query "%KEY%" >nul 2>&1
if errorlevel 1 goto write
reg query "%KEY%" /ve 2>nul | findstr /i /l /c:"\iCloudPasswordsEdge\%NAME%.json" >nul
if errorlevel 1 goto other_entry

:write
if not exist "%FOLDER%" mkdir "%FOLDER%"
set "JSON_PATH=%ALIAS:\=\\%"
> "%FILE%" (
echo {
echo   "name": "%NAME%",
echo   "description": "Apple iCloud Passwords helper, opened through its app alias",
echo   "path": "%JSON_PATH%",
echo   "type": "stdio",
echo   "allowed_origins": ["chrome-extension://mfbcdcnpokpoajjciilocoachedjkima/"]
echo }
)
if not exist "%FILE%" goto failed
reg add "%KEY%" /ve /t REG_SZ /d "%FILE%" /f >nul
if errorlevel 1 goto failed

echo Done. Now make Edge reconnect:
echo.
echo 1. In Edge, open edge://extensions
echo 2. Turn iCloud Passwords off, wait 5 seconds and turn it on again.
echo 3. Open a website and click the iCloud Passwords icon.
echo 4. Type the 6-digit code that Windows shows.
echo.
echo To undo this, open undo_fix.bat.
pause
exit /b 0

:no_alias
echo Nothing was changed.
echo.
echo The iCloud shortcut was not found. Check that:
echo - iCloud for Windows is installed from the Microsoft Store.
echo - iCloudPasswordsExtensionHelper.exe is on in Windows Settings,
echo   Apps, Advanced app settings, App execution aliases.
pause
exit /b 1

:other_entry
echo Nothing was changed.
echo Edge already has a different entry for iCloud Passwords:
reg query "%KEY%" /ve
pause
exit /b 1

:failed
echo The fix could not be saved. Open undo_fix.bat and try again.
pause
exit /b 1
