Write-Host "========== MENYIAPKAN KONTAINER KASIR ==========" -ForegroundColor Cyan
docker-compose up -d

Write-Host "Menunggu database kasir-utama siap..." -ForegroundColor Yellow
Start-Sleep -Seconds 15

Write-Host "========== KONFIGURASI KASIR UTAMA (MASTER) ==========" -ForegroundColor Cyan
docker exec kasir-utama mysql -u root -prootpass -e "ALTER USER 'root'@'%' IDENTIFIED WITH mysql_native_password BY 'prootpass'; CREATE USER 'repl_kasir'@'%' IDENTIFIED WITH mysql_native_password BY 'repl_pass'; GRANT REPLICATION SLAVE ON *.* TO 'repl_kasir'@'%'; FLUSH PRIVILEGES;"

$masterStatus = docker exec kasir-utama mysql -u root -prootpass -e "SHOW MASTER STATUS\G"
$logFile = ""
$logPos = ""

foreach ($line in $masterStatus) {
    if ($line -match "File:\s+(.+)") { $logFile = $Matches[1].Trim() }
    if ($line -match "Position:\s+(.+)") { $logPos = $Matches[1].Trim() }
}

Write-Host "Master Log File: $logFile" -ForegroundColor Green
Write-Host "Master Log Position: $logPos" -ForegroundColor Green

Write-Host "========== KONFIGURASI KASIR TAMBAHAN 1 (SLAVE 1) ==========" -ForegroundColor Cyan
$cmdSlave1 = "STOP SLAVE; CHANGE MASTER TO MASTER_HOST='kasir-utama', MASTER_USER='repl_kasir', MASTER_PASSWORD='repl_pass', MASTER_LOG_FILE='$logFile', MASTER_LOG_POS=$logPos; START SLAVE;"
docker exec kasir-tambahan1 mysql -u root -prootpass -e $cmdSlave1

Write-Host "========== KONFIGURASI KASIR TAMBAHAN 2 (SLAVE 2) ==========" -ForegroundColor Cyan
$cmdSlave2 = "STOP SLAVE; CHANGE MASTER TO MASTER_HOST='kasir-utama', MASTER_USER='repl_kasir', MASTER_PASSWORD='repl_pass', MASTER_LOG_FILE='$logFile', MASTER_LOG_POS=$logPos; START SLAVE;"
docker exec kasir-tambahan2 mysql -u root -prootpass -e $cmdSlave2

Write-Host "========== MEMBUAT TABEL DATABASES ==========" -ForegroundColor Cyan
Get-Content scripts/create_tables.sql | docker exec -i kasir-utama mysql -u root -prootpass

Write-Host "Setup Selesai! Semua kasir siap beroperasi." -ForegroundColor Green