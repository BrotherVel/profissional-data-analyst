# Gera o PDF oficial do currículo a partir de curriculo/index.html
# Uso: na pasta do repositório, rode  .\gerar-pdf.ps1
# Requer Google Chrome ou Microsoft Edge instalado. Precisa de internet (fontes Inter e JetBrains Mono).

$ErrorActionPreference = "Stop"
$raiz = $PSScriptRoot
$html = Join-Path $raiz "curriculo\index.html"
$pdf  = Join-Path $raiz "Currículo - Lucas Rodrigues - Analista de Dados.pdf"

$navegadores = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
)
$exe = $navegadores | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $exe) { throw "Chrome ou Edge não encontrado." }

$url = "file:///" + ($html -replace "\\", "/")
& $exe --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 "--print-to-pdf=$pdf" $url | Out-Null
Start-Sleep -Seconds 2
Write-Host "PDF gerado: $pdf"

# Versão só com a página 1 (para portais que pedem currículo de 1 página). Requer: pip install pymupdf
$umaPagina = Join-Path $raiz "Currículo - Lucas Rodrigues - Analista de Dados (1 página).pdf"
python -c "import sys,pymupdf; d=pymupdf.open(sys.argv[1]); d.select([0]); d.save(sys.argv[2], garbage=4, deflate=True)" $pdf $umaPagina 2>$null
if ($LASTEXITCODE -eq 0) { Write-Host "PDF de 1 página gerado: $umaPagina" }
