<?php
// ============================================================
// Utility: Clean Test Data
// Alamat: /clean_test_data.php
// WARNING: Ini akan menghapus SEMUA data booking dan penumpang!
// ============================================================
require_once __DIR__ . '/config/database.php';

// Cek parameter keamanan (opsional, agar tidak sengaja terhapus)
if (!isset($_GET['confirm']) || $_GET['confirm'] !== 'yes') {
    die("Peringatan: Script ini akan menghapus SEMUA data booking, booking_passengers, dan passengers.<br>
         Tambahkan parameter ?confirm=yes untuk melanjutkan. <br><br>
         Contoh: http://localhost/whoossh_api/clean_test_data.php?confirm=yes");
}

try {
    // 1. Hapus data dari booking_passengers terlebih dahulu (karena ada FK ke bookings)
    $conn->exec("DELETE FROM booking_passengers");
    $conn->exec("DBCC CHECKIDENT ('booking_passengers', RESEED, 0)");

    // 2. Hapus data dari bookings
    $conn->exec("DELETE FROM bookings");
    $conn->exec("DBCC CHECKIDENT ('bookings', RESEED, 0)");

    // 3. Hapus data dari passengers
    $conn->exec("DELETE FROM passengers");
    $conn->exec("DBCC CHECKIDENT ('passengers', RESEED, 0)");

    echo "<h3>Berhasil!</h3>";
    echo "Data hasil pengetesan telah dibersihkan:<br>";
    echo "- Tabel booking_passengers dikosongkan.<br>";
    echo "- Tabel bookings dikosongkan.<br>";
    echo "- Tabel passengers dikosongkan.<br>";
    echo "- Identity (ID) telah di-reset kembali ke 1.";

} catch (Exception $e) {
    echo "<h3>Gagal!</h3>";
    echo "Terjadi kesalahan saat membersihkan data: " . $e->getMessage();
}
