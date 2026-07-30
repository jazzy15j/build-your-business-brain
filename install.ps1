# Systemize Your Business with Claude
# Installation script — Windows PowerShell
# By Jasmine — JDesigns Strategist LLC

$REPO_URL = "https://raw.githubusercontent.com/jazzy15j/systemize-your-business/main"
$COMMANDS_DIR = ".claude\commands"

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "  Systemize Your Business with Claude" -ForegroundColor White
Write-Host "  by Jasmine — JDesigns Strategist LLC" -ForegroundColor Gray
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""
Write-Host "Installing workshop commands..." -ForegroundColor White
Write-Host ""

# Create the commands directory
New-Item -ItemType Directory -Force -Path $COMMANDS_DIR | Out-Null

# Download each command
$commands = @("start", "setup", "prompts", "test", "done", "update", "help")

foreach ($cmd in $commands) {
    Write-Host "  → Installing /system-$cmd..." -ForegroundColor Gray
    $url = "$REPO_URL/.claude/commands/system-$cmd.md"
    $dest = "$COMMANDS_DIR\system-$cmd.md"
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
}

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "  Installation complete!" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Next steps:" -ForegroundColor White
Write-Host ""
Write-Host "  1. Launch Claude Code:   claude" -ForegroundColor Yellow
Write-Host "  2. Start the workshop:   /system-start" -ForegroundColor Yellow
Write-Host ""
Write-Host "  The workshop takes about 30 minutes." -ForegroundColor Gray
Write-Host "  Your Business System will be ready when you're done." -ForegroundColor Gray
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""
