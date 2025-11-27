# Simple Import Script
Write-Host "Importing sample data..." -ForegroundColor Green

# Method 1: Using Get-Content and pipe
Get-Content "sample_data.sql" | & "C:\xampp\mysql\bin\mysql.exe" -u root -p recruitment_app

Write-Host "Import completed!" -ForegroundColor Green
Read-Host "Press Enter to exit"
