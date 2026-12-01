<?php
session_start();
if (!isset($_SESSION['user_id'])){
    header('Location: login.php');
    exit;
}

require 'connection/db.php';
$role= $_SESSION['role'];
$user_id=$_SESSION['user_id'];
if($role=='buyer'){
    $sql = "SELECT o.created_at, o.price_paid, p.id AS product_id, p.title, p.type
            FROM market_order o
            JOIN market_product p ON o.product_id = p.id
            WHERE o.buyer_id = $user_id
            ORDER BY o.created_at DESC";
    $orders = mysqli_query($conn, $sql);
}

?>
<!DOCTYPE html>
<html>
    <head><meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="css/style.css?v=2">
    <title>Dashboard</title>
</head>
    <body>
        <?php include 'nav.php'; ?>
        <h1>Dashboard</h1>
        <div class="main-content">
            <p><strong>Welcome, <?php echo $_SESSION['username'];?></strong><br>(<?php echo $_SESSION['role'];?> account)</p>
            
            <?php if($role=='buyer'){ ?>
                <h2>My Purchases</h2>
                    <table>
                        <tr>
                            <th>Product</th>
                            <th>Price</th>
                            <th>Order Date</th>
                            <th>Download</th>
                        </tr>
                        <?php while($row = mysqli_fetch_assoc($orders)){ ?>
                            <tr>
                                <td><?php echo $row['title']; ?></td>
                                <td><?php echo $row['price_paid']; ?></td>
                                <td><?php echo $row['created_at']; ?></td>
                                <td><a href="download.php?id=<?php echo $row['product_id']; ?>">Download</a></td>
                            </tr>
                        <?php } ?>
                    </table>
                <?php } ?>
        </div>
    </body>
</html>