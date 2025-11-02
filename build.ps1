Write-Host "Building Docker image for drilling_ai_app..." -ForegroundColor Cyan
Write-Host ""

# Build the Docker image
docker build -t drilling-ai-app .

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "Docker image built successfully!" -ForegroundColor Green
    Write-Host "Image name: drilling-ai-app" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "To run the container, use:" -ForegroundColor Yellow
    Write-Host "  docker run -p 7148:7148 drilling-ai-app" -ForegroundColor White
    Write-Host ""
    Write-Host "Or use docker-compose:" -ForegroundColor Yellow
    Write-Host "  docker-compose up" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "Docker build failed!" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    exit $LASTEXITCODE
}

Read-Host "Press Enter to continue"

