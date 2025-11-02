Write-Host "Building Docker image using docker-compose..." -ForegroundColor Cyan
Write-Host ""

# Build using docker-compose
docker-compose build

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "Docker image built successfully!" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "To start the container, use:" -ForegroundColor Yellow
    Write-Host "  docker-compose up" -ForegroundColor White
    Write-Host ""
    Write-Host "Or to run in detached mode:" -ForegroundColor Yellow
    Write-Host "  docker-compose up -d" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "Docker build failed!" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    exit $LASTEXITCODE
}

Read-Host "Press Enter to continue"

