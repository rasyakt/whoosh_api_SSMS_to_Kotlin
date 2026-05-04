<?php
// ============================================================
// Test Connection
// GET /test_connection.php
// ============================================================
require_once __DIR__ . '/config/database.php';

// If we reach here, the connection was successful
$stmt = $conn->query("SELECT DB_NAME() AS db_name");
$row = $stmt->fetch();

sendResponse(200, 'success', 'Koneksi berhasil!', [
    'database'    => $row['db_name'],
    'php_version' => PHP_VERSION,
    'server'      => 'SQL Server via PDO sqlsrv',
    'timestamp'   => date('Y-m-d H:i:s'),
]);
