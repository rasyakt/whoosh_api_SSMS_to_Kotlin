<?php
require 'config/database.php';
try {
    $stmt = $conn->query("SELECT TOP 5 booking_code, is_paid, is_cancelled, booking_timestamp FROM bookings ORDER BY id DESC");
    print_r($stmt->fetchAll());
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}
