Write-Host "Freeing port 7148..." -ForegroundColor Cyan
Write-Host ""

# Step 1: Stop Docker containers using port 7148
Write-Host "Step 1: Stopping Docker containers..." -ForegroundColor Yellow
docker-compose down 2>$null

# Find all containers using port 7148
$containers = docker ps -a --format "{{.ID}}" --filter "publish=7148" 2>$null
if ($containers) {
    foreach ($container in $containers) {
        Write-Host "Stopping container: $container" -ForegroundColor Yellow
        docker stop $container 2>$null
        Write-Host "Removing container: $container" -ForegroundColor Yellow
        docker rm $container 2>$null
    }
}

# Step 2: Find Windows processes using port 7148
Write-Host ""
Write-Host "Step 2: Checking Windows processes..." -ForegroundColor Yellow
$connections = Get-NetTCPConnection -LocalPort 7148 -ErrorAction SilentlyContinue

if ($connections) {
    $processIds = $connections | Select-Object -ExpandProperty OwningProcess -Unique
    foreach ($pid in $processIds) {
        try {
            $process = Get-Process -Id $pid -ErrorAction Stop
            Write-Host "Found process using port 7148:" -ForegroundColor Red
            Write-Host "  PID: $($process.Id)" -ForegroundColor White
            Write-Host "  Name: $($process.ProcessName)" -ForegroundColor White
            Write-Host "  Path: $($process.Path)" -ForegroundColor White
            
            # Ask to kill the process
            Write-Host ""
            $response = Read-Host "Do you want to stop this process? (Y/N)"
            if ($response -eq 'Y' -or $response -eq 'y') {
                Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue
                Write-Host "Process $pid stopped successfully!" -ForegroundColor Green
            }
        } catch {
            Write-Host "Process $pid not found or already stopped" -ForegroundColor Yellow
        }
    }
} else {
    Write-Host "No Windows processes found using port 7148" -ForegroundColor Green
}

# Step 3: Verify port is free
Write-Host ""
Write-Host "Step 3: Verifying port 7148 is free..." -ForegroundColor Yellow
Start-Sleep -Seconds 2
$check = Get-NetTCPConnection -LocalPort 7148 -ErrorAction SilentlyContinue
$checkContainers = docker ps --filter "publish=7148" --format "{{.ID}}" 2>$null

if (-not $check -and -not $checkContainers) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Green
    Write-Host "Port 7148 is now free!" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "Port 7148 may still be in use!" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "Run .\check-port.ps1 to investigate further" -ForegroundColor Yellow
}

Read-Host "Press Enter to continue"

