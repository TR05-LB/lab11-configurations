param([string]$Wix = 'wix')

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$build = Join-Path $repo 'build/windows'
$dist = Join-Path $repo 'dist'
New-Item -ItemType Directory -Path $build, $dist -Force | Out-Null
$binary = Join-Path $build 'helloworld.exe'
$source = Join-Path $repo 'src/windows/helloworld.cpp'
$package = Join-Path $dist 'helloworld_Taha_Ramadan.msi'
$authoring = Join-Path $PSScriptRoot 'Package.wxs'
$readme = Join-Path $repo 'README.md'
$userGuide = Join-Path $repo 'docs/user_guide.txt'

Write-Host '> g++ -std=c++17 -Wall -Wextra -O2 -static src/windows/helloworld.cpp -o build/windows/helloworld.exe'
& g++ -std=c++17 -Wall -Wextra -O2 -static $source -o $binary
if ($LASTEXITCODE -ne 0) { throw "g++ failed with exit code $LASTEXITCODE." }

Write-Host '> wix --version'
& $Wix --version
if ($LASTEXITCODE -ne 0) { throw "WiX failed with exit code $LASTEXITCODE." }
Write-Host '> wix build -arch x64 -o dist/helloworld_Taha_Ramadan.msi packaging/windows/Package.wxs (with Binary, Readme and UserGuide paths)'
& $Wix build -arch x64 -o $package -d "Binary=$binary" -d "Readme=$readme" -d "UserGuide=$userGuide" $authoring
if ($LASTEXITCODE -ne 0) { throw "WiX build failed with exit code $LASTEXITCODE." }
Get-Item -LiteralPath $package | Select-Object Name, Length
