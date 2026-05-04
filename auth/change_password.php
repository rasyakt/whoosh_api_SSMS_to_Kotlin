<?php
// ============================================================
// Auth: Change Password
// POST /auth/change_password.php
// Body: { "user_id", "old_password", "new_password" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();
$userId      = (int) ($input['user_id'] ?? 0);
$oldPassword = $input['old_password'] ?? '';
$newPassword = $input['new_password'] ?? '';

if ($userId <= 0) {
    sendResponse(400, 'error', 'User ID tidak valid');
}
if (empty($oldPassword) || empty($newPassword)) {
    sendResponse(400, 'error', 'Semua field harus diisi');
}
if (strlen($newPassword) < 6) {
    sendResponse(400, 'error', 'Password baru minimal 6 karakter');
}
if ($oldPassword === $newPassword) {
    sendResponse(400, 'error', 'Password baru harus berbeda dari password lama');
}

// Get current password
$stmt = $conn->prepare("SELECT password FROM users WHERE id = ?");
$stmt->execute([$userId]);
$user = $stmt->fetch();

if (!$user) {
    sendResponse(404, 'error', 'User tidak ditemukan');
}

if (!password_verify($oldPassword, $user['password'])) {
    sendResponse(401, 'error', 'Password lama salah');
}

// Update password
$hashedNew = password_hash($newPassword, PASSWORD_BCRYPT);
$stmt = $conn->prepare("UPDATE users SET password = ?, updated_at = GETDATE() WHERE id = ?");
$stmt->execute([$hashedNew, $userId]);

sendResponse(200, 'success', 'Password berhasil diubah');
