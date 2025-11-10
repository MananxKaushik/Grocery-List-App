@echo off
echo 🧪 Testing Grocery List App locally...
echo.

echo 📦 Building Flutter web app...
flutter build web

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Build failed! Please check the errors above.
    pause
    exit /b 1
)

echo ✅ Build completed successfully!
echo.

echo 🌐 Starting local web server...
echo Open your browser and go to: http://localhost:3000
echo Press Ctrl+C to stop the server
echo.

flutter run -d web-server --web-port 3000
