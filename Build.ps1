[CmdletBinding()]
param([switch]$Deploy)
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'src'
$dist = Join-Path $PSScriptRoot 'dist'
$id = 'a6bf87cd-56cb-4ee1-8f47-8e10f7749362'
$manifest = 'BeliefFinder.modinfo'
[xml]$info = Get-Content -Raw -LiteralPath (Join-Path $src $manifest)
if ($info.Mod.id -ne $id) { throw 'Unexpected mod ID' }
$files = @($info.Mod.Files.File) + $manifest
function Assert-RegularPath($path) {
    $item = Get-Item -Force -LiteralPath $path
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Unexpected link $path" }
}
foreach ($name in $files) {
    if ($name -cnotmatch '^(BF_[A-Za-z]+\.(lua|xml)|BeliefFinder\.modinfo)$') { throw "Invalid filename $name" }
    $path = Join-Path $src $name
    Assert-RegularPath $path
    if ($name.EndsWith('.xml')) { $null = [xml](Get-Content -Raw -LiteralPath $path) }
}
if (!(Test-Path -LiteralPath $dist)) { $null = New-Item -ItemType Directory -Path $dist }
Assert-RegularPath $dist
$version = "0.$($info.Mod.version).0"
$archive = Join-Path $dist "BeliefFinder-$version.zip"
if (Test-Path -LiteralPath $archive) { Assert-RegularPath $archive }
Compress-Archive -LiteralPath ($files | ForEach-Object { Join-Path $src $_ }) -DestinationPath $archive -Force
Write-Output "Built $archive"
if (!$Deploy) { return }

$docs = [Environment]::GetFolderPath('MyDocuments')
if (!$docs) { throw 'Documents unavailable' }
$mods = Join-Path $docs "My Games\Sid Meier's Civilization VI\Mods"
Assert-RegularPath $mods
$target = Join-Path $mods 'Belief Finder'
if (!(Test-Path -LiteralPath $target)) { $null = New-Item -ItemType Directory -Path $target }
Assert-RegularPath $target
$existing = @(Get-ChildItem -Force -LiteralPath $target)
if ($existing.Count) {
    foreach ($item in $existing) {
        Assert-RegularPath $item.FullName
        if ($item.PSIsContainer -or $item.Name -notin $files -or $item.LinkType) { throw "Unexpected item $item" }
    }
    [xml]$old = Get-Content -Raw -LiteralPath (Join-Path $target $manifest)
    if ($old.Mod.id -ne $id) { throw 'Destination belongs to another mod' }
}
foreach ($name in $files) {
    $from = Join-Path $src $name
    $to = Join-Path $target $name
    Copy-Item -LiteralPath $from -Destination $to
    if ((Get-FileHash -LiteralPath $from).Hash -ne (Get-FileHash -LiteralPath $to).Hash) { throw "Verification failed for $name" }
}
Write-Output "Installed and verified $version in $target"
