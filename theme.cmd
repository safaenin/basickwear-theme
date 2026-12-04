@echo off
setlocal
set "STORE=%BASICKWEAR_SHOPIFY_STORE%"
if /i not "%~1"=="check" if not defined STORE (
    echo Set BASICKWEAR_SHOPIFY_STORE in your Windows environment first.
    exit /b 1
)

pushd "%~dp0" || exit /b 1
call :run "%~1"
set "RESULT=%ERRORLEVEL%"
popd
exit /b %RESULT%

:run
if /i "%~1"=="dev" (
    call shopify.cmd theme dev --store "%STORE%"
    exit /b
)

if /i "%~1"=="check" (
    call shopify.cmd theme check --fail-level error
    exit /b
)

if /i "%~1"=="preview" (
    call shopify.cmd theme check --fail-level error
    if errorlevel 1 exit /b 1
    call shopify.cmd theme push --unpublished --store "%STORE%"
    exit /b
)

if /i "%~1"=="list" (
    call shopify.cmd theme list --store "%STORE%"
    exit /b
)

echo Usage: theme.cmd dev ^| check ^| preview ^| list
exit /b 1