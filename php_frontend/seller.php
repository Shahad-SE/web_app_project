<?php
session_start();
if (!isset($_SESSION['user_id'])){
    header('Location: login.php');
    exit;
}
if ($_SESSION['role'] != 'seller'){
    echo "Only sellers can access this page.";
    exit;
}
require 'connection/db.php';

$seller_id= $_SESSION['user_id'];
$message= '';
if (isset($_GET['added'])){
    $message= "Product added";
}
if ($_SERVER['REQUEST_METHOD']=='POST' && empty($_POST)){
   $message= 'Warning: The uploaded file is larger than the allowed limit';
}
if ($_SERVER['REQUEST_METHOD']=='POST' && isset($_POST['title']) ){
   $title = mysqli_real_escape_string($conn, $_POST['title']);
   $description = mysqli_real_escape_string($conn, $_POST['description']);
   $type = $_POST['type'];
   $course_id = (int)$_POST['course_id'];
   $price = (float)$_POST['price'];

   $file_name= '';
   if($_FILES['file']['error'] == 0){
       $ext = pathinfo($_FILES['file']['name'], PATHINFO_EXTENSION);
       $file_name = uniqid() . '.' . $ext;
         move_uploaded_file($_FILES['file']['tmp_name'], __DIR__ . '/uploads/' . $file_name);
         }
    
    $sql = "INSERT INTO market_product (seller_id, course_id, type, title, description, price, file, is_active, created_at)
              VALUES ($seller_id, $course_id, '$type', '$title', '$description', $price, '$file_name', 1, NOW())";
    if (mysqli_query($conn, $sql)){
            header('Location: seller.php?added=1');
            exit;
        } 
    else{
        $message= "Error: " . mysqli_error($conn);
    }

 }
$courses = mysqli_query($conn, "SELECT id, name FROM market_course");
$products = mysqli_query($conn, "SELECT title, type, price FROM market_product WHERE seller_id = $seller_id");

$sql = "SELECT COUNT(o.id) AS total_orders,
               COALESCE(SUM(o.price_paid), 0) AS total_sales,
               COALESCE(SUM(o.commission), 0) AS total_commission,
               COALESCE(SUM(o.seller_earning), 0) AS total_earning
        FROM market_order o
        JOIN market_product p ON o.product_id = p.id
        WHERE p.seller_id = $seller_id";
$report = mysqli_fetch_assoc(mysqli_query($conn, $sql));

?>

<!DOCTYPE html>
<html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="css/style.css?v=2">
        <title>Seller Dashboard</title>
    </head>

    <body>
        <?php include 'nav.php'; ?>
        <h1>Seller Dashboard</h1>
        <?php echo $message; ?>
        <div class="main-content">
            <form method="POST" enctype="multipart/form-data" id="productForm"> 
                <input type="text" name="title" placeholder="Title" required><br><br>
                <textarea name="description" placeholder="Description" rows="3"></textarea><br><br>
                <select name="course_id">
                <?php while ($c = mysqli_fetch_assoc($courses)) { ?>
                <option value="<?php echo $c['id']; ?>"><?php echo $c['name']; ?></option>
                <?php } ?>
                </select><br><br>
                <select name="type">
                    <option value="summary">Summary</option>
                    <option value="video">Video</option>
                </select><br><br>
                <input type="number" name="price" step="0.01" max="999.99" placeholder="Price" required><br><br>
                <input type="file" name="file" id="file" required><br><br>
                <button type="submit">Add Product</button>
            </form>

            <h2>My Products</h2>

            <table>
                <tr><th>Title</th><th>Type</th><th>Price</th></tr>
                <?php while ($p = mysqli_fetch_assoc($products)) { ?>
                    <tr>
                        <td><?php echo $p['title']; ?></td>
                        <td><?php echo $p['type']; ?></td>
                        <td><?php echo $p['price']; ?></td>
                    </tr>
                <?php } ?>
            </table>
            <h2>My Sales</h2>
            <p>Total Orders: <?php echo $report['total_orders']; ?></p>
            <p>Total Sales: <?php echo $report['total_sales']; ?> SAR</p>
            <p>Platform Commission: <?php echo $report['total_commission']; ?> SAR</p>
            <p>Net Earnings: <?php echo $report['total_earning']; ?> SAR</p>
            <script>
            document.getElementById('productForm').addEventListener('submit', function (e) {
                var file = document.getElementById('file').files[0];
                if (file && file.size > 39 * 1024 * 1024) {
                    alert('Warning: The uploaded file is larger than the allowed limit.');
                    e.preventDefault();
                }
            });
            </script>
        </div>
    </body>
</html>