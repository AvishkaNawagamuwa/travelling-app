# DiscoverLK Mobile App - Quick Start Script

Write-Host "🇱🇰 DiscoverLK Mobile App - Quick Start" -ForegroundColor Magenta
Write-Host "========================================" -ForegroundColor Magenta
Write-Host ""

# Check Flutter installation
Write-Host "Checking Flutter installation..." -ForegroundColor Cyan
try {
    $flutterVersion = flutter --version
    Write-Host "✅ Flutter is installed!" -ForegroundColor Green
} catch {
    Write-Host "❌ Flutter is not installed. Please install Flutter first:" -ForegroundColor Red
    Write-Host "   https://docs.flutter.dev/get-started/install/windows" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Installing dependencies..." -ForegroundColor Cyan
flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Dependencies installed successfully!" -ForegroundColor Green
} else {
    Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Magenta
Write-Host "✅ Project setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Configure Firebase:" -ForegroundColor White
Write-Host "   dart pub global activate flutterfire_cli" -ForegroundColor Gray
Write-Host "   flutterfire configure" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Add Gemini API key in:" -ForegroundColor White
Write-Host "   lib/features/ai/data/repositories/ai_repository.dart" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Add Google Maps API key in:" -ForegroundColor White
Write-Host "   android/app/src/main/AndroidManifest.xml" -ForegroundColor Gray
Write-Host "   ios/Runner/AppDelegate.swift" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Run the app:" -ForegroundColor White
Write-Host "   flutter run" -ForegroundColor Gray
Write-Host ""
Write-Host "📚 Read full documentation:" -ForegroundColor Yellow
Write-Host "   - README.md - Complete features" -ForegroundColor Gray
Write-Host "   - SETUP.md - Setup guide" -ForegroundColor Gray
Write-Host "   - ROADMAP.md - 12-week plan" -ForegroundColor Gray
Write-Host "   - PROJECT_COMPLETE.md - Everything you need to know" -ForegroundColor Gray
Write-Host ""
Write-Host "🚀 Good luck building Sri Lanka's best travel app!" -ForegroundColor Magenta
Write-Host ""
