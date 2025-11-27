# Script kiểm tra dữ liệu database
$mysqlUser = "root"
$mysqlPassword = "" # Leave empty if no password
$databaseName = "recruitment_app"
$mysqlPath = "D:\Xampp\mysql\bin\mysql.exe"

Write-Host "Kiểm tra dữ liệu trong database $databaseName..." -ForegroundColor Yellow

try {
    Get-Content ".\check_data.sql" | & "$mysqlPath" -u $mysqlUser --password=$mysqlPassword $databaseName
    Write-Host "Kiểm tra hoàn tất!" -ForegroundColor Green
} catch {
    Write-Host "Lỗi khi kiểm tra: $($_.Exception.Message)" -ForegroundColor Red
}
