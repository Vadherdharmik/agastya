@echo off
setlocal ENABLEDELAYEDEXPANSION
REM ---- Check token ----
if "%PYPI_TOKEN%"=="" (
    echo X PYPI_TOKEN environment variable is not set.
    echo Set it with:
    echo setx PYPI_TOKEN pypi-xxxxxxxxxxxxxxxx
    pause
    exit /b 1
)

REM ---- Clean old builds ----
rmdir /s /q dist 2>nul
rmdir /s /q build 2>nul
rmdir /s /q *.egg-info 2>nul

REM ---- Build ----

python -m build
if errorlevel 1 goto error

REM ---- Check package ----

python -m twine check dist/*
if errorlevel 1 goto error


REM ---- Upload ----
python -m twine upload dist/* ^
  --skip-existing ^
  -u __token__ ^
  -p %PYPI_TOKEN%
if errorlevel 1 goto error

echo.
echo Y Upload successful!
pause
goto end

:error
echo.
echo X Upload failed.
pause
exit /b 1

:end
endlocal
