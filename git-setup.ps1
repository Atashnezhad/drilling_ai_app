Write-Host "Setting up Git repository..." -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
try {
    $gitVersion = git --version
    Write-Host "Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "Git is not installed or not in PATH!" -ForegroundColor Red
    Write-Host "Please install Git from https://git-scm.com/" -ForegroundColor Yellow
    Read-Host "Press Enter to continue"
    exit 1
}

# Initialize git if needed
if (-not (Test-Path .git)) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "Git repository initialized!" -ForegroundColor Green
} else {
    Write-Host "Git repository already initialized." -ForegroundColor Green
}

# Configure git user if needed
Write-Host ""
Write-Host "Checking Git configuration..." -ForegroundColor Yellow
$userName = git config user.name
$userEmail = git config user.email

if ([string]::IsNullOrWhiteSpace($userName)) {
    Write-Host "Git user name is not configured." -ForegroundColor Yellow
    $newName = Read-Host "Enter your Git user name"
    if (-not [string]::IsNullOrWhiteSpace($newName)) {
        git config user.name $newName
        Write-Host "User name set to: $newName" -ForegroundColor Green
    }
}

if ([string]::IsNullOrWhiteSpace($userEmail)) {
    Write-Host "Git user email is not configured." -ForegroundColor Yellow
    $newEmail = Read-Host "Enter your Git user email"
    if (-not [string]::IsNullOrWhiteSpace($newEmail)) {
        git config user.email $newEmail
        Write-Host "User email set to: $newEmail" -ForegroundColor Green
    }
} else {
    Write-Host "Git user: $userName <$userEmail>" -ForegroundColor Green
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "Git setup complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Run .\git-push.ps1 to commit and push your code" -ForegroundColor White
Write-Host "  2. Or manually:" -ForegroundColor White
Write-Host "     git add ." -ForegroundColor Gray
Write-Host "     git commit -m 'Your commit message'" -ForegroundColor Gray
Write-Host "     git remote add origin <repository-url>" -ForegroundColor Gray
Write-Host "     git push -u origin master" -ForegroundColor Gray

Read-Host "Press Enter to continue"


