# Simple Clear and Import Script
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   CLEAR AND IMPORT RECRUITMENT APP DATA" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Get MySQL path
$mysqlPath = "C:\xampp\mysql\bin\mysql.exe"
if (-not (Test-Path $mysqlPath)) {
    $mysqlPath = "mysql"
}

Write-Host "[1/4] Checking MySQL connection..." -ForegroundColor Yellow
try {
    & $mysqlPath --version 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "MySQL not found"
    }
    Write-Host "✓ MySQL is available" -ForegroundColor Green
} catch {
    Write-Host "ERROR: MySQL is not found" -ForegroundColor Red
    Write-Host "Please make sure XAMPP is installed and MySQL is running" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "[2/4] Clearing existing data..." -ForegroundColor Yellow

# Clear existing data
try {
    $clearContent = Get-Content "clear_all_data.sql" -Raw
    $result = & $mysqlPath -u root -p recruitment_app -e $clearContent 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Clear failed: $result"
    }
    Write-Host "✓ Existing data cleared successfully" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Failed to clear data" -ForegroundColor Red
    Write-Host "Error details: $result" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "[3/4] Importing sample data..." -ForegroundColor Yellow

# Import sample data
try {
    $sampleContent = Get-Content "sample_data.sql" -Raw
    $result = & $mysqlPath -u root -p recruitment_app -e $sampleContent 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Import failed: $result"
    }
    Write-Host "✓ Sample data imported successfully" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Failed to import sample data" -ForegroundColor Red
    Write-Host "Error details: $result" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "[4/4] Verifying imported data..." -ForegroundColor Yellow

# Verify data
$verificationQuery = @"
SELECT 'Users' as table_name, COUNT(*) as count FROM users
UNION ALL
SELECT 'Companies', COUNT(*) FROM companies
UNION ALL
SELECT 'Jobs', COUNT(*) FROM jobs
UNION ALL
SELECT 'Applications', COUNT(*) FROM applications
UNION ALL
SELECT 'Profiles', COUNT(*) FROM profiles
UNION ALL
SELECT 'News', COUNT(*) FROM news
UNION ALL
SELECT 'Notifications', COUNT(*) FROM notifications
UNION ALL
SELECT 'Categories', COUNT(*) FROM categories;
"@

& $mysqlPath -u root -p recruitment_app -e $verificationQuery

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "          IMPORT COMPLETED SUCCESSFULLY!" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "🔐 Test accounts:" -ForegroundColor Green
Write-Host "   Candidates: tuan.nguyen@email.com, huong.tran@email.com, etc." -ForegroundColor White
Write-Host "   Employers: an.nguyen@techcorp.vn, binh.tran@fintech.com, etc." -ForegroundColor White
Write-Host "   Password: password" -ForegroundColor White
Write-Host ""
Write-Host "🚀 You can now test the app with real data!" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to exit"
