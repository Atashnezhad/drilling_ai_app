@echo off
echo Building Docker image using docker-compose...
echo.

REM Build using docker-compose
docker-compose build

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ==========================================
    echo Docker image built successfully!
    echo ==========================================
    echo.
    echo To start the container, use:
    echo   docker-compose up
    echo.
    echo Or to run in detached mode:
    echo   docker-compose up -d
) else (
    echo.
    echo ==========================================
    echo Docker build failed!
    echo ==========================================
    exit /b %ERRORLEVEL%
)

pause

