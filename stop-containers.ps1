Write-Host "Stopping all Docker containers for drilling_ai_app..." -ForegroundColor Cyan
Write-Host ""

# Stop and remove containers using docker-compose
Write-Host "Step 1: Stopping docker-compose services..." -ForegroundColor Yellow
docker-compose down

if ($LASTEXITCODE -ne 0) {
    Write-Host "Note: docker-compose down may have failed if no services were running" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Step 2: Checking for any remaining containers..." -ForegroundColor Yellow
$containers = docker ps -a --filter "name=drilling_ai_app" --format "{{.ID}}"
if ($containers) {
    Write-Host "Found containers: $containers" -ForegroundColor Yellow
    foreach ($container in $containers) {
        Write-Host "Stopping container: $container" -ForegroundColor Yellow
        docker stop $container
        Write-Host "Removing container: $container" -ForegroundColor Yellow
        docker rm $container
    }
} else {
    Write-Host "No containers found" -ForegroundColor Green
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "Containers stopped and removed!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

Read-Host "Press Enter to continue"

