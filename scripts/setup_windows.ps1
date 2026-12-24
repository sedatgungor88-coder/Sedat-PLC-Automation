param(
    [string]$InstallDir = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"
$ProjectRoot = (Resolve-Path $InstallDir).Path
$DepsDir = Join-Path $ProjectRoot "deps"
$AgentDir = Join-Path $DepsDir "delta-plc-agent"
$PythonVenv = Join-Path $AgentDir ".venv\Scripts\python.exe"

Write-Host "Sedat PLC Automation - Windows kurulum baslangici"
Write-Host "Proje klasoru: $ProjectRoot"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git bulunamadi. Git for Windows kurup PowerShell'i yeniden acin."
}
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    throw "Python bulunamadi. Python 3.11 veya ustunu kurup PATH'e ekleyin."
}

New-Item -ItemType Directory -Force -Path $DepsDir | Out-Null

if (-not (Test-Path (Join-Path $AgentDir ".git"))) {
    if (Test-Path $AgentDir) {
        throw "$AgentDir klasoru var ancak Git deposu degil. Klasoru kontrol edin."
    }
    git clone https://github.com/ufukefekaya-tr/delta-plc-agent.git $AgentDir
} else {
    Write-Host "Delta PLC Agent zaten mevcut; otomatik guncelleme yapilmadi."
}

if (-not (Test-Path $PythonVenv)) {
    python -m venv (Join-Path $AgentDir ".venv")
}

& $PythonVenv -m pip install --upgrade pip
Push-Location $AgentDir
try {
    & $PythonVenv tools/install.py
    if ($LASTEXITCODE -ne 0) {
        throw "Delta PLC Agent kurulum araci hata kodu dondurdu: $LASTEXITCODE"
    }
}
finally {
    Pop-Location
}

Write-Host ""
Write-Host "Kurulum adimi tamamlandi."
Write-Host "MCP ornek ayari: config\mcp.example.json"
Write-Host "Not: ISPSoft kurulumu, model/firmware dogrulamasi ve MCP istemci ayari ayri yapilmalidir."
