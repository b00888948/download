$repoUrl = "https://github.com/benjaminamien/notifandroid.git"
$destination = "D:\notifandroid"

Write-Host "Mengunduh repository..."
Write-Host "Tujuan: $destination"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git belum terinstall." -ForegroundColor Red
    exit 1
}

git clone $repoUrl $destination

if ($LASTEXITCODE -eq 0) {
    Write-Host "Repository berhasil diunduh ke $destination" -ForegroundColor Green
} else {
    Write-Host "Gagal mengunduh repository." -ForegroundColor Red
}
