<?php
// ============================================================
// Booking: Update Booking Status (is_paid, is_cancelled, etc.)
// POST /booking/update_status.php
// Body: { "booking_code": "...", "is_paid": 1, ... }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();
$bookingCode = trim($input['booking_code'] ?? '');

if (empty($bookingCode)) {
    sendResponse(400, 'error', 'Booking code is required');
}

// Data to update (Map of column => value)
$dataToUpdate = [];

if (isset($input['is_paid'])) {
    $dataToUpdate['is_paid'] = (int)$input['is_paid'];
    // Jika dibayar, otomatis batalkan status 'cancelled'
    if ((int)$input['is_paid'] === 1) {
        $dataToUpdate['is_cancelled'] = 0;
    }
}

// Overwrite is_cancelled jika dikirim secara eksplisit
if (isset($input['is_cancelled'])) {
    $dataToUpdate['is_cancelled'] = (int)$input['is_cancelled'];
}

if (isset($input['is_used'])) {
    $dataToUpdate['is_used'] = (int)$input['is_used'];
}

if (isset($input['departure_date'])) {
    $dataToUpdate['departure_date'] = $input['departure_date'];
}

if (isset($input['departure_time'])) {
    $dataToUpdate['departure_time'] = $input['departure_time'];
}

if (isset($input['arrival_time'])) {
    $dataToUpdate['arrival_time'] = $input['arrival_time'];
}

if (isset($input['refund_amount'])) {
    $dataToUpdate['refund_amount'] = (int)$input['refund_amount'];
}

if (isset($input['bank_name'])) {
    $dataToUpdate['bank_name'] = $input['bank_name'];
}

if (isset($input['account_no'])) {
    $dataToUpdate['account_no'] = $input['account_no'];
}

if (isset($input['account_holder'])) {
    $dataToUpdate['account_holder'] = $input['account_holder'];
}

if (empty($dataToUpdate)) {
    sendResponse(400, 'error', 'No data provided to update');
}

$updates = [];
$params = [];

foreach ($dataToUpdate as $col => $val) {
    $updates[] = "$col = ?";
    $params[] = $val;
}

$sql = "UPDATE bookings SET " . implode(", ", $updates) . " WHERE booking_code = ?";
$params[] = $bookingCode;

try {
    $stmt = $conn->prepare($sql);
    $success = $stmt->execute($params);

    if ($success) {
        $rowCount = $stmt->rowCount();
        sendResponse(200, 'success', 'Booking updated successfully', ['rows_affected' => $rowCount]);
    } else {
        sendResponse(500, 'error', 'Failed to update booking');
    }
} catch (Exception $e) {
    sendResponse(500, 'error', 'Database error: ' . $e->getMessage());
}
