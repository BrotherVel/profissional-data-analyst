# Gera as duas versões do currículo a partir de curriculo/index.html
#   - Digital   (links clicáveis + página de portfólio)  -> para enviar por plataformas e e-mail
#   - Impressão (1 página, sem links, endereços por extenso) -> para imprimir
# Uso: na pasta do repositório, rode  .\gerar-pdf.ps1
# Requer Google Chrome ou Microsoft Edge. Precisa de internet (fonte Inter).

$ErrorActionPreference = "Stop"
$raiz = $PSScriptRoot
$html = Join-Path $raiz "curriculo\index.html"

$navegadores = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
)
$exe = $navegadores | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $exe) { throw "Chrome ou Edge não encontrado." }

$url = "file:///" + ($html -replace "\\", "/")
$versoes = @(
  @{ Arquivo = "Currículo - Lucas Rodrigues - Analista de Dados (Digital).pdf";   Url = $url },
  @{ Arquivo = "Currículo - Lucas Rodrigues - Analista de Dados (Impressão).pdf"; Url = "$url`?versao=impressao" }
)

foreach ($v in $versoes) {
  $pdf = Join-Path $raiz $v.Arquivo
  $argumentos = "--headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 `"--print-to-pdf=$pdf`" `"$($v.Url)`""
  Start-Process -FilePath $exe -ArgumentList $argumentos -Wait -WindowStyle Hidden
  Write-Host "Gerado: $($v.Arquivo)"
}
