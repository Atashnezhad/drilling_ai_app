Write-Host "Checking what's using port 7148..." -ForegroundColor Cyan
Write-Host ""

# Check if any Docker containers are using port 7148
Write-Host "=== Docker Containers ===" -ForegroundColor Yellow
docker ps --filter "publish=7148" --format "table {{.ID}}\t{{.Names}}\t{{.Ports}}\t{{.Status}}"

Write-Host ""
Write-Host "=== All Docker Containers (including stopped) ===" -ForegroundColor Yellow
docker ps -a --filter "publish=7148" --format "table {{.ID}}\t{{.Names}}\t{{.Ports}}\t{{.Status}}"

Write-Host ""
Write-Host "=== Windows Processes ===" -ForegroundColor Yellow
$processes = Get-NetTCPConnection -LocalPort 7148 -ErrorAction SilentlyContinue | Select-Object -ExpandProperty OwningProcess -Unique
if ($processes) {
    foreach ($pid in $processes) {
        $proc = Get-Process -Id $pid -ErrorAction SilentlyContinue
        if ($proc) {
            Write-Host "PID: $($proc.Id) - $($proc.ProcessName) - $($proc.Path)" -ForegroundColor Red
        }
    }
} else {
    Write-Host "No Windows processes found using port 7148" -ForegroundColor Green
}

Read-Host "Press Enter to continue"

