Write-Host "Preparing to push to Git repository..." -ForegroundColor Cyan
Write-Host ""

# Check if git is initialized
if (-not (Test-Path .git)) {
    Write-Host "Git repository not initialized. Initializing now..." -ForegroundColor Yellow
    git init
    Write-Host "Git initialized!" -ForegroundColor Green
}

# Check current git status
Write-Host "Checking git status..." -ForegroundColor Yellow
git status

Write-Host ""
Write-Host "Adding all files..." -ForegroundColor Yellow
git add .

Write-Host ""
Write-Host "Current changes:" -ForegroundColor Yellow
git status --short

Write-Host ""
$commitMessage = Read-Host "Enter commit message (or press Enter for default)"
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    $commitMessage = "Initial commit: Add drilling AI app with Docker configuration"
}

Write-Host ""
Write-Host "Committing changes..." -ForegroundColor Yellow
git commit -m $commitMessage

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "Commit failed! Check the error above." -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    Read-Host "Press Enter to continue"
    exit $LASTEXITCODE
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "Changes committed successfully!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""

# Check if remote exists
$remoteExists = git remote | Select-String "origin"
if (-not $remoteExists) {
    Write-Host "No remote repository configured." -ForegroundColor Yellow
    Write-Host ""
    $setupRemote = Read-Host "Do you want to add a remote repository? (Y/N)"
    
    if ($setupRemote -eq 'Y' -or $setupRemote -eq 'y') {
        $remoteUrl = Read-Host "Enter remote repository URL (e.g., https://github.com/username/repo.git)"
        if (-not [string]::IsNullOrWhiteSpace($remoteUrl)) {
            git remote add origin $remoteUrl
            Write-Host "Remote 'origin' added: $remoteUrl" -ForegroundColor Green
        }
    } else {
        Write-Host ""
        Write-Host "To add a remote later, use:" -ForegroundColor Yellow
        Write-Host "  git remote add origin <repository-url>" -ForegroundColor White
        Write-Host ""
        Write-Host "Then push with:" -ForegroundColor Yellow
        Write-Host "  git push -u origin master" -ForegroundColor White
        Read-Host "Press Enter to continue"
        exit 0
    }
}

# Show current remote
Write-Host ""
Write-Host "Current remote repositories:" -ForegroundColor Yellow
git remote -v

Write-Host ""
$pushNow = Read-Host "Do you want to push to remote now? (Y/N)"
if ($pushNow -eq 'Y' -or $pushNow -eq 'y') {
    Write-Host ""
    Write-Host "Pushing to remote repository..." -ForegroundColor Yellow
    
    # Get the default branch name
    $branch = git branch --show-current
    if ([string]::IsNullOrWhiteSpace($branch)) {
        $branch = "master"
    }
    
    Write-Host "Pushing branch: $branch" -ForegroundColor Yellow
    git push -u origin $branch
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "==========================================" -ForegroundColor Green
        Write-Host "Successfully pushed to remote repository!" -ForegroundColor Green
        Write-Host "==========================================" -ForegroundColor Green
    } else {
        Write-Host ""
        Write-Host "==========================================" -ForegroundColor Red
        Write-Host "Push failed! Check the error above." -ForegroundColor Red
        Write-Host "==========================================" -ForegroundColor Red
        Write-Host ""
        Write-Host "Common issues:" -ForegroundColor Yellow
        Write-Host "  1. Authentication required (use GitHub CLI, SSH keys, or personal access token)" -ForegroundColor White
        Write-Host "  2. Repository doesn't exist or you don't have access" -ForegroundColor White
        Write-Host "  3. Network connection issues" -ForegroundColor White
    }
} else {
    Write-Host ""
    Write-Host "To push later, use:" -ForegroundColor Yellow
    Write-Host "  git push -u origin master" -ForegroundColor White
}

Read-Host "Press Enter to continue"


