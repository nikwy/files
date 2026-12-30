@chcp 65001 >nul
@net session >nul 2>&1
@if %errorlevel% neq 0 (
    echo Error! Run this file as an administrator
    pause
	exit /b 1
)
@chcp 866 >nul

powercfg -h off
bcdedit /set disabledynamictick yes
bcdedit /set useplatformtick yes
dism /Online /Set-ReservedStorageState /State:Disabled
dism /Online /Disable-Feature /FeatureName:Recall

@pause