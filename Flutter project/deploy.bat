@echo off
echo 🚀 Deploying Grocery List App to Netlify...
echo.

echo 📦 Building Flutter web app...
flutter build web --release

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Build failed! Please check the errors above.
    pause
    exit /b 1
)

echo ✅ Build completed successfully!
echo.

echo 🌐 Deploying to Netlify...
netlify deploy --prod --dir=build/web

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Deployment failed! Make sure you have:
    echo   1. Netlify CLI installed: npm install -g netlify-cli
    echo   2. Logged in to Netlify: netlify login
    echo   3. Site initialized: netlify init
    pause
    exit /b 1
)

echo.
echo 🎉 Deployment completed successfully!
echo Your app is now live on Netlify!
echo.
pause
