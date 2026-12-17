$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$ServerDir = Join-Path $Root "infrastructure\vanilla"
$ServerJar = Join-Path $ServerDir "server.jar"
$EulaPath = Join-Path $ServerDir "eula.txt"

if (-not (Test-Path $ServerJar)) {
    throw "Сначала выполни .\scripts\setup-windows.ps1"
}

if (-not (Test-Path $EulaPath) -or -not ((Get-Content $EulaPath -Raw) -match '(?m)^eula=true\s*$')) {
    throw "EULA не принята. Прочитай условия Minecraft EULA и только при согласии измени eula=false на eula=true в infrastructure\vanilla\eula.txt."
}

Push-Location $ServerDir
try {
    & java -Xms2G -Xmx4G -jar server.jar --nogui
    if ($LASTEXITCODE -ne 0) {
        throw "Minecraft server завершился с кодом $LASTEXITCODE."
    }
}
finally {
    Pop-Location
}
