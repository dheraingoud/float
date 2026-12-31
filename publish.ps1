# Publishes a version: .\publish.ps1 (small), .\publish.ps1 minor (new things, tells people) or .\publish.ps1 1.0.0
# The notes are what stands under "## Next" in CHANGELOG.md. GitHub does the rest, see .github/workflows/release.yml.
param([string]$Step = "patch")
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$source = Get-Content src/updates.blood -Raw
if ($source -notmatch 'VERSION: str = "(\d+)\.(\d+)\.(\d+)"') { throw "No version in src/updates.blood" }
$old = "$($Matches[1]).$($Matches[2]).$($Matches[3])"
$new = switch ($Step) {
    "patch" { "$($Matches[1]).$($Matches[2]).$([int]$Matches[3] + 1)" }
    "minor" { "$($Matches[1]).$([int]$Matches[2] + 1).0" }
    default { $Step }
}
if ($new -notmatch '^\d+\.\d+\.\d+$' -or [version]$new -le [version]$old) { throw "$new does not come after $old" }
if (git status --porcelain) { throw "Commit your changes first" }
if ((git branch --show-current) -ne "main") { throw "Publish from main" }
git fetch --quiet origin main
if ($LASTEXITCODE) { throw "GitHub did not answer" }
if (git rev-list "HEAD..origin/main") { throw "GitHub has commits that are not here yet" }
$log = Get-Content CHANGELOG.md -Raw
if ($log -notmatch '(?ms)^## Next\r?\n\s*^- ') { throw "Write what is new under '## Next' in CHANGELOG.md" }

function Set-Text($file, $from, $to) {
    $text = [IO.File]::ReadAllText("$PSScriptRoot/$file")
    if (-not $text.Contains($from)) { throw "$file does not say $from" }
    [IO.File]::WriteAllText("$PSScriptRoot/$file", $text.Replace($from, $to))
}
Set-Text src/updates.blood "VERSION: str = `"$old`"" "VERSION: str = `"$new`""
Set-Text package.blood "version: `"$old`"" "version: `"$new`""
Set-Text CHANGELOG.md "## Next" "## $new"

blood test
if (-not $LASTEXITCODE) { ./release.ps1 | Out-Host }
if ($LASTEXITCODE -or -not (Test-Path dist/SHA256SUMS.txt)) { git checkout -- src/updates.blood package.blood CHANGELOG.md; throw "Something failed, so nothing was published" }
git commit -am "Float $new" --quiet
git tag "v$new"
git push --atomic origin main "v$new"
if ($LASTEXITCODE) { throw "Float $new is committed and tagged here, but GitHub did not take it. Push again with: git push --atomic origin main v$new" }
"Float $new is on its way: https://github.com/dheraingoud/float/actions"
