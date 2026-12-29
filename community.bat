@echo off
set ".community=%USERPROFILE%\.community"
if not exist "%.community%" mkdir %.community%
if not exist "%.community%\.cr_users_settings.cmrs" (
	(
		echo 1.13
		echo %USERNAME%
	) >> "%.community%\.cr_users_settings.cmrs"
	attrib +S +H "%.community%\.cr_users_settings.cmrs"
)
if not exist "%.community%\custom_settings.cmrs" type nul > "%.community%\custom_settings.cmrs"
if not exist "%~dp0\settings.cmrs" (
	net session >nul 2>&1
	if errorlevel 1 (
		powershell -NoProfile -Command "Start-Process '%~f0' --create-files -Verb RunAs"
		exit /b
	)
	(
		echo 1.13
		echo all_settings
	) > "%~dp0\settings.cmrs"
)

set /p "CMVERSION=" < "%~dp0\settings.cmrs"

echo Community framework ^(c^) 2026 Cycoatrole Software

if "%1" == "-h" (
	call :help
	exit /b
)

if "%1" == "--help" (
	call :help
	exit /b
)

if "%1" == "--version" (
	set /p "=[1A" 0>nul
	set /p "=[2K" 0>nul
	echo [32m%CMVERSION%[0m
	exit /b
)

if "%1" == "-V" (
	set /p "=[1A" 0>nul
	set /p "=[2K" 0>nul
	echo [32m%CMVERSION%[0m
	exit /b
)

if "%1" == "/ver" (
	set /p "=[1A" 0>nul
	set /p "=[2K" 0>nul
	echo [32m%CMVERSION%[0m
	exit /b
)

if "%1" == "help" (
	if "%2" == "language" (
		set /p "=[1A" 0>nul
		set /p "=[2K" 0>nul
		start https://community.sahand.website/info/language.html
		exit /b
	)
	call :help
	exit /b
)

if "%1" == "language" (
	goto :language
	exit /b
)

if "%1" == "--create-files" (
	set /p "=[1A" 0>nul
	set /p "=[2K" 0>nul
	exit /b
)
if "%1" == "-cr" (
	set /p "=[1A" 0>nul
	set /p "=[2K" 0>nul
	exit /b
)

if "%1" == "" (
	<nul set /p "=]0;Community shell\"
	<nul set /p "=[1A"
	<nul set /p "=[2K"
	curl -fsSo "%temp%\community_help.arg" https://community.sahand.website/help.arg || (
		echo [31mERROR: [0m Couldn't fetch help. You have to be connected to the internet
		exit /b 1
	)
	set /p "=[?1049h" 0>nul
	cls
	echo Community Shell ^(c^) 2026 Cycoatrole Software
	echo.
	goto :sh
)

for /f "tokens=4 delims= " %%C in ('chcp') do set "OLD_CODEPAGE=%%C"
chcp 65001 >nul
echo [31mCould not find the argument or executeble "%1".[0m
echo Possible reasons for this include:
echo   • You misspelled an argument or an executeble
echo   • You tryed to run a language but forgot you have to put a language command(/executeble) to run the language
chcp %OLD_CODEPAGE% >nul
exit /b 1

:sh
set command=
set command_raw=
set arg1=
set /p command_raw="CMTYSH> "

for /F "delims= " %%A in ("%command_raw%") do (
	set "command=%%A"
	set "arg1=%%B"
	set "arg2=%%C"
	set "arg3=%%D"
)
if "%command%" == "exit" (
	del "%temp%\community_help.arg"
	set /p "=[?1049l" 0>nul
	exit /b
)
if "%command%" == "help" (
	powershell -nop -c "Get-Content -Raw '%temp%\community_help.arg' | Write-Host -NoNewLine"
	<nul set /p "=[0m"
	echo.
	goto :sh
)
if "%command%" == "language" (
	if "%arg1%" == "cts" call :language.cts
	goto :sh
)
if "%command%" == "clear" (
	cls
	goto :sh
)
if not defined command goto :sh
echo Run help because there is no command that matches "%command%"
goto :sh

:help
set /p "=[1A" 0>nul
set /p "=[2K" 0>nul
curl -fsSo "%temp%\community_help.arg" https://community.sahand.website/help.arg || (
	echo [31mERROR: [0m Couldn't fetch help. You have to be connected to the internet
	exit /b 1
)
powershell -nop -c "Get-Content -Raw '%temp%\community_help.arg' | Write-Host -NoNewLine"
del "%temp%\community_help.arg"
exit /b

:language
if "%2" == "cts" (
	goto :language.cts
	exit /b
)

for /f "tokens=4 delims= " %%C in ('chcp') do set "OLD_CODEPAGE=%%C"
chcp 65001 >nul

if "%2" == "" (
	echo [31mERROR:[0m  Not enough arguments for 'language'. Expected 1 or above arguments but got 0
	echo [33m╭──────────────────────────────────────────────────────────────────────────────╮[0m
	echo [33m│                                                                              │[0m
	echo [33m│                              [35mProtip[0m:[33m                                         │[0m
	echo [33m│  [32mGo to [34;4mhttps://community.sahand.website/info/language.html[0;32m for more knowlage[0;33m │[0m
	echo [33m│                                                                              │[0m
	echo [33m╰──────────────────────────────────────────────────────────────────────────────╯[0m

	chcp %OLD_CODEPAGE% >nul

	exit /b 1
)

echo [31mERROR:[0m Invalid argument for language: '%2'.[0m
echo [97mUse `community language --help`[0m

exit /b 1

:language.cts
where ctrun >nul 2>&1
if errorlevel 1 goto :install_ctrun
if not errorlevel 1 (
	set /p "=[1A" 0>nul
	set /p "=[2K" 0>nul
)

ctrun %3
exit /b

:install_ctrun
echo No CTRun was found (in PATH).
set "choose_install_ctrun="
set /p "choose_install_ctrun=Do you want to install CTRun? [y/N] "

if /i "%choose_install_ctrun%" == "y" goto :download_ctrun
if not defined choose_install_ctrun goto :decline_ctrun
if /i "%choose_install_ctrun%" == "n" goto :decline_ctrun

echo Invalid choice.
exit /b 1

:decline_ctrun
echo OK.
exit /b

:download_ctrun
echo Downloading CTRun installer...

if not exist "%.community%" md "%.community%"

pushd "%.community%"

curl -fLO "https://ct.sahand.website/ctrun/ctruninstall/CTRunSetup-x64.exe"

popd

if errorlevel 1 (
    echo Failed to download CTRun.
    exit /b 1
)

if not exist "%.community%\CTRunSetup-x64.exe" (
    echo Installer was not downloaded.
    exit /b 1
)

echo Installing...

"%.community%\CTRunSetup-x64.exe" --install-automatically --add-to-path:yes --install-location:"C:\Program Files\CTRun"

if errorlevel 1 (
    echo CTRun installation failed.
    exit /b 1
)

echo CTRun installed successfully.
exit /b

:prv.powershell
for /F %%C in ('chcp') do set "CODEPAGE=%%C"

chcp 437 >nul
powershell -nol -nop -c "%~1"
chcp %CODEPAGE% >nul

exit /b