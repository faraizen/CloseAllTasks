<#
.SYNOPSIS
    Menutup semua aplikasi yang sedang berjalan secara paksa.
.DESCRIPTION
    Script ini akan menutup semua proses aplikasi kecuali Windows Explorer (explorer.exe).
    PERINGATAN: Semua pekerjaan yang belum tersimpan akan HILANG.
.NOTES
    Author: Your Name
    GitHub: https://github.com/your-username/your-repo
#>

Write-Host "========================================" -ForegroundColor Yellow
Write-Host "  Menutup SEMUA aplikasi..." -ForegroundColor Yellow
Write-Host "  PERINGATAN: Pekerjaan tidak tersimpan akan HILANG!" -ForegroundColor Red
Write-Host "========================================" -ForegroundColor Yellow

# Berikan jeda 3 detik untuk membatalkan dengan Ctrl+C
Write-Host "Membatalkan? Tekan CTRL+C..." -ForegroundColor Gray
Start-Sleep -Seconds 3

# Dapatkan semua proses, kecuali 'explorer', lalu hentikan secara paksa
# -ErrorAction SilentlyContinue digunakan untuk menyembunyikan error akses ditolak
Get-Process | Where-Object { $_.ProcessName -ne "explorer" } | Stop-Process -Force -ErrorAction SilentlyContinue

Write-Host "Selesai. Semua aplikasi telah ditutup." -ForegroundColor Green
