Write-Host "Cleaning up and rebuilding Docker image..." -ForegroundColor Cyan
Write-Host ""

# Step 1: Stop any running containers
Write-Host "Step 1: Stopping existing containers..." -ForegroundColor Yellow
docker-compose down
$containers = docker ps -a --filter "name=drilling_ai_app" --format "{{.ID}}"
foreach ($container in $containers) {
    docker stop $container 2>$null
    docker rm $container 2>$null
}

# Step 2: Remove old image
Write-Host ""
Write-Host "Step 2: Removing old Docker image..." -ForegroundColor Yellow
docker rmi drilling-ai-app 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "Note: Image may not exist, continuing..." -ForegroundColor Yellow
}

# Step 3: Build new image
Write-Host ""
Write-Host "Step 3: Building new Docker image..." -ForegroundColor Yellow
docker build -t drilling-ai-app .

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "Docker image built successfully!" -ForegroundColor Green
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

