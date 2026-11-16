[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('3.2', '3.4')]
    [string]$RubyAbi,

    [Parameter(Mandatory = $true)]
    [string]$OutputRoot,

    [ValidateSet('Release', 'RelWithDebInfo')]
    [string]$Configuration = 'Release'
)

$ErrorActionPreference = 'Stop'

function Invoke-Checked {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Command,

        [Parameter(ValueFromRemainingArguments = $true)]
        [string[]]$Arguments
    )

    & $Command @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "$Command failed with exit code $LASTEXITCODE"
    }
}

$repositoryRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
$nativeRoot = Join-Path $repositoryRoot 'indoor3d\native'
$buildRoot = Join-Path $nativeRoot "build\ci-ruby$RubyAbi"
$binaryRoot = Join-Path $buildRoot 'output'
$stageRoot = [IO.Path]::GetFullPath($OutputRoot)

$configureArguments = @(
    '-S', $nativeRoot,
    '-B', $buildRoot,
    '-A', 'x64',
    "-DINDOOR_GML_RUBY_ABI=$RubyAbi",
    "-DINDOOR_GML_NATIVE_OUTPUT_ROOT=$binaryRoot",
    '-DBUILD_TESTING=ON'
)
Invoke-Checked -Command 'cmake' -Arguments $configureArguments

Invoke-Checked -Command 'cmake' -Arguments @(
    '--build', $buildRoot, '--config', $Configuration, '--parallel'
)
Invoke-Checked -Command 'ctest' -Arguments @(
    '--test-dir', $buildRoot, '-C', $Configuration, '--output-on-failure'
)

$destinations = @{
    (Join-Path $binaryRoot 'core\indoor_gml_native.so') =
        (Join-Path $stageRoot 'indoor3d\native\core\indoor_gml_native.so')
    (Join-Path $binaryRoot 'validity\indoor_gml_validity_native.so') =
        (Join-Path $stageRoot 'indoor3d\native\validity\indoor_gml_validity_native.so')
}

foreach ($entry in $destinations.GetEnumerator()) {
    if (-not (Test-Path -LiteralPath $entry.Key -PathType Leaf)) {
        throw "Expected native binary was not built: $($entry.Key)"
    }

    $destinationDirectory = Split-Path -Parent $entry.Value
    New-Item -ItemType Directory -Force -Path $destinationDirectory | Out-Null
    Copy-Item -LiteralPath $entry.Key -Destination $entry.Value -Force
}

Write-Output "Staged IndoorGML native binaries for Ruby $RubyAbi in $stageRoot"
