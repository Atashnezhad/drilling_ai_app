@echo off
echo Building and running Docker container...
echo.

REM Build the Docker image
echo Step 1: Building Docker image...
docker build -t drilling-ai-app .

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ==========================================
    echo Docker build failed!
    echo ==========================================
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo Step 2: Starting Docker container...
echo Container will be accessible at http://localhost:7148
echo Press Ctrl+C to stop the container
echo.

REM Run the Docker container
docker run -p 7148:7148 drilling-ai-app

pause

