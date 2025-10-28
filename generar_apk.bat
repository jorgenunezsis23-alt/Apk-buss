@echo off
echo ========================================
echo    COCHA BUSS - Generador de APK
echo ========================================
echo.

echo [1/3] Limpiando proyecto...
call flutter clean
echo.

echo [2/3] Obteniendo dependencias...
call flutter pub get
echo.

echo [3/3] Generando APKs...
echo.

echo Generando APK de DEBUG...
call flutter build apk --debug
echo ✅ APK Debug generado exitosamente!
echo.

echo Generando APK de RELEASE...
call flutter build apk --release
echo ✅ APK Release generado exitosamente!
echo.

echo ========================================
echo           ¡APKs GENERADOS!
echo ========================================
echo.
echo Ubicación: build\app\outputs\flutter-apk\
echo.
echo APK Debug:   app-debug.apk   (Para pruebas)
echo APK Release: app-release.apk (Para distribución)
echo.
echo Presiona cualquier tecla para continuar...
pause