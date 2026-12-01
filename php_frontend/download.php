<?php
session_start();
if (!isset($_SESSION['user_id'])){
    header('Location: login.php');
    exit;
}
require 'connection/db.php';

// path to the media folder
$media_folder = __DIR__ . '/uploads/'; 

$product_id = (int)$_GET['id'];
$buyer_id= $_SESSION['user_id'];
// Check that the user bought this product
$sql= "SELECT id FROM market_order WHERE buyer_id = $buyer_id AND product_id = $product_id";
$result = mysqli_query($conn, $sql);
if(mysqli_num_rows($result) ==0){
    echo "You have not purchased this product.";
    exit;
}
//get the file path 
$sql="SELECT file FROM market_product WHERE id = $product_id";
$product = mysqli_fetch_assoc(mysqli_query($conn, $sql));
if(($product['file']=='')){
    echo "File not found.";
    exit;
}
$path=$media_folder . $product['file'];
if(!file_exists($path)){
    echo "File not found.";
    exit;
}
//send file to the browser
header('Content-Type: application/octet-stream');
header('Content-Disposition: attachment; filename="' . basename($path) . '"');
header('Content-Length: ' . filesize($path));
readfile($path);
exit;
?>