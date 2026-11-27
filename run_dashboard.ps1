# GridBalance Streamlit Dashboard Launcher
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host "  GridBalance: Renewable Microgrid Load Dispatch" -ForegroundColor Green
Write-Host "  Starting Streamlit Interactive Research Dashboard..." -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host ""

Set-Location $PSScriptRoot

$pythonCmd = (Get-Command python -ErrorAction SilentlyContinue).Source
if (-not $pythonCmd) {
    Write-Host "[ERROR] Python was not found in your PATH." -ForegroundColor Red
    pause
    exit 1
}

Write-Host "Python located at: $pythonCmd" -ForegroundColor Gray
Write-Host "Launching Streamlit at http://localhost:8501 ..." -ForegroundColor Yellow
Write-Host "(Keep this window open while using the dashboard)`n" -ForegroundColor DarkGray

python -m streamlit run dashboard/app.py --server.port 8501 --server.address 0.0.0.0 --server.headless false
