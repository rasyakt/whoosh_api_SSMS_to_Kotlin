<?php
// ============================================================
// Booking: Add Infant Passenger to Existing Booking
// POST /booking/add_infant.php
// Body: { "booking_code", "name", "identity_no", "date_of_birth" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();

$bookingCode = trim($input['booking_code'] ?? '');
$name        = trim($input['name'] ?? '');
$identityNo  = trim($input['identity_no'] ?? '');
$dob         = trim($input['date_of_birth'] ?? '');

if (empty($bookingCode) || empty($name) || empty($identityNo)) {
    sendResponse(400, 'error', 'Data tidak lengkap');
}

// 1. Dapatkan info booking dari booking_code
$stmt = $conn->prepare("SELECT id, is_paid, is_cancelled, is_used FROM bookings WHERE booking_code = ?");
$stmt->execute([$bookingCode]);
$booking = $stmt->fetch();

if (!$booking) {
    sendResponse(404, 'error', 'Booking tidak ditemukan');
}

if ($booking['is_cancelled']) {
    sendResponse(400, 'error', 'Tidak dapat menambah infant pada tiket yang sudah dibatalkan');
}

if ($booking['is_used']) {
    sendResponse(400, 'error', 'Tidak dapat menambah infant pada tiket yang sudah digunakan');
}

if (!$booking['is_paid']) {
    sendResponse(400, 'error', 'Harap selesaikan pembayaran tiket utama terlebih dahulu');
}

$bookingId = $booking['id'];

// 2. Masukkan ke booking_passengers
// Infant tidak mendapatkan nomor kursi (seat_number = 'INFANT')
$sql = "INSERT INTO booking_passengers (booking_id, name, identity_no, passenger_type, seat_number) 
        VALUES (?, ?, ?, 'Infant', 'INFANT')";

$stmt = $conn->prepare($sql);
$success = $stmt->execute([$bookingId, $name, $identityNo]);

if ($success) {
    sendResponse(201, 'success', 'Infant berhasil ditambahkan ke tiket');
} else {
    sendResponse(500, 'error', 'Gagal menambahkan infant ke tiket');
}
