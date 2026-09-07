<?php
// ============================================================
// Database Configuration - MySQL via PDO (Default for XAMPP)
// ============================================================

header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

// Handle preflight
if (isset($_SERVER['REQUEST_METHOD']) && $_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Konfigurasi MySQL XAMPP
$host     = "127.0.0.1";
$database = "whoossh_db";
$username = "root";
$password = ""; // Default XAMPP adalah kosong

try {
    $conn = new PDO(
        "mysql:host=$host;dbname=$database;charset=utf8mb4",
        $username,
        $password,
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ]
    );
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'status'  => 'error',
        'message' => 'Koneksi database MySQL gagal: ' . $e->getMessage()
    ]);
    exit();
}

/**
 * Helper: Send JSON response
 */
function sendResponse(int $httpCode, string $status, string $message, $data = null): void
{
    http_response_code($httpCode);
    $response = [
        'status'  => $status,
        'message' => $message,
    ];
    if ($data !== null) {
        $response['data'] = $data;
    }
    echo json_encode($response, JSON_UNESCAPED_UNICODE);
    exit();
}

/**
 * Helper: Get JSON body from POST request
 */
function getJsonInput(): array
{
    $json = file_get_contents('php://input');
    $data = json_decode($json, true);
    return $data ?? [];
}
