# Builds the one file people download, dist\float.exe, and its checksum: .\release.ps1
# GitHub runs this for every version tag, see .github/workflows/release.yml.
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
Remove-Item dist -Recurse -Force -ErrorAction Ignore
New-Item -ItemType Directory dist | Out-Null

blood build float.main --opt z --lto full -o dist/float.exe
if ($LASTEXITCODE) { exit 1 }

Get-ChildItem dist -Exclude float.exe | Remove-Item
$sum = (Get-FileHash dist\float.exe -Algorithm SHA256).Hash.ToLower()
Set-Content dist\SHA256SUMS.txt "$sum  float.exe`n" -Encoding ascii -NoNewline
Get-ChildItem dist | Select-Object Name, Length
