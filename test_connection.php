<?php
// ============================================================
// Test Connection
// GET /test_connection.php
// ============================================================
require_once __DIR__ . '/config/database.php';

// If we reach here, the connection was successful
$stmt = $conn->query("SELECT DATABASE() AS db_name");
$row = $stmt->fetch();

sendResponse(200, 'success', 'Koneksi database MySQL berhasil!', [
    'database'    => $row['db_name'],
    'php_version' => PHP_VERSION,
    'server'      => 'MySQL / MariaDB via PDO (XAMPP)',
    'timestamp'   => date('Y-m-d H:i:s'),
]);
