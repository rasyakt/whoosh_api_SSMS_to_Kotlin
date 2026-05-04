<?php
// ============================================================
// Promo: Get All Promos
// GET /promo/get_all.php
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendResponse(405, 'error', 'Method not allowed');
}

$stmt = $conn->query("SELECT * FROM promos WHERE is_active = 1 ORDER BY id");
$promos = $stmt->fetchAll();

$result = array_map(function ($p) {
    return [
        'id'           => (int) $p['id'],
        'title'        => $p['title'],
        'description'  => $p['description'],
        'discount'     => $p['discount'],
        'valid_until'  => $p['valid_until'],
        'code'         => $p['code'],
        'min_purchase' => $p['min_purchase'] ?? '',
    ];
}, $promos);

sendResponse(200, 'success', 'Data promo berhasil diambil', $result);
