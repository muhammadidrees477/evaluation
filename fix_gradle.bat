@echo off
echo =========================================
echo Fixing Gradle Wrapper & Cache for Flutter
echo =========================================

:: Step 1: Delete corrupt Gradle wrapper jar
if exist ".\android\gradle\wrapper\gradle-wrapper.jar" (
    echo Deleting corrupt gradle-wrapper.jar...
    del /f /q ".\android\gradle\wrapper\gradle-wrapper.jar"
)

:: Step 2: Delete .gradle folder in project
if exist ".gradle" (
    echo Deleting project .gradle folder...
    rmdir /s /q ".gradle"
)

:: Step 3: Delete Gradle cache in user home
set GRADLE_CACHE=%USERPROFILE%\.gradle
if exist "%GRADLE_CACHE%" (
    echo Deleting Gradle cache in %GRADLE_CACHE% ...
    rmdir /s /q "%GRADLE_CACHE%"
)

:: Step 4: Flutter clean
echo Running flutter clean...
flutter clean

:: Step 5: Get Flutter packages
echo Running flutter pub get...
flutter pub get

:: Step 6: Rebuild project
echo Rebuilding project...
flutter run

echo =========================================
echo Gradle Wrapper fix completed!
echo =========================================
pause
