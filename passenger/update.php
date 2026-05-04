<?php
// ============================================================
// Passenger: Update Passenger
// POST /passenger/update.php
// Body: { "id", "name", "identity_no", "gender", "date_of_birth", ... }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();
$id = (int) ($input['id'] ?? 0);

if ($id <= 0) {
    sendResponse(400, 'error', 'ID tidak valid');
}

$sql = "UPDATE passengers SET 
    name = ?, identity_no = ?, gender = ?, date_of_birth = ?, 
    passenger_type = ?, discount_type = ?, country = ?, 
    document_type = ?, expiry_date = ?, whatsapp = ?, 
    email = ?, is_saved = ?
    WHERE id = ?";

$stmt = $conn->prepare($sql);
$stmt->execute([
    trim($input['name'] ?? ''),
    trim($input['identity_no'] ?? ''),
    trim($input['gender'] ?? ''),
    trim($input['date_of_birth'] ?? ''),
    trim($input['passenger_type'] ?? ''),
    trim($input['discount_type'] ?? 'none'),
    trim($input['country'] ?? 'Indonesia'),
    trim($input['document_type'] ?? 'ID Card'),
    trim($input['expiry_date'] ?? ''),
    trim($input['whatsapp'] ?? ''),
    trim($input['email'] ?? ''),
    ($input['is_saved'] ?? true) ? 1 : 0,
    $id
]);

sendResponse(200, 'success', 'Data penumpang berhasil diperbarui');
