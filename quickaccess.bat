@echo off
CHCP 65001 > NUL
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:VBSDynamicBuild
SET TempVBSFile=%temp%\~tmpSendKeysTemp.vbs
IF EXIST "%TempVBSFile%" DEL /F /Q "%TempVBSFile%"
ECHO Set WshShell = WScript.CreateObject("WScript.Shell") >>"%TempVBSFile%"
ECHO Wscript.Sleep 900                                    >>"%TempVBSFile%"
ECHO WshShell.SendKeys "{F11}"                            >>"%TempVBSFile%
ECHO Wscript.Sleep 900                                    >>"%TempVBSFile%"
CSCRIPT //nologo "%TempVBSFile%"
SET ROOT=C:\QuickAccess
color C

echo :VBSDynamicBuild
echo SET TempVBSFile=%temp%\~tmpSendKeysTemp.vbs
echo IF EXIST "%TempVBSFile%" DEL /F /Q "%TempVBSFile%"
echo ECHO Set WshShell = WScript.CreateObject("WScript.Shell") >>"%TempVBSFile%"
echo ECHO Wscript.Sleep 900                                    >>"%TempVBSFile%"
echo ECHO WshShell.SendKeys "{F11}"                            >>"%TempVBSFile%
echo ECHO Wscript.Sleep 900                                    >>"%TempVBSFile%"
echo CSCRIPT //nologo "%TempVBSFile%"

cls
echo ┌───────────────────────────────────────────────────────────────────────────┐
echo │                                                                           │
echo │ %ESC%[38;2;0;170;255m▄     ▄█████▄ ▄▄ ▄▄ ▄▄  ▄▄▄▄ ▄▄ ▄▄   ▄████▄  ▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄  ▄▄▄▄  ▄▄▄▄%ESC%[0m │
echo │ %ESC%[38;2;70;150;255m ▀▄   ██ ▄ ██ ██ ██ ██ ██▀▀▀ ██▄█▀   ██▄▄██ ██▀▀▀ ██▀▀▀ ██▄▄  ███▄▄ ███▄▄%ESC%[0m │
echo │ %ESC%[38;2;170;110;255m▄▀    ▀█████▀ ▀███▀ ██ ▀████ ██ ██   ██  ██ ▀████ ▀████ ██▄▄▄ ▄▄██▀ ▄▄██▀%ESC%[0m │
echo │ %ESC%[38;2;255;120;160m           ▀▀                                                  %ESC%[0m           │
echo │                                                                           │
echo └───────────────────────────────────────────────────────────────────────────┘
echo.
if not exist ".actions" goto starting
if exist ".actions" goto menu

:starting
cls
mkdir .actions 2>nul

echo Please select an app to add to Quick Access...
echo.

for /f "delims=" %%i in ('powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $f=New-Object System.Windows.Forms.OpenFileDialog; $f.Title='Select an Application'; if($f.ShowDialog() -eq 'OK'){Write-Output $f.FileName}"') do set "APPPATH=%%i"

if not defined APPPATH (
    echo No app selected.
    pause
    goto menu
)

for %%F in ("%APPPATH%") do set "APPNAME=%%~nF"

powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut('%cd%\.actions\%APPNAME%.lnk'); $s.TargetPath='%APPPATH%'; $s.Save()"

echo.
echo Added %APPNAME% to Quick Access.
timeout 3 >nul
goto menu

:menu
cls
echo ┌───────────────────────────────────────────────────────────────────────────┐
echo │                                                                           │
echo │ %ESC%[38;2;0;170;255m▄     ▄█████▄ ▄▄ ▄▄ ▄▄  ▄▄▄▄ ▄▄ ▄▄   ▄████▄  ▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄  ▄▄▄▄  ▄▄▄▄%ESC%[0m │
echo │ %ESC%[38;2;70;150;255m ▀▄   ██ ▄ ██ ██ ██ ██ ██▀▀▀ ██▄█▀   ██▄▄██ ██▀▀▀ ██▀▀▀ ██▄▄  ███▄▄ ███▄▄%ESC%[0m │
echo │ %ESC%[38;2;170;110;255m▄▀    ▀█████▀ ▀███▀ ██ ▀████ ██ ██   ██  ██ ▀████ ▀████ ██▄▄▄ ▄▄██▀ ▄▄██▀%ESC%[0m │
echo │ %ESC%[38;2;255;120;160m           ▀▀                                                  %ESC%[0m           │
echo │                                                                           │
echo └───────────────────────────────────────────────────────────────────────────┘
echo.

echo Quick Access Lists:
echo --------------------

for %%f in (.actions\*.lnk) do (
    call echo %%ESC%%[0;32m- %%~nf%%ESC%%[0m
)
call echo %%ESC%%[0;31m- PowerOptions%ESC%[0m 

echo.
echo Type an app name or system action to execute/open it
echo Type "add" to add another app
echo Type "exit" to quit
echo.

set /p choice="> "

set "choice=%choice: =%"

if /I "%choice%"=="" (
    echo Input cannot be blank!
    pause
    goto menu
)

if /I "%choice%"=="add" goto starting
if /I "%choice%"=="exit" goto exit
if /I "%choice%"=="PowerOptions" goto poweroptions

if exist ".actions\%choice%.lnk" (
    start "" ".actions\%choice%.lnk"
    exit
)

echo.
echo Shortcut not found.
pause
goto menu

:exit
cls
exit /b

:poweroptions
cls
echo ┌───────────────────────────────────────────────────────────────────────────┐
echo │                                                                           │
echo │ %ESC%[38;2;0;170;255m▄     ▄█████▄ ▄▄ ▄▄ ▄▄  ▄▄▄▄ ▄▄ ▄▄   ▄████▄  ▄▄▄▄  ▄▄▄▄ ▄▄▄▄▄  ▄▄▄▄  ▄▄▄▄%ESC%[0m │
echo │ %ESC%[38;2;70;150;255m ▀▄   ██ ▄ ██ ██ ██ ██ ██▀▀▀ ██▄█▀   ██▄▄██ ██▀▀▀ ██▀▀▀ ██▄▄  ███▄▄ ███▄▄%ESC%[0m │
echo │ %ESC%[38;2;170;110;255m▄▀    ▀█████▀ ▀███▀ ██ ▀████ ██ ██   ██  ██ ▀████ ▀████ ██▄▄▄ ▄▄██▀ ▄▄██▀%ESC%[0m │
echo │ %ESC%[38;2;255;120;160m           ▀▀                                                  %ESC%[0m           │
echo │                                                                           │
echo └───────────────────────────────────────────────────────────────────────────┘
echo.

echo ┌───────────────┐
echo │ PowerOptions: │
echo └───────────────┘
call echo %%ESC%%[0;32m- Shutdown%ESC%[0m
call echo %%ESC%%[0;32m- Restart%ESC%[0m
call echo %%ESC%%[0;32m- Hibernate%ESC%[0m
call echo %%ESC%%[0;32m- SignOut%ESC%[0m
call echo %%ESC%%[0;31m- QuickAccess%ESC%[0m 
echo.
set /p options="> "
if /I "%options%"=="Shutdown" start "" %ROOT%\vbs\shutdown\cvb.vbs && goto poweroptions
if /I "%options%"=="Restart" start "" %ROOT%\vbs\restart\cvb.vbs && goto poweroptions
if /I "%options%"=="Hibernate" start "" %ROOT%\vbs\hibernate\cvb.vbs && goto poweroptions
if /I "%options%"=="SignOut" start "" %ROOT%\vbs\signout\cvb.vbs && goto poweroptions
if /I "%options%"=="QuickAccess" goto menu
if /I "%options%"=="exit" exit /b