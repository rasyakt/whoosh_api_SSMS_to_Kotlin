<?php
$url = 'http://localhost/whoossh_api/booking/update_status.php';
$data = [
    'booking_code' => 'WSH-7872CA0N',
    'is_paid' => 1,
    'is_cancelled' => 0
];

$options = [
    'http' => [
        'header'  => "Content-type: application/json\r\n",
        'method'  => 'POST',
        'content' => json_encode($data)
    ]
];
$context  = stream_context_create($options);
$result = file_get_contents($url, false, $context);
echo $result;
