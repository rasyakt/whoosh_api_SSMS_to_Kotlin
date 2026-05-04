<?php
// ============================================================
// Passenger: Delete Passenger (or hide from saved list)
// POST /passenger/delete.php
// Body: { "id" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();
$id = (int) ($input['id'] ?? 0);

if ($id <= 0) {
    sendResponse(400, 'error', 'ID tidak valid');
}

// Hard delete atau soft delete dengan is_saved = 0
// Kita gunakan hard delete saja untuk manajemen data yang bersih
$stmt = $conn->prepare("DELETE FROM passengers WHERE id = ?");
$stmt->execute([$id]);

sendResponse(200, 'success', 'Penumpang berhasil dihapus');
