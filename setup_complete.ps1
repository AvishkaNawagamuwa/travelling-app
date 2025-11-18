# DiscoverLK Mobile App - Automated Setup Script
# Run this after creating Firebase project and getting API keys

Write-Host "🇱🇰 DiscoverLK Mobile App Setup" -ForegroundColor Magenta
Write-Host "=================================" -ForegroundColor Magenta
Write-Host ""

# Check if Flutter is installed
Write-Host "Checking Flutter installation..." -ForegroundColor Cyan
$flutterCheck = flutter --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Flutter is not installed. Please install Flutter first." -ForegroundColor Red
    Write-Host "Visit: https://flutter.dev/docs/get-started/install" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ Flutter is installed" -ForegroundColor Green

# Navigate to project directory
$projectPath = "d:\shapil project\mobile app"
Set-Location $projectPath

# Clean and get dependencies
Write-Host ""
Write-Host "📦 Installing dependencies..." -ForegroundColor Cyan
flutter clean
flutter pub get

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Dependencies installed" -ForegroundColor Green

# Check for Firebase configuration
Write-Host ""
Write-Host "🔥 Checking Firebase configuration..." -ForegroundColor Cyan

$androidGoogleServices = Test-Path "android\app\google-services.json"
$iosGoogleServices = Test-Path "ios\Runner\GoogleService-Info.plist"

if (-not $androidGoogleServices) {
    Write-Host "⚠️  google-services.json not found in android/app/" -ForegroundColor Yellow
    Write-Host "   Please download it from Firebase Console and place it there" -ForegroundColor Yellow
}
else {
    Write-Host "✅ Android Firebase config found" -ForegroundColor Green
}

if (-not $iosGoogleServices) {
    Write-Host "⚠️  GoogleService-Info.plist not found in ios/Runner/" -ForegroundColor Yellow
    Write-Host "   (Optional for iOS build)" -ForegroundColor Yellow
}
else {
    Write-Host "✅ iOS Firebase config found" -ForegroundColor Green
}

# Create .env file if not exists
Write-Host ""
Write-Host "📝 Setting up environment variables..." -ForegroundColor Cyan

if (-not (Test-Path ".env")) {
    $envContent = @"
# DiscoverLK Environment Variables
# Replace these with your actual keys

# Gemini AI (Get from: https://makersuite.google.com/app/apikey)
GEMINI_API_KEY=your_gemini_api_key_here

# Google Maps (Get from: https://console.cloud.google.com)
GOOGLE_MAPS_API_KEY=your_google_maps_api_key_here

# PayHere Payment Gateway (Get from: https://www.payhere.lk)
PAYHERE_MERCHANT_ID=your_payhere_merchant_id
PAYHERE_MERCHANT_SECRET=your_payhere_secret

# Environment
ENVIRONMENT=development
"@
    
    $envContent | Out-File -FilePath ".env" -Encoding UTF8
    Write-Host "✅ .env file created - Please update with your API keys" -ForegroundColor Green
}
else {
    Write-Host "✅ .env file exists" -ForegroundColor Green
}

# Create assets directories
Write-Host ""
Write-Host "📁 Creating assets directories..." -ForegroundColor Cyan

$assetDirs = @(
    "assets\images",
    "assets\icons",
    "assets\animations",
    "assets\fonts"
)

foreach ($dir in $assetDirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
}
Write-Host "✅ Assets directories created" -ForegroundColor Green

# Check for connected devices
Write-Host ""
Write-Host "📱 Checking for connected devices..." -ForegroundColor Cyan
$devices = flutter devices
Write-Host $devices

# Display next steps
Write-Host ""
Write-Host "🎉 SETUP COMPLETE!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 NEXT STEPS:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Update .env file with your API keys:" -ForegroundColor White
Write-Host "   - Get Gemini AI key from: https://makersuite.google.com/app/apikey" -ForegroundColor Gray
Write-Host "   - Get Google Maps key from: https://console.cloud.google.com" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Add Firebase config files if not done:" -ForegroundColor White
Write-Host "   - google-services.json → android/app/" -ForegroundColor Gray
Write-Host "   - GoogleService-Info.plist → ios/Runner/" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Update firebase_options.dart with your Firebase project values" -ForegroundColor White
Write-Host ""
Write-Host "4. Run the app:" -ForegroundColor White
Write-Host "   flutter run" -ForegroundColor Cyan
Write-Host ""
Write-Host "5. For detailed setup, see QUICK_START.md" -ForegroundColor White
Write-Host ""
Write-Host "🚀 Ready to build Sri Lanka's best travel app!" -ForegroundColor Magenta
Write-Host ""
