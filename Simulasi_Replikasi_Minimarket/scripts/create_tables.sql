CREATE DATABASE IF NOT EXISTS minimarket_db;
USE minimarket_db;

DROP TABLE IF EXISTS transaksi_belanja;
DROP TABLE IF EXISTS antrian_pelanggan;

CREATE TABLE antrian_pelanggan (
    id_pelanggan INT AUTO_INCREMENT PRIMARY KEY,
    nama_pelanggan VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    waktu_bergabung TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transaksi_belanja (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    id_pelanggan INT,
    total_item INT NOT NULL,
    total_bayar DECIMAL(10,2) NOT NULL,
    status_pembayaran VARCHAR(50) DEFAULT 'SUKSES',
    waktu_transaksi TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
