@echo off
setlocal
set "GRADLE_VERSION=8.1.1"
set "GRADLE_DIR=.gradle-dist\gradle-%GRADLE_VERSION%"
if not exist "%GRADLE_DIR%\bin\gradle.bat" (
    if not exist ".gradle-dist" mkdir ".gradle-dist"
    echo Downloading Gradle %GRADLE_VERSION%...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '.gradle-dist\gradle.zip'"
    if errorlevel 1 (echo Gradle download failed. Check your internet connection.& exit /b 1)
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Force '.gradle-dist\gradle.zip' '.gradle-dist'"
    if errorlevel 1 exit /b 1
    del ".gradle-dist\gradle.zip"
)
call "%GRADLE_DIR%\bin\gradle.bat" --no-daemon clean build
if errorlevel 1 (echo BUILD FAILED. Copy the first compiler error from the output.& exit /b 1)
echo BUILD SUCCESSFUL. Your JAR is in build\libs\
endlocal
