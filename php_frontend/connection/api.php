<?php
function call_django($endpoint, $data){
    // Local default; on Render set DJANGO_API_URL to the Django service URL
    $base = rtrim(getenv('DJANGO_API_URL') ?: 'http://127.0.0.1:8000', '/');
    $ch= curl_init($base.'/api/'.$endpoint.'/');
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_HTTPHEADER, ['Content-Type: application/json']);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_TIMEOUT, 60); // Render free services can take ~50s to wake up
    $response= curl_exec($ch);
    curl_close($ch);
    return json_decode($response, true);
}
