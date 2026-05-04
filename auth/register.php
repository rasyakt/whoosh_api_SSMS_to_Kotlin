<?php
// ============================================================
// Auth: Register User
// POST /auth/register.php
// Body: { "name", "email", "phone", "password" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();
$name     = trim($input['name'] ?? '');
$email    = trim($input['email'] ?? '');
$phone    = trim($input['phone'] ?? '');
$password = $input['password'] ?? '';

// Validation
if (empty($name) || empty($email) || empty($phone) || empty($password)) {
    sendResponse(400, 'error', 'Semua field harus diisi');
}
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    sendResponse(400, 'error', 'Format email tidak valid');
}
if (strlen($phone) < 10) {
    sendResponse(400, 'error', 'Nomor HP minimal 10 digit');
}
if (strlen($password) < 6) {
    sendResponse(400, 'error', 'Password minimal 6 karakter');
}

// Check duplicate email
$stmt = $conn->prepare("SELECT id FROM users WHERE email = ?");
$stmt->execute([$email]);
if ($stmt->fetch()) {
    sendResponse(409, 'error', 'Email sudah terdaftar');
}

// Hash password & insert with OUTPUT to get the new ID
$hashedPassword = password_hash($password, PASSWORD_BCRYPT);
$stmt = $conn->prepare("INSERT INTO users (name, email, phone, password) OUTPUT INSERTED.id VALUES (?, ?, ?, ?)");
$stmt->execute([$name, $email, $phone, $hashedPassword]);
$row = $stmt->fetch();
$userId = $row['id'];

sendResponse(201, 'success', 'Registrasi berhasil', [
    'id'    => (int) $userId,
    'name'  => $name,
    'email' => $email,
    'phone' => $phone,
]);
