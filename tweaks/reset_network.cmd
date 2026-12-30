@chcp 65001 >nul
@net session >nul 2>&1
@if %errorlevel% neq 0 (
    echo Error! Run this file as an administrator
    pause
	exit /b 1
)
@chcp 866 >nul

ipconfig /flushdns
netsh winsock reset
netsh int ip reset
netsh int ipv6 reset
netsh winhttp reset proxy
netcfg -d

@pause