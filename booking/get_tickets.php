<?php
// ============================================================
// Booking: Get All User Tickets
// GET /booking/get_tickets.php?user_id=123
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendResponse(405, 'error', 'Method not allowed');
}

$userId = (int) ($_GET['user_id'] ?? 0);

if ($userId <= 0) {
    sendResponse(400, 'error', 'User ID tidak valid');
}

// ── LOGIKA PEMBATALAN OTOMATIS (15 MENIT) ─────────────────────
// 15 menit = 15 * 60 * 1000 = 900,000 milidetik
$timeout_ms = 900000;
$threshold = (time() * 1000) - $timeout_ms;

// Update status tiket yang belum bayar dan sudah lewat batas waktu menjadi dibatalkan
$cancelStmt = $conn->prepare("UPDATE bookings 
                               SET is_cancelled = 1 
                               WHERE user_id = ? 
                               AND is_paid = 0 
                               AND booking_timestamp < ? 
                               AND is_cancelled = 0");
$cancelStmt->execute([$userId, $threshold]);

// Ambil tiket yang tidak dibatalkan (atau bisa juga ambil semua dan filter di aplikasi)
// Untuk saat ini kita ambil yang is_cancelled = 0 agar hilang dari list Belum Bayar
$stmt = $conn->prepare("SELECT b.*, u.name AS user_name, u.email AS user_email 
                         FROM bookings b 
                         JOIN users u ON b.user_id = u.id 
                         WHERE b.user_id = ? 
                         ORDER BY b.booking_timestamp DESC");
$stmt->execute([$userId]);
$bookings = $stmt->fetchAll();

// Ambil data penumpang untuk semua tiket ini
$bookingIds = array_column($bookings, 'id');
$passengersByBookingId = [];

if (!empty($bookingIds)) {
    // Buat placeholder untuk IN clause
    $placeholders = implode(',', array_fill(0, count($bookingIds), '?'));
    $pStmt = $conn->prepare("SELECT booking_id, name, identity_no, passenger_type, seat_number FROM booking_passengers WHERE booking_id IN ($placeholders)");
    $pStmt->execute($bookingIds);
    $allPassengers = $pStmt->fetchAll();
    
    foreach ($allPassengers as $p) {
        $bId = $p['booking_id'];
        if (!isset($passengersByBookingId[$bId])) {
            $passengersByBookingId[$bId] = [];
        }
        // Hapus booking_id agar tidak ikut ke response akhir (opsional, tapi lebih bersih)
        unset($p['booking_id']);
        $passengersByBookingId[$bId][] = $p;
    }
}

$result = array_map(function ($booking) use ($passengersByBookingId) {
    $bId = (int) $booking['id'];
    return [
        'id'                  => $bId,
        'user_name'           => $booking['user_name'],
        'user_email'          => $booking['user_email'],
        'booking_code'        => $booking['booking_code'],
        'origin_station'      => $booking['origin_station'],
        'destination_station' => $booking['destination_station'],
        'departure_date'      => $booking['departure_date'],
        'departure_time'      => $booking['departure_time'],
        'arrival_time'        => $booking['arrival_time'],
        'duration'            => (int) $booking['duration'],
        'coach_class'         => $booking['coach_class'],
        'ticket_count'        => (int) $booking['ticket_count'],
        'price_per_ticket'    => (int) $booking['price_per_ticket'],
        'total_price'         => (int) $booking['total_price'],
        'selected_carriage'   => (int) $booking['selected_carriage'],
        'selected_seats'      => $booking['selected_seats'],
        'is_used'             => (int) $booking['is_used'],
        'is_paid'             => (int) ($booking['is_paid'] ?? 0),
        'is_cancelled'        => (int) ($booking['is_cancelled'] ?? 0),
        'refund_amount'       => (int) ($booking['refund_amount'] ?? 0),
        'bank_name'           => $booking['bank_name'] ?? '',
        'account_no'          => $booking['account_no'] ?? '',
        'account_holder'      => $booking['account_holder'] ?? '',
        'booking_timestamp'   => (float) $booking['booking_timestamp'],
        'passengers'          => $passengersByBookingId[$bId] ?? []
    ];
}, $bookings);

sendResponse(200, 'success', 'Daftar tiket berhasil diambil', $result);
