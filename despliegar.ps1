$archivoOrigen = Join-Path $PSScriptRoot 'origen\index.php'
$archivoDestino = Join-Path $PSScriptRoot 'pruebas\index.php'

$phpDir = Get-ChildItem 'C:\laragon\bin\php' -Directory |
    Where-Object { $_.Name -match 'php-' } |
    Sort-Object Name -Descending |
    Select-Object -First 1

$phpExe = Join-Path $phpDir.FullName 'php.exe'

if (-not (Test-Path $phpExe)) {
    throw "No se encontró PHP en Laragon."
}

$phpLintOutput = & $phpExe -l $archivoOrigen 2>&1

if ($LASTEXITCODE -eq 0) {
    Copy-Item $archivoOrigen $archivoDestino -Force -ErrorAction Stop
    Write-Host "Version publicada"
} else {
    $phpLintOutput | ForEach-Object { Write-Host $_ }
    Write-Host "Hay un error de sintaxis. No se publico el cambio."
}