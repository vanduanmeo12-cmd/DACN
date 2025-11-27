@echo off
echo ============================================
echo    IMPORT SAMPLE DATA FOR RECRUITMENT APP
echo ============================================
echo.

REM Check if MySQL is running
echo [1/4] Checking MySQL connection...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL is not installed or not in PATH
    echo Please install MySQL and add it to your PATH
    pause
    exit /b 1
)
echo ✓ MySQL is available

REM Check if database exists
echo.
echo [2/4] Checking database...
mysql -u root -p -e "USE recruitment_app;" >nul 2>&1
if %errorlevel% neq 0 (
    echo Database 'recruitment_app' does not exist
    echo Please run complete_schema.sql first
    pause
    exit /b 1
)
echo ✓ Database 'recruitment_app' exists

REM Import sample data
echo.
echo [3/4] Importing sample data...
mysql -u root -p recruitment_app < sample_data.sql
if %errorlevel% neq 0 (
    echo ERROR: Failed to import sample data
    pause
    exit /b 1
)
echo ✓ Sample data imported successfully

REM Verify data
echo.
echo [4/4] Verifying imported data...
mysql -u root -p recruitment_app -e "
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
"

echo.
echo ============================================
echo           IMPORT COMPLETED SUCCESSFULLY!
echo ============================================
echo.
echo 📊 Sample data includes:
echo    • 5 Candidates with detailed profiles
echo    • 5 Employers with companies
echo    • 5 Job postings with full descriptions
echo    • 5 Applications with cover letters
echo    • 3 News articles about recruitment trends
echo    • 5 Notifications for candidates
echo.
echo 🔐 Test accounts:
echo    Candidates: tuan.nguyen@email.com, huong.tran@email.com, etc.
echo    Employers: an.nguyen@techcorp.vn, binh.tran@fintech.com, etc.
echo    Password: password
echo.
echo 🚀 You can now test the app with real data!
echo.
pause
