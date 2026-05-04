<?php
// ============================================================
// Auth: Login
// POST /auth/login.php
// Body: { "email", "password" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();
$email    = trim($input['email'] ?? '');
$password = $input['password'] ?? '';

if (empty($email) || empty($password)) {
    sendResponse(400, 'error', 'Email dan password tidak boleh kosong');
}

$stmt = $conn->prepare("SELECT id, name, email, phone, password FROM users WHERE email = ?");
$stmt->execute([$email]);
$user = $stmt->fetch();

if (!$user) {
    sendResponse(401, 'error', 'Akun tidak ditemukan. Silakan daftar terlebih dahulu.');
}

if (!password_verify($password, $user['password'])) {
    sendResponse(401, 'error', 'Password salah. Silakan coba lagi.');
}

sendResponse(200, 'success', 'Login berhasil', [
    'id'    => (int) $user['id'],
    'name'  => $user['name'],
    'email' => $user['email'],
    'phone' => $user['phone'],
]);
