<?php
session_start();
if (!isset($_SESSION['user_id'])){
    header('Location: login.php');
    exit;
}
if ($_SESSION['role'] != 'buyer'){
    echo "Only buyers can access this page.";
    exit;
}
require 'connection/db.php';

$product_id = (int)$_POST['product_id'];

// allowed payment methods (simulation only, no card data is stored)
$allowed_methods = ['mada', 'visa', 'apple_pay'];
$payment_method = $_POST['payment_method'];
if (!in_array($payment_method, $allowed_methods)){
    echo "Invalid payment method";
    exit;
}
// Check if the product exists and is active
$sql= "SELECT price FROM market_product WHERE id = $product_id AND is_active = 1";
$result = mysqli_query($conn, $sql);
if(mysqli_num_rows($result) == 0){
    echo "Product not found";
    exit;
}
$product = mysqli_fetch_assoc($result);

// calculate the price 
$price = $product['price'];
$commission= $price * 0.10; // 10% commission
$seller_earnings= $price - $commission;
$buyer_id= $_SESSION['user_id'];

// Insert the order into the database
$sql = "INSERT INTO market_order (buyer_id, product_id, price_paid, commission, seller_earning, payment_method, payment_status, created_at)
        VALUES ($buyer_id, $product_id, $price, $commission, $seller_earnings, '$payment_method', 'paid', NOW())";
if(!mysqli_query($conn, $sql)){
    echo "Error: " . mysqli_error($conn);
    exit;  
}
       header('Location: dashboard.php');
       exit;
?>