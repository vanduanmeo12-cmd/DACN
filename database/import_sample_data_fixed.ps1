# Import Sample Data Script for PowerShell
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   IMPORT SAMPLE DATA FOR RECRUITMENT APP" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Get MySQL path
$mysqlPath = "C:\xampp\mysql\bin\mysql.exe"
if (-not (Test-Path $mysqlPath)) {
    $mysqlPath = "mysql"  # Try system PATH
}

Write-Host "[1/3] Checking MySQL connection..." -ForegroundColor Yellow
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
Write-Host "[2/3] Importing sample data..." -ForegroundColor Yellow

# Read the SQL file content
$sqlContent = Get-Content "sample_data.sql" -Raw

# Execute SQL using MySQL
try {
    $result = & $mysqlPath -u root -p recruitment_app -e $sqlContent 2>&1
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
Write-Host "[3/3] Verifying imported data..." -ForegroundColor Yellow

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
SELECT 'Notifications', COUNT(*) FROM notifications;
"@

& $mysqlPath -u root -p recruitment_app -e $verificationQuery

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "          IMPORT COMPLETED SUCCESSFULLY!" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "📊 Sample data includes:" -ForegroundColor Green
Write-Host "   • 5 Candidates with detailed profiles" -ForegroundColor White
Write-Host "   • 5 Employers with companies" -ForegroundColor White
Write-Host "   • 5 Job postings with full descriptions" -ForegroundColor White
Write-Host "   • 5 Applications with cover letters" -ForegroundColor White
Write-Host "   • 3 News articles about recruitment trends" -ForegroundColor White
Write-Host "   • 5 Notifications for candidates" -ForegroundColor White
Write-Host ""
Write-Host "🔐 Test accounts:" -ForegroundColor Green
Write-Host "   Candidates: tuan.nguyen@email.com, huong.tran@email.com, etc." -ForegroundColor White
Write-Host "   Employers: an.nguyen@techcorp.vn, binh.tran@fintech.com, etc." -ForegroundColor White
Write-Host "   Password: password" -ForegroundColor White
Write-Host ""
Write-Host "🚀 You can now test the app with real data!" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to exit"
