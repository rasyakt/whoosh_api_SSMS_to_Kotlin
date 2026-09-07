<?php
// ============================================================
// Passenger: Add New Passenger
// POST /passenger/add.php
// Body: { "user_id", "name", "identity_no", "gender", "date_of_birth", 
//         "passenger_type", "discount_type", "country", "document_type", 
//         "expiry_date", "whatsapp", "email", "is_saved" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();

$userId         = (int) ($input['user_id'] ?? 0);
$name           = trim($input['name'] ?? '');
$identityNo     = trim($input['identity_no'] ?? '');
$gender         = trim($input['gender'] ?? '');
$dateOfBirth    = trim($input['date_of_birth'] ?? '');
$passengerType  = trim($input['passenger_type'] ?? '');
$discountType   = trim($input['discount_type'] ?? 'none');
$country        = trim($input['country'] ?? 'Indonesia');
$documentType   = trim($input['document_type'] ?? 'ID Card');
$expiryDate     = trim($input['expiry_date'] ?? '');
$whatsapp       = trim($input['whatsapp'] ?? '');
$email          = trim($input['email'] ?? '');
$isSaved        = ($input['is_saved'] ?? true) ? 1 : 0;

if ($userId <= 0 || empty($name) || empty($identityNo)) {
    sendResponse(400, 'error', 'Data tidak lengkap');
}

// 1. Check for duplicate identity_no for this user
$stmt = $conn->prepare("SELECT id FROM passengers WHERE user_id = ? AND identity_no = ?");
$stmt->execute([$userId, $identityNo]);
$existing = $stmt->fetch();

if ($existing) {
    // If exists, just return the existing ID instead of erroring or duplicating
    sendResponse(200, 'success', 'Penumpang sudah terdaftar', [
        'id' => (int) $existing['id'],
        'name' => $name,
        'is_duplicate' => true
    ]);
    exit;
}

// 2. Insert if not exists
$sql = "INSERT INTO passengers 
    (user_id, name, identity_no, gender, date_of_birth, passenger_type, 
     discount_type, country, document_type, expiry_date, whatsapp, email, is_saved)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

$stmt = $conn->prepare($sql);
$stmt->execute([
    $userId, $name, $identityNo, $gender, $dateOfBirth, $passengerType,
    $discountType, $country, $documentType, $expiryDate, $whatsapp, $email, $isSaved
]);

$newPassengerId = (int) $conn->lastInsertId();

sendResponse(201, 'success', 'Penumpang berhasil ditambahkan', [
    'id'   => $newPassengerId,
    'name' => $name
]);
