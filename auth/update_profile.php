<?php
// ============================================================
// Auth: Update Profile
// POST /auth/update_profile.php
// Body: { "user_id", "name", "email", "phone" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();
$userId = (int) ($input['user_id'] ?? 0);
$name   = trim($input['name'] ?? '');
$email  = trim($input['email'] ?? '');
$phone  = trim($input['phone'] ?? '');

if ($userId <= 0) {
    sendResponse(400, 'error', 'User ID tidak valid');
}
if (empty($name) || empty($email) || empty($phone)) {
    sendResponse(400, 'error', 'Semua field harus diisi');
}
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    sendResponse(400, 'error', 'Format email tidak valid');
}
if (strlen($phone) < 10) {
    sendResponse(400, 'error', 'Nomor HP minimal 10 digit');
}

// Check if email is taken by another user
$stmt = $conn->prepare("SELECT id FROM users WHERE email = ? AND id != ?");
$stmt->execute([$email, $userId]);
if ($stmt->fetch()) {
    sendResponse(409, 'error', 'Email sudah digunakan oleh pengguna lain');
}

// Update user
$stmt = $conn->prepare("UPDATE users SET name = ?, email = ?, phone = ?, updated_at = GETDATE() WHERE id = ?");
$stmt->execute([$name, $email, $phone, $userId]);

if ($stmt->rowCount() === 0) {
    sendResponse(404, 'error', 'User tidak ditemukan');
}

sendResponse(200, 'success', 'Profil berhasil diperbarui', [
    'id'    => $userId,
    'name'  => $name,
    'email' => $email,
    'phone' => $phone,
]);
