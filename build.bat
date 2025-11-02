@echo off
echo Building Docker image for drilling_ai_app...
echo.

REM Build the Docker image
docker build -t drilling-ai-app .

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ==========================================
    echo Docker image built successfully!
    echo Image name: drilling-ai-app
    echo ==========================================
    echo.
    echo To run the container, use:
    echo   docker run -p 7148:7148 drilling-ai-app
    echo.
    echo Or use docker-compose:
    echo   docker-compose up
) else (
    echo.
    echo ==========================================
    echo Docker build failed!
    echo ==========================================
    exit /b %ERRORLEVEL%
)

pause

