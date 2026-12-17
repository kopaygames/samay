$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$ServerDir = Join-Path $Root "infrastructure\vanilla"
$Version = "26.4"
$ManifestUrl = "https://piston-meta.mojang.com/mc/game/version_manifest_v2.json"

Write-Host "== SAMAY setup for Windows ==" -ForegroundColor Cyan

$JavaCommand = Get-Command java -ErrorAction SilentlyContinue
if (-not $JavaCommand) {
    throw "Java не найдена. Установи 64-битную Java 25 JDK и открой PowerShell заново."
}

$JavaVersionText = (& java -version 2>&1 | Out-String)
if ($JavaVersionText -notmatch 'version "(d+)') {
    throw "Не удалось определить версию Java. Проверь команду java -version."
}
$JavaMajor = [int]$Matches[1]
if ($JavaMajor -lt 25) {
    throw "Для Minecraft $Version нужна Java 25 или новее. Сейчас обнаружена Java $JavaMajor."
}

New-Item -ItemType Directory -Force -Path $ServerDir | Out-Null

Write-Host "Получаю официальный манифест Mojang..."
$Manifest = Invoke-RestMethod -Uri $ManifestUrl
$VersionEntry = $Manifest.versions | Where-Object { $_.id -eq $Version } | Select-Object -First 1
if (-not $VersionEntry) {
    throw "Версия $Version не найдена в официальном манифесте Mojang."
}

$VersionInfo = Invoke-RestMethod -Uri $VersionEntry.url
$ServerUrl = $VersionInfo.downloads.server.url
if (-not $ServerUrl) {
    throw "В манифесте версии отсутствует ссылка на server.jar."
}

$ServerJar = Join-Path $ServerDir "server.jar"
Write-Host "Скачиваю Minecraft Java $Version server.jar..."
Invoke-WebRequest -Uri $ServerUrl -OutFile $ServerJar

$EulaPath = Join-Path $ServerDir "eula.txt"
if (-not (Test-Path $EulaPath)) {
    Set-Content -Path $EulaPath -Value "eula=false" -Encoding ASCII
}

$PropertiesPath = Join-Path $ServerDir "server.properties"
if (-not (Test-Path $PropertiesPath)) {
    @"
motd=SAMAY | Vanilla Test
server-port=25565
online-mode=true
max-players=10
view-distance=8
simulation-distance=6
difficulty=normal
gamemode=survival
force-gamemode=false
spawn-protection=16
enable-command-block=false
"@ | Set-Content -Path $PropertiesPath -Encoding ASCII
}

Write-Host ""
Write-Host "Готово! server.jar скачан:" -ForegroundColor Green
Write-Host $ServerJar
Write-Host ""
Write-Host "Прочитай Minecraft EULA и только если согласен, измени eula=false на eula=true:"
Write-Host $EulaPath
Write-Host ""
Write-Host "После этого запусти: .\scripts\run-vanilla.ps1"
