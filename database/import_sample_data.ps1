# ============================================
#    IMPORT SAMPLE DATA FOR RECRUITMENT APP
# ============================================

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   IMPORT SAMPLE DATA FOR RECRUITMENT APP" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Check if MySQL is running
Write-Host "[1/4] Checking MySQL connection..." -ForegroundColor Yellow
try {
    $mysqlVersion = mysql --version 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "MySQL not found"
    }
    Write-Host "✓ MySQL is available" -ForegroundColor Green
} catch {
    Write-Host "ERROR: MySQL is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install MySQL and add it to your PATH" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if database exists
Write-Host ""
Write-Host "[2/4] Checking database..." -ForegroundColor Yellow
try {
    mysql -u root -p -e "USE recruitment_app;" 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "Database not found"
    }
    Write-Host "✓ Database 'recruitment_app' exists" -ForegroundColor Green
} catch {
    Write-Host "Database 'recruitment_app' does not exist" -ForegroundColor Red
    Write-Host "Please run complete_schema.sql first" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Import sample data
Write-Host ""
Write-Host "[3/4] Importing sample data..." -ForegroundColor Yellow
try {
    mysql -u root -p recruitment_app -e "source sample_data.sql" 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "Import failed"
    }
    Write-Host "✓ Sample data imported successfully" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Failed to import sample data" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Verify data
Write-Host ""
Write-Host "[4/4] Verifying imported data..." -ForegroundColor Yellow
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

mysql -u root -p recruitment_app -e $verificationQuery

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
