<?php
require 'config/database.php';
$cols = ['gender', 'date_of_birth', 'discount_type', 'country', 'document_type', 'expiry_date', 'whatsapp', 'email'];
foreach ($cols as $col) {
    try {
        $stmt = $conn->query("SELECT TOP 1 $col FROM passengers");
        echo "Column $col exists.\n";
    } catch (Exception $e) {
        echo "Column $col DOES NOT exist.\n";
    }
}
