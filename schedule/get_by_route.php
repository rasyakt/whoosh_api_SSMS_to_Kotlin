<?php
// ============================================================
// Schedule: Get Schedules By Route
// GET /schedule/get_by_route.php?from=Tegalluar&to=Halim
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

// 1. Get Duration
$durationStmt = $conn->prepare("SELECT duration_minutes FROM station_durations sd
                                JOIN stations s1 ON sd.from_station_id = s1.id
                                JOIN stations s2 ON sd.to_station_id = s2.id
                                WHERE s1.name = ? AND s2.name = ?");
$durationStmt->execute([$from, $to]);
$duration = (int) ($durationStmt->fetchColumn() ?: 45); // Default 45 mins if not found

// 2. Get Pricing Rules
$pricingStmt = $conn->prepare("SELECT coach_class, base_price FROM pricing_rules 
                               WHERE origin_station = ? AND destination_station = ? AND is_active = 1");
$pricingStmt->execute([$from, $to]);
$pricing = $pricingStmt->fetchAll(PDO::FETCH_KEY_PAIR);

$firstClassPrice = (int) ($pricing['First Class'] ?? 600000);
$businessClassPrice = (int) ($pricing['Bisnis'] ?? 450000);
$economyClassPrice = (int) ($pricing['Ekonomi'] ?? 250000);

// 3. Get Schedules
$sql = "SELECT s.id, s.train_code, s.departure_time 
        FROM schedules s
        JOIN stations st1 ON s.origin_station_id = st1.id
        JOIN stations st2 ON s.destination_station_id = st2.id
        WHERE st1.name = ? AND st2.name = ? AND s.is_active = 1
        ORDER BY s.departure_time ASC";

$stmt = $conn->prepare($sql);
$stmt->execute([$from, $to]);
$schedules = $stmt->fetchAll();

function addMinutes($time, $minutes) {
    $t = explode(':', $time);
    $total = $t[0] * 60 + $t[1] + $minutes;
    return sprintf("%02d:%02d", floor($total / 60) % 24, $total % 60);
}

$result = array_map(function ($s) use ($from, $to, $duration, $firstClassPrice, $businessClassPrice, $economyClassPrice) {
    return [
        'id'                    => (int) $s['id'],
        'train_code'            => $s['train_code'],
        'origin_station'        => $from,
        'destination_station'   => $to,
        'departure_time'        => $s['departure_time'],
        'arrival_time'          => addMinutes($s['departure_time'], $duration),
        'duration'              => $duration,
        'first_class_price'     => $firstClassPrice,
        'business_class_price'  => $businessClassPrice,
        'economy_class_price'   => $economyClassPrice
    ];
}, $schedules);

sendResponse(200, 'success', 'Jadwal berhasil diambil', $result);
