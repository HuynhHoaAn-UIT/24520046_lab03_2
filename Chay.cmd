@echo off
setlocal EnableExtensions
cd /d "%~dp0"
set "PKG=vn.edu.uit.lab03_2_2"
set "SDK=%LOCALAPPDATA%\Android\Sdk"
if defined ANDROID_HOME set "SDK=%ANDROID_HOME%"
if defined ANDROID_SDK_ROOT set "SDK=%ANDROID_SDK_ROOT%"
if exist "%ProgramFiles%\Android\Android Studio\jbr\bin\javac.exe" set "JAVA_HOME=%ProgramFiles%\Android\Android Studio\jbr"
if not exist "%JAVA_HOME%\bin\javac.exe" (echo Can JDK 17+ hoac Android Studio. & goto fail)
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "ADB=%SDK%\platform-tools\adb.exe"
if not exist "%ADB%" (echo Thieu platform-tools tai "%SDK%". & goto fail)
set "BT="
for /f "delims=" %%i in ('dir /b /ad /o-n "%SDK%\build-tools" 2^>nul') do if not defined BT if exist "%SDK%\build-tools\%%i\d8.bat" if exist "%SDK%\build-tools\%%i\aapt2.exe" set "BT=%SDK%\build-tools\%%i"
set "PLATFORM="
for /f "delims=" %%i in ('dir /b /ad /o-n "%SDK%\platforms\android-??" 2^>nul') do if not defined PLATFORM if exist "%SDK%\platforms\%%i\android.jar" set "PLATFORM=%SDK%\platforms\%%i\android.jar"
if not defined BT (echo Can Android SDK Build-Tools. & goto fail)
if not defined PLATFORM (echo Can Android SDK Platform 35 hoac moi hon. & goto fail)
"%ADB%" -e get-state || (echo Hay bat mot may ao Android va doi khoi dong xong. & goto fail)
set "OUT=%TEMP%\Lab03_2_%RANDOM%_%RANDOM%"
mkdir "%OUT%\classes" || goto fail
mkdir "%OUT%\gen" || goto fail
echo [1/4] Tai nguyen Android
powershell.exe -NoProfile -Command "$xml=[xml](Get-Content -Raw -Encoding UTF8 'app\src\main\AndroidManifest.xml'); $xml.manifest.SetAttribute('package',$env:PKG+'.demo'); $xml.manifest.application.activity.SetAttribute('name','http://schemas.android.com/apk/res/android',$env:PKG+'.MainActivity') | Out-Null; $xml.Save($env:OUT+'\AndroidManifest.xml')" || goto fail
"%BT%\aapt2.exe" compile --dir app\src\main\res -o "%OUT%\res.zip" || goto fail
"%BT%\aapt2.exe" link -I "%PLATFORM%" --manifest "%OUT%\AndroidManifest.xml" --min-sdk-version 24 --target-sdk-version 34 --custom-package %PKG% --java "%OUT%\gen" -o "%OUT%\app.apk" "%OUT%\res.zip" || goto fail
echo [2/4] Java va DEX
javac -encoding UTF-8 -source 8 -target 8 -classpath "%PLATFORM%" -sourcepath "app\src\main\java;%OUT%\gen" -d "%OUT%\classes" "app\src\main\java\vn\edu\uit\lab03_2_2\MainActivity.java" || goto fail
jar cf "%OUT%\code.jar" -C "%OUT%\classes" . || goto fail
call "%BT%\d8.bat" --min-api 24 --lib "%PLATFORM%" --output "%OUT%" "%OUT%\code.jar" || goto fail
jar uf "%OUT%\app.apk" -C "%OUT%" classes.dex || goto fail
echo [3/4] Ky APK debug
set "KEY=%LOCALAPPDATA%\Lab03Demo.jks"
if not exist "%KEY%" (
    keytool -genkeypair -keystore "%KEY%" -storepass android -keypass android -alias lab03 -dname "CN=Lab03 Debug" -keyalg RSA -validity 10000 || goto fail
)
"%BT%\zipalign.exe" -f 4 "%OUT%\app.apk" "%OUT%\aligned.apk" || goto fail
call "%BT%\apksigner.bat" sign --ks "%KEY%" --ks-pass pass:android --out "%OUT%\demo.apk" "%OUT%\aligned.apk" || goto fail
echo [4/4] Cai va mo Bai 2
"%ADB%" -e install -r "%OUT%\demo.apk" || goto fail
"%ADB%" -e shell am start -W -n "%PKG%.demo/%PKG%.MainActivity" || goto fail
echo Da chay. APK: "%OUT%\demo.apk"
pause
exit /b 0
:fail
echo Chua chay duoc. Kiem tra loi phia tren.
pause
exit /b 1
