@echo off
color 0A
title Temp File Cleaner

:MENU
cls
echo ================================
echo      TEMP FILE CLEANER
echo ================================
echo 1. Delete contents of %%TEMP%% folder
echo 2. Delete contents of C:\Windows\Temp
echo 3. Delete contents of both folders
echo 4. Exit
echo.
set /p choice=Enter your choice (1-4): 

if "%choice%"=="1" goto DELETE_TEMP
if "%choice%"=="2" goto DELETE_WIN_TEMP
if "%choice%"=="3" goto DELETE_BOTH
if "%choice%"=="4" goto END
goto MENU

:DELETE_TEMP
echo Deleting contents of %TEMP% ...
del /q /f "%TEMP%\*" >nul 2>&1
for /d %%i in ("%TEMP%\*") do rd /s /q "%%i" >nul 2>&1
echo Done.
pause
goto MENU

:DELETE_WIN_TEMP
echo Deleting contents of C:\Windows\Temp ...
del /q /f "C:\Windows\Temp\*" >nul 2>&1
for /d %%i in ("C:\Windows\Temp\*") do rd /s /q "%%i" >nul 2>&1
echo Done.
pause
goto MENU

:DELETE_BOTH
echo Deleting both %%TEMP%% and C:\Windows\Temp ...
call :DELETE_TEMP
call :DELETE_WIN_TEMP
echo All temp files deleted.
pause
goto MENU

:END
echo Exiting program...
timeout /t 2 >nul
exit