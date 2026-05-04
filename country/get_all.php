<?php
// ============================================================
// Country: Get All Countries
// GET /country/get_all.php
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendResponse(405, 'error', 'Method not allowed');
}

$stmt = $conn->prepare("SELECT id, name, flag, code, is_priority FROM countries WHERE is_active = 1 ORDER BY name ASC");
$stmt->execute();
$countries = $stmt->fetchAll();

foreach ($countries as &$c) {
    $c['is_priority'] = (bool) $c['is_priority'];
}

sendResponse(200, 'success', 'Daftar negara ditemukan', $countries);
