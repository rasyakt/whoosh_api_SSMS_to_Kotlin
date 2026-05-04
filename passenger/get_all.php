<?php
// ============================================================
// Passenger: Get All Saved Passengers for a User
// GET /passenger/get_all.php?user_id=1
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendResponse(405, 'error', 'Method not allowed');
}

$userId = (int) ($_GET['user_id'] ?? 0);

if ($userId <= 0) {
    sendResponse(400, 'error', 'User ID tidak valid');
}

$stmt = $conn->prepare("SELECT * FROM passengers WHERE user_id = ? AND is_saved = 1 ORDER BY created_at DESC");
$stmt->execute([$userId]);
$passengers = $stmt->fetchAll();

// Map BIT to boolean
foreach ($passengers as &$p) {
    $p['is_saved'] = (bool) $p['is_saved'];
}

sendResponse(200, 'success', 'Daftar penumpang ditemukan', $passengers);
