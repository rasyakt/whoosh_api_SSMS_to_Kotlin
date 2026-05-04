<?php
// ============================================================
// Booking: Get Occupied Seats
// GET /booking/get_occupied_seats.php?origin=...&destination=...&date=...&time=...&carriage=...
// ============================================================
require_once __DIR__ . '/../config/database.php';

$origin      = $_GET['origin'] ?? '';
$destination = $_GET['destination'] ?? '';
$date        = $_GET['date'] ?? '';
$time        = $_GET['time'] ?? '';
$carriage    = (int)($_GET['carriage'] ?? 1);

if (empty($origin) || empty($destination) || empty($date) || empty($time)) {
    sendResponse(400, 'error', 'Parameter tidak lengkap');
}

try {
    // ── AUTO-CANCEL EXPIRED UNPAID TICKETS (15 Minutes) ──
    $timeout_ms = 900000; // 15 mins
    $threshold = (time() * 1000) - $timeout_ms;
    
    $cancelSql = "UPDATE bookings SET is_cancelled = 1 
                  WHERE is_paid = 0 AND is_cancelled = 0 AND booking_timestamp < ?";
    $conn->prepare($cancelSql)->execute([$threshold]);

    // Ambil kursi dari booking_passengers yang terhubung dengan bookings yang AKTIF (tidak dibatalkan)
    $sql = "SELECT bp.seat_number 
            FROM booking_passengers bp
            JOIN bookings b ON bp.booking_id = b.id
            WHERE b.origin_station = ? 
              AND b.destination_station = ? 
              AND b.departure_date = ? 
              AND b.departure_time = ? 
              AND b.selected_carriage = ?
              AND b.is_cancelled = 0";

    $stmt = $conn->prepare($sql);
    $stmt->execute([$origin, $destination, $date, $time, $carriage]);
    
    $seats = $stmt->fetchAll(PDO::FETCH_COLUMN);

    sendResponse(200, 'success', 'Daftar kursi terisi berhasil dimuat', [
        'occupied_seats' => $seats ?: []
    ]);

} catch (Exception $e) {
    sendResponse(500, 'error', 'Gagal memuat data kursi: ' . $e->getMessage());
}
