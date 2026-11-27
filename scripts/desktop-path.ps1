# Prints the LOCAL Desktop path (never the OneDrive one), creating it if missing.
$desk = Join-Path $env:USERPROFILE "Desktop"
if (-not (Test-Path $desk)) {
  New-Item -ItemType Directory -Force $desk | Out-Null
  Write-Output "CREATED $desk"
} else {
  Write-Output "EXISTS $desk"
}
