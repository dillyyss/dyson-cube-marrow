$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
$previousSdk = $env:MARROW_SDK
$previousPath = $env:Path
try {
    $env:MARROW_SDK = (Resolve-Path './build/tools316/unpacked').Path
    $env:Path = "$env:MARROW_SDK/bin;$PSScriptRoot/build/tools316/blood/bin;$previousPath"
    if ((marrow --version) -notmatch '^marrow 0\.3\.16\b' -or (blood --version) -notmatch '^blood 0\.0\.24\b') { throw 'Expected isolated Marrow 0.3.16 and Blood 0.0.24' }
    marrow test ./dyson_cube_marrow --all-errors
    if ($LASTEXITCODE) { throw 'Core tests failed' }
    & ./Test-Models.ps1
    marrow check ./dyson_cube_marrow --strict-wiring
    if ($LASTEXITCODE) { throw 'Wiring failed' }
    marrow fuse --compile ./dyson_cube_marrow --mc 26.4.1 --sdk $env:MARROW_SDK --release -o build/dyson-machines.clot
    if ($LASTEXITCODE) { throw 'Compile failed' }
    marrow inspect build/dyson-machines.clot --content
    if ($LASTEXITCODE) { throw 'Inspection failed' }
} finally {
    $env:Path = $previousPath
    $env:MARROW_SDK = $previousSdk
    Pop-Location
}
