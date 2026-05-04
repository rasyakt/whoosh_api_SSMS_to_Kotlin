<?php
// ============================================================
// Booking: Get Ticket By Code
// GET /booking/get_ticket_by_code.php?booking_code=WSH-XXXXX
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendResponse(405, 'error', 'Method not allowed');
}

$bookingCode = trim($_GET['booking_code'] ?? '');

if (empty($bookingCode)) {
    sendResponse(400, 'error', 'Booking code tidak boleh kosong');
}

$stmt = $conn->prepare("SELECT b.*, u.name AS user_name, u.email AS user_email 
                         FROM bookings b 
                         JOIN users u ON b.user_id = u.id 
                         WHERE b.booking_code = ?");
$stmt->execute([$bookingCode]);
$booking = $stmt->fetch();

if (!$booking) {
    sendResponse(404, 'error', 'Tiket tidak ditemukan');
}

// Ambil data penumpang untuk booking ini
$pStmt = $conn->prepare("SELECT name, identity_no, passenger_type, seat_number FROM booking_passengers WHERE booking_id = ?");
$pStmt->execute([$booking['id']]);
$passengers = $pStmt->fetchAll();

sendResponse(200, 'success', 'Tiket ditemukan', [
    'id'                  => (int) $booking['id'],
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
    'passengers'          => $passengers
]);
