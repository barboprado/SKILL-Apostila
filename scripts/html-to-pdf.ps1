param(
  [Parameter(Mandatory)] [string]$Html,
  [Parameter(Mandatory)] [string]$Pdf
)
# Converts a self-contained HTML file to PDF using headless Chrome or Edge. No extra installs.
$candidates = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
)
$browser = $candidates | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
if (-not $browser) { Write-Output "NO_BROWSER"; exit 2 }

$in  = (Resolve-Path $Html).Path
$out = [System.IO.Path]::GetFullPath($Pdf)
$uri = ([System.Uri]$in).AbsoluteUri
$profileDir = Join-Path $env:TEMP ("apostila-pdf-" + [guid]::NewGuid())

& $browser --headless=new --disable-gpu --no-first-run --user-data-dir="$profileDir" `
  --no-pdf-header-footer --print-to-pdf="$out" $uri 2>$null | Out-Null
Start-Sleep -Milliseconds 500
Remove-Item -Recurse -Force $profileDir -ErrorAction SilentlyContinue

if (Test-Path $out) { Write-Output "OK $out" } else { Write-Output "FAILED"; exit 1 }
