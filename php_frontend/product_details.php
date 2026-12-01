<?php
session_start();
if (!isset($_SESSION['user_id'])){
    header('Location: login.php');
    exit;
}
require 'connection/db.php';

$id=(int)$_GET['id'];
$sql= "SELECT p.id, p.title, p.description, p.type, p.price, c.name AS course_name, u.username AS seller_username 
       FROM market_product p 
       JOIN market_course c ON p.course_id = c.id
       JOIN auth_user u ON p.seller_id = u.id
       WHERE p.id = $id AND p.is_active = 1";

$result = mysqli_query($conn, $sql);
$product = mysqli_fetch_assoc($result);

if (!$product) {
    echo "Product not found or inactive.";
    exit;
}
?>

<!DOCTYPE html>
<html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="css/style.css?v=2">
        <title>Product Details</title>
    </head>
    <body>
        <?php include 'nav.php'; ?>
        <div class="main-content">
            <h1>Product Details</h1>
            <p><strong>Title:</strong> <?php echo $product['title']; ?></p>
            <p><strong>Description:</strong> <?php echo $product['description']; ?></p>
            <p><strong>Course:</strong> <?php echo $product['course_name']; ?></p>
            <p><strong>Type:</strong> <?php echo $product['type']; ?></p>
            <p><strong>Price:</strong> <?php echo $product['price']; ?></p>
            <p><strong>Seller:</strong> <?php echo $product['seller_username']; ?></p>
            <?php if ($_SESSION['role'] == 'buyer') { ?>
                <form method="POST" action="buy.php">
                    <input type="hidden" name="product_id" value="<?php echo $product['id']; ?>">
                    <label for="payment_method">Payment method</label>
                    <select name="payment_method" id="payment_method" required>
                        <option value="">Select a payment method</option>
                        <option value="mada">Mada </option>
                        <option value="visa">Visa </option>
                        <option value="apple_pay">Apple Pay</option>
                    </select><br><br>
                    <button type="submit">Pay <?php echo $product['price']; ?> SAR</button>
                </form>
            <?php } ?>
        </div>
    </body>
</html>
