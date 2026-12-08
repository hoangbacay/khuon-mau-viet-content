# Dong bo skill tu .agents/skills (ban goc, Codex + Antigravity doc)
# sang .claude/skills (Claude Code doc).
# Chay sau moi lan them / sua skill:  powershell -ExecutionPolicy Bypass -File scripts/sync-skills.ps1

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$src  = Join-Path $root '.agents/skills'
$dst  = Join-Path $root '.claude/skills'

if (-not (Test-Path $src)) { throw "Khong tim thay $src" }
New-Item -ItemType Directory -Force $dst | Out-Null

$names = @()
Get-ChildItem $src -Directory | ForEach-Object {
    $names += $_.Name
    $target = Join-Path $dst $_.Name
    if (Test-Path $target) { Remove-Item $target -Recurse -Force }
    Copy-Item $_.FullName $target -Recurse
    Write-Host "Da dong bo: $($_.Name)"
}

# Canh bao skill chi co trong .claude/skills (khong tu xoa)
Get-ChildItem $dst -Directory | Where-Object { $names -notcontains $_.Name } | ForEach-Object {
    Write-Warning "$($_.Name) chi co trong .claude/skills. Hay chuyen no vao .agents/skills neu muon giu."
}
