Write-Host "Building and running Docker container..." -ForegroundColor Cyan
Write-Host ""

# Build the Docker image
Write-Host "Step 1: Building Docker image..." -ForegroundColor Yellow
docker build -t drilling-ai-app .

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "Docker build failed!" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    Read-Host "Press Enter to continue"
    exit $LASTEXITCODE
}

Write-Host ""
Write-Host "Step 2: Starting Docker container..." -ForegroundColor Yellow
Write-Host "Container will be accessible at http://localhost:7148" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the container" -ForegroundColor Yellow
Write-Host ""

# Run the Docker container
docker run -p 7148:7148 drilling-ai-app

Read-Host "Press Enter to continue"

