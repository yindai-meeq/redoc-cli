@echo off
rem Local CI script - mirrors .github/workflows/docker-smoke-test.yml
setlocal enabledelayedexpansion

set SCRIPT_DIR=%~dp0
set ROOT=%SCRIPT_DIR%..
set FIXTURE=%SCRIPT_DIR%fixtures\sample.yaml
set WORK=%SCRIPT_DIR%..\work

rem --------------------------------------------------
rem [1/4] Checkout - skip (already on local filesystem)
rem --------------------------------------------------
echo.
echo === [1/4] Checkout (local: skip) ===
echo Working directory: %ROOT%

rem --------------------------------------------------
rem [2/4] Docker image build
rem --------------------------------------------------
echo.
echo === [2/4] Docker image build ===
pushd %ROOT%
docker build -t redoc-cli .
if errorlevel 1 goto :fail
popd

rem --------------------------------------------------
rem [3/4] Run HTML generation (smoke test)
rem --------------------------------------------------
echo.
echo === [3/4] Run HTML generation (smoke test) ===
copy /Y "%FIXTURE%" "%WORK%\sample.yaml"
if errorlevel 1 goto :fail
docker run --rm --mount type=bind,source=%WORK%,target=/work redoc-cli
if errorlevel 1 goto :fail

rem --------------------------------------------------
rem [4/4] Verify generated HTML exists
rem --------------------------------------------------
echo.
echo === [4/4] Verify generated HTML exists ===
if exist "%WORK%\sample.html" (
    echo OK: %WORK%\sample.html
) else (
    echo FAIL: %WORK%\sample.html not found
    goto :fail
)

echo.
echo All steps passed.
endlocal
exit /b 0

:fail
echo.
echo CI FAILED at above step.
endlocal
exit /b 1

