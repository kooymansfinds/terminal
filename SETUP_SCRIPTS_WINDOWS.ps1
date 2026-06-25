# Windows 11 Developer Setup Script
# Copy and paste this into PowerShell to automate some setup
# Run as Administrator!

# ============================================
# IMPORTANT: Run as Administrator!
# ============================================
# Right-click PowerShell -> "Run as Administrator"
# Then paste this script

Write-Host "🚀 Starting Windows 11 Developer Setup..." -ForegroundColor Green
Write-Host ""
Write-Host "This script will verify your installation" -ForegroundColor Yellow
Write-Host ""

# Check Git
Write-Host "Checking Git..." -ForegroundColor Cyan
try {
    $gitVersion = git --version
    Write-Host "✅ Git: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git not found. Install from: https://git-scm.com/download/win" -ForegroundColor Red
}

# Check Node.js
Write-Host ""
Write-Host "Checking Node.js..." -ForegroundColor Cyan
try {
    $nodeVersion = node --version
    $npmVersion = npm --version
    Write-Host "✅ Node.js: $nodeVersion" -ForegroundColor Green
    Write-Host "✅ npm: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js not found. Install from: https://nodejs.org/" -ForegroundColor Red
}

# Check Bun
Write-Host ""
Write-Host "Checking Bun..." -ForegroundColor Cyan
try {
    $bunVersion = bun --version
    Write-Host "✅ Bun: $bunVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Bun not found. Install from: https://bun.sh/" -ForegroundColor Red
    Write-Host "   Run: curl -fsSL https://bun.sh/install.ps1 | powershell" -ForegroundColor Yellow
}

# Check GitHub CLI
Write-Host ""
Write-Host "Checking GitHub CLI..." -ForegroundColor Cyan
try {
    $ghVersion = gh --version
    Write-Host "✅ GitHub CLI: $ghVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ GitHub CLI not found. Install from: https://github.com/cli/cli" -ForegroundColor Red
}

# Check VSCode
Write-Host ""
Write-Host "Checking VSCode..." -ForegroundColor Cyan
try {
    $codeVersion = code --version
    Write-Host "✅ VSCode installed" -ForegroundColor Green
} catch {
    Write-Host "❌ VSCode not found. Install from: https://code.visualstudio.com/" -ForegroundColor Red
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "Setup Check Complete!" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Cyan

# Check GitHub authentication
Write-Host ""
Write-Host "Checking GitHub authentication..." -ForegroundColor Cyan
try {
    $ghAuth = gh auth status 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ GitHub authenticated" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Not authenticated with GitHub. Run: gh auth login" -ForegroundColor Yellow
    }
} catch {
    Write-Host "❌ Could not check authentication" -ForegroundColor Red
}

Write-Host ""
Write-Host "Setup verification complete!" -ForegroundColor Green