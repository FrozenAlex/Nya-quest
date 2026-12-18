Param(
    [string] $qmodName = "Nya",
    [switch] $clean,
    [switch] $help,
    [switch] $release
)

if ($help) {
    Write-Output "Usage: ./buildQMOD.ps1 [name] [-Clean] [-Release]"
    exit 0
}

& "$PSScriptRoot/build.ps1" -Clean:$clean -Release:$release
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

New-Item -ItemType Directory -Force -Path mods | Out-Null
qpm2 qmod zip "mods/$qmodName" --skip_build
exit $LASTEXITCODE
