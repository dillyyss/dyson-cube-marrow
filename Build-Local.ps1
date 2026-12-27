$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
$previousSdk = $env:MARROW_SDK
$previousPath = $env:Path
try {
    $env:MARROW_SDK = (Resolve-Path './build/tools317/unpacked').Path
    $env:Path = "$env:MARROW_SDK/bin;$PSScriptRoot/build/tools317/blood/bin;$previousPath"
    if ((marrow --version) -notmatch '^marrow 0\.3\.17\b' -or (blood --version) -notmatch '^blood 0\.0\.25\b') { throw 'Expected isolated Marrow 0.3.17 and Blood 0.0.25' }
    marrow test ./dyson_cube_marrow --all-errors
    if ($LASTEXITCODE) { throw 'Core tests failed' }
    & ./Test-Models.ps1
    marrow check ./dyson_cube_marrow --strict-wiring
    if ($LASTEXITCODE) { throw 'Wiring failed' }
    marrow fuse --compile ./dyson_cube_marrow --mc 26.4.1 --sdk $env:MARROW_SDK --release -o build/dyson-machines.clot
    if ($LASTEXITCODE) { throw 'Compile failed' }
    marrow inspect build/dyson-machines.clot --content
    if ($LASTEXITCODE) { throw 'Inspection failed' }
    # Verify all compiled modules made it into the local clot byte for byte.
    $binary = [Text.Encoding]::GetEncoding(28591)
    $clot = $binary.GetString([IO.File]::ReadAllBytes((Resolve-Path 'build/dyson-machines.clot')))
    foreach ($name in 'hologram.vert.bin','hologram.frag.bin','rail_beam.vert.bin','rail_beam.frag.bin','rail_electric.vert.bin','rail_electric.frag.bin') {

        $bytes = [IO.File]::ReadAllBytes((Resolve-Path "dyson_cube_marrow/assets/dysoncubeproject/data/$name"))
        if ($bytes.Length -gt 16384 -or [BitConverter]::ToUInt32($bytes,0) -ne 0x07230203 -or
            $clot.IndexOf($binary.GetString($bytes),[StringComparison]::Ordinal) -lt 0) {
            throw "Missing or invalid SPIR-V module $name"
        }
        Write-Output "verified $name"
    }
} finally {
    $env:Path = $previousPath
    $env:MARROW_SDK = $previousSdk
    Pop-Location
}
