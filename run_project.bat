@echo off
setlocal

REM Check if Rscript is in PATH
where Rscript >nul 2>nul
if %errorlevel% equ 0 (
    echo Rscript found in PATH.
    Rscript run_api.R
    goto :EOF
)

REM Check common installation locations
if exist "C:\Program Files\R" (
    for /f "delims=" %%F in ('dir /b /s "C:\Program Files\R\Rscript.exe" 2^>nul') do (
        echo Found R at %%F
        "%%F" run_api.R
        goto :EOF
    )
)

if exist "C:\Program Files (x86)\R" (
    for /f "delims=" %%F in ('dir /b /s "C:\Program Files (x86)\R\Rscript.exe" 2^>nul') do (
        echo Found R at %%F
        "%%F" run_api.R
        goto :EOF
    )
)

REM If we get here, R was not found
echo.
echo ================================================================
echo ERROR: R is not installed or could not be found.
echo.
echo Please install R for Windows from:
echo https://cran.r-project.org/bin/windows/base/
echo.
echo After installing, please run this script again.
echo ================================================================
echo.
pause
