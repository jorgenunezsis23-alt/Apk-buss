# Script para generar APK de Cocha Buss
Write-Host "========================================" -ForegroundColor Green
Write-Host "   COCHA BUSS - Generador de APK" -ForegroundColor Green  
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "[1/3] Limpiando proyecto..." -ForegroundColor Yellow
flutter clean
Write-Host ""

Write-Host "[2/3] Obteniendo dependencias..." -ForegroundColor Yellow
flutter pub get
Write-Host ""

Write-Host "[3/3] Generando APKs..." -ForegroundColor Yellow
Write-Host ""

Write-Host "Generando APK de DEBUG..." -ForegroundColor Cyan
flutter build apk --debug
Write-Host "✅ APK Debug generado exitosamente!" -ForegroundColor Green
Write-Host ""

Write-Host "Generando APK de RELEASE..." -ForegroundColor Cyan
flutter build apk --release
Write-Host "✅ APK Release generado exitosamente!" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Green
Write-Host "          ¡APKs GENERADOS!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Ubicación: build\app\outputs\flutter-apk\" -ForegroundColor White
Write-Host ""
Write-Host "APK Debug:   app-debug.apk   (Para pruebas)" -ForegroundColor Cyan
Write-Host "APK Release: app-release.apk (Para distribución)" -ForegroundColor Cyan
Write-Host ""

# Abrir carpeta de los APKs
$apkPath = "build\app\outputs\flutter-apk\"
if (Test-Path $apkPath) {
    Write-Host "¿Deseas abrir la carpeta de los APKs? (s/n): " -ForegroundColor Yellow -NoNewline
    $response = Read-Host
    if ($response -eq 's' -or $response -eq 'S' -or $response -eq '') {
        Start-Process explorer.exe -ArgumentList $apkPath
    }
}

Write-Host ""
Write-Host "Presiona Enter para continuar..." -ForegroundColor Gray
Read-Host