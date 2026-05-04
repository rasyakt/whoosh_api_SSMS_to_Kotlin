<?php
// ============================================================
// Booking: Create Booking
// POST /booking/create.php
// Body: { "user_id", "booking_code", "origin_station", "destination_station",
//         "departure_date", "departure_time", "arrival_time", "duration",
//         "coach_class", "ticket_count", "price_per_ticket", "total_price",
//         "selected_carriage", "selected_seats", "booking_timestamp" }
// ============================================================
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendResponse(405, 'error', 'Method not allowed');
}

$input = getJsonInput();

$userId             = (int) ($input['user_id'] ?? 0);
$bookingCode        = trim($input['booking_code'] ?? '');
$originStation      = trim($input['origin_station'] ?? '');
$destinationStation = trim($input['destination_station'] ?? '');
$departureDate      = trim($input['departure_date'] ?? '');
$departureTime      = trim($input['departure_time'] ?? '');
$arrivalTime        = trim($input['arrival_time'] ?? '');
$duration           = (int) ($input['duration'] ?? 0);
$coachClass         = trim($input['coach_class'] ?? '');
$ticketCount        = (int) ($input['ticket_count'] ?? 1);
$pricePerTicket     = (int) ($input['price_per_ticket'] ?? 0);
$totalPrice         = (int) ($input['total_price'] ?? 0);
$selectedCarriage   = (int) ($input['selected_carriage'] ?? 1);
$selectedSeats      = trim($input['selected_seats'] ?? '');
$bookingTimestamp   = (int) ($input['booking_timestamp'] ?? time() * 1000);

$isPaid             = (int) ($input['is_paid'] ?? 0);

// Validation
if ($userId <= 0) {
    sendResponse(400, 'error', 'User ID tidak valid');
}
if (empty($bookingCode) || empty($originStation) || empty($destinationStation)) {
    sendResponse(400, 'error', 'Data booking tidak lengkap');
}

// Check duplicate booking code
$stmt = $conn->prepare("SELECT id FROM bookings WHERE booking_code = ?");
$stmt->execute([$bookingCode]);
if ($stmt->fetch()) {
    sendResponse(409, 'error', 'Booking code sudah ada');
}

try {
    $conn->beginTransaction();

    $sql = "INSERT INTO bookings 
        (user_id, booking_code, origin_station, destination_station, departure_date, 
         departure_time, arrival_time, duration, coach_class, ticket_count, 
         price_per_ticket, total_price, selected_carriage, selected_seats, 
         is_used, is_paid, booking_timestamp) 
        OUTPUT INSERTED.id
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0, ?, ?)";

    $stmt = $conn->prepare($sql);
    $stmt->execute([
        $userId, $bookingCode, $originStation, $destinationStation, $departureDate,
        $departureTime, $arrivalTime, $duration, $coachClass, $ticketCount,
        $pricePerTicket, $totalPrice, $selectedCarriage, $selectedSeats,
        $isPaid, $bookingTimestamp
    ]);

    // Get inserted ID from OUTPUT clause
    $row = $stmt->fetch();
    $bookingId = (int) $row['id'];

    // Handle Passengers list if provided
    $passengers = $input['passengers'] ?? [];
    if (!empty($passengers) && is_array($passengers)) {
        $passengerSql = "INSERT INTO booking_passengers 
            (booking_id, passenger_id, name, identity_no, passenger_type, seat_number) 
            VALUES (?, ?, ?, ?, ?, ?)";
        $pStmt = $conn->prepare($passengerSql);
        
        foreach ($passengers as $p) {
            $pId         = isset($p['id']) ? (int) $p['id'] : null;
            $pName       = trim($p['name'] ?? '');
            $pIdentity   = trim($p['identity_no'] ?? '');
            $pType       = trim($p['passenger_type'] ?? 'Adult');
            $pSeat       = trim($p['seat_number'] ?? '');
            
            $pStmt->execute([$bookingId, $pId, $pName, $pIdentity, $pType, $pSeat]);
        }
    }

    $conn->commit();
} catch (Exception $e) {
    $conn->rollBack();
    sendResponse(500, 'error', 'Gagal membuat booking: ' . $e->getMessage());
}

sendResponse(201, 'success', 'Booking berhasil dibuat', [
    'id'              => $bookingId,
    'booking_code'    => $bookingCode,
    'origin_station'  => $originStation,
    'destination_station' => $destinationStation,
    'departure_date'  => $departureDate,
    'departure_time'  => $departureTime,
    'arrival_time'    => $arrivalTime,
    'duration'        => $duration,
    'coach_class'     => $coachClass,
    'ticket_count'    => $ticketCount,
    'price_per_ticket' => $pricePerTicket,
    'total_price'     => $totalPrice,
    'selected_carriage' => $selectedCarriage,
    'selected_seats'  => $selectedSeats,
    'is_used'         => 0,
    'is_paid'         => $isPaid,
    'is_cancelled'    => 0,
    'booking_timestamp' => $bookingTimestamp,
    'passengers'      => $passengers
]);
