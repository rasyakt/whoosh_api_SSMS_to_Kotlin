<?php
require 'config/database.php';
try {
    // Check if is_cancelled exists first to avoid double add
    $stmt = $conn->query("SELECT TOP 1 is_cancelled FROM bookings");
    $has_cancelled = true;
} catch (Exception $e) {
    $has_cancelled = false;
}

if (!$has_cancelled) {
    $conn->exec("ALTER TABLE bookings ADD is_cancelled BIT NOT NULL DEFAULT 0");
    echo "Added is_cancelled\n";
}

$cols = [
    'refund_amount' => 'INT DEFAULT 0',
    'bank_name' => 'NVARCHAR(100)',
    'account_no' => 'NVARCHAR(50)',
    'account_holder' => 'NVARCHAR(100)'
];

foreach ($cols as $col => $type) {
    try {
        $conn->query("SELECT TOP 1 $col FROM bookings");
    } catch (Exception $e) {
        $conn->exec("ALTER TABLE bookings ADD $col $type");
        echo "Added $col\n";
    }
}
echo "Done\n";
