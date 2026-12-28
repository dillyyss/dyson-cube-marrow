$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
$source='dyson_cube_marrow'
$testRoot="build/model-tests/$source"
New-Item -Type Directory -Force $testRoot|Out-Null
Copy-Item "$source/*.blood" $testRoot -Force
$test="namespace dyson_cube_marrow`n"
$count=0
foreach($f in Get-ChildItem "$source/assets/dysoncubeproject/models/block" -Filter '*.json'){
    $raw=[IO.File]::ReadAllText($f.FullName)
    $model=$raw|ConvertFrom-Json
    if($f.BaseName -in 'em_railejector_controller','ray_receiver_controller'){
        $base=$f.BaseName.Replace('_controller','_base')
        if($model.parent -ne "dysoncubeproject:block/$base"){throw "Missing controller base for $base"}
        $state=Get-Content "$source/assets/dysoncubeproject/blockstates/$($f.Name)" -Raw
        if(!$state.Contains("dysoncubeproject:block/$($f.BaseName)")){throw "Invalid blockstate for $base"}
    }
    if(!$model.elements){continue}
    $faces=0
    foreach($el in $model.elements){$faces+=$el.faces.PSObject.Properties.Name.Count}
    $literal=$raw.Replace('\','\\').Replace('"','\"').Replace("`r",'').Replace("`n",' ')
    $test+='test "bake '+$f.BaseName+'" {'+"`n"
    $test+='    let .Some(b) = bake_part("'+$literal+'") else { assert false; return }'+"`n"
    $test+='    assert b.indices.len() == '+($faces*6)+'u64'+"`n"
    $test+='    assert b.verts.len() == '+($faces*128)+'u64'+"`n}`n"
    $count++
}
if($count -ne 6){throw 'Expected six source models'}
[IO.File]::WriteAllText("$pwd/$testRoot/model_test.blood",$test)
marrow test "./$testRoot" --all-errors
if($LASTEXITCODE){throw 'Model tests failed'}
