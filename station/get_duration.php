<?php
// ============================================================
// Station: Get Duration Between Stations
// GET /station/get_duration.php?from=Tegalluar&to=Halim
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendResponse(405, 'error', 'Method not allowed');
}

$from = trim($_GET['from'] ?? '');
$to   = trim($_GET['to'] ?? '');

if (empty($from) || empty($to)) {
    sendResponse(400, 'error', 'Stasiun asal dan tujuan harus diisi');
}

$sql = "SELECT sd.duration_minutes 
        FROM station_durations sd
        JOIN stations s1 ON sd.from_station_id = s1.id
        JOIN stations s2 ON sd.to_station_id = s2.id
        WHERE s1.name = ? AND s2.name = ?";

$stmt = $conn->prepare($sql);
$stmt->execute([$from, $to]);
$result = $stmt->fetch();

if (!$result) {
    sendResponse(404, 'error', 'Rute tidak ditemukan');
}

sendResponse(200, 'success', 'Durasi berhasil diambil', [
    'from'             => $from,
    'to'               => $to,
    'duration_minutes' => (int) $result['duration_minutes'],
]);
