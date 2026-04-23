$ErrorActionPreference = "SilentlyContinue"

$port = 8080
$url = "http://localhost:$port/index.html"

function Open-GameUrl {
    param([string]$TargetUrl)
    Start-Process $TargetUrl | Out-Null
}

Write-Host "Запуск игры..."

if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "Найден Python. Запуск локального сервера на $url"
    Open-GameUrl -TargetUrl $url
    python -m http.server $port
    exit
}

if (Get-Command py -ErrorAction SilentlyContinue) {
    Write-Host "Найден py launcher. Запуск локального сервера на $url"
    Open-GameUrl -TargetUrl $url
    py -m http.server $port
    exit
}

Write-Host "Python не найден. Открываю index.html напрямую."
Start-Process ".\index.html" | Out-Null

