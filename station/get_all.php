<?php
// ============================================================
// Station: Get All Stations
// GET /station/get_all.php
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendResponse(405, 'error', 'Method not allowed');
}

$stmt = $conn->query("SELECT id, name, code FROM stations ORDER BY id");
$stations = $stmt->fetchAll();

$result = array_map(function ($s) {
    return [
        'id'   => (int) $s['id'],
        'name' => $s['name'],
        'code' => $s['code'],
    ];
}, $stations);

sendResponse(200, 'success', 'Data stasiun berhasil diambil', $result);
