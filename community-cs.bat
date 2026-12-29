@echo off
if "%1" == "help" (
	echo not
	exit /b 1
)
if "%1" == "chfiles" if "%2" == "--loop" goto chfilesl
goto :eof
:chfilesl
 cls
 if not exist "%USERPROFILE%\.community" echo No .community folder found in %USERPROFILE%
 if not exist "%~dp0\settings.cmrs" echo No settings.cmrs file found in %~dp0
 timeout /nobreak 1 >nul
 cls
 goto :chfilesl