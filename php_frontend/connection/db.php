<?php
// Local XAMPP defaults; on Render these come from environment variables
$servername = getenv('DB_HOST') ?: "localhost";
$username   = getenv('DB_USER') ?: "root";
$password   = getenv('DB_PASSWORD') ?: "";
$database   = getenv('DB_NAME') ?: "muqrin_study_hub";
$port       = (int)(getenv('DB_PORT') ?: 3306);

$conn = mysqli_init();
$flags = 0;
// Cloud MySQL hosts (Aiven, TiDB, ...) require an encrypted connection
if (getenv('DB_SSL') === 'True') {
    mysqli_ssl_set($conn, null, null, null, null, null);
    $flags = MYSQLI_CLIENT_SSL;
}

# Check connection
if (!@mysqli_real_connect($conn, $servername, $username, $password, $database, $port, null, $flags)) {
    die("Connection failed: " . mysqli_connect_error());
}
$conn->set_charset("utf8mb4");
?>
