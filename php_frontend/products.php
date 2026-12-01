<?php
session_start();
if (!isset($_SESSION['user_id'])){
    header('Location: login.php');
    exit;
}
require 'connection/db.php';

$search=isset($_GET['search']) ? mysqli_real_escape_string($conn, $_GET['search']) : '';
$course_id=isset($_GET['course_id']) ? (int)$_GET['course_id'] : 0;

$sql= "SELECT p.id, p.title, p.type, p.price, c.name AS course_name
       FROM market_product p
       JOIN market_course c ON p.course_id = c.id
       WHERE p.is_active = 1";
if($search != ''){
    $sql .= " AND (p.title LIKE '%$search%' OR c.name LIKE '%$search%')";
}
if($course_id > 0){
    $sql .= " AND p.course_id = $course_id";
}
$result= mysqli_query($conn, $sql);
$courses= mysqli_query($conn, "SELECT id, name FROM market_course");
?>

<!DOCTYPE html>
<html>
    <head><meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="css/style.css?v=2">
    <title>Products</title>
    </head>
     <body>
        <?php include 'nav.php'; ?>
        <h1>Products</h1>
        <div class="main-content">
            <form method="GET">
                <input type="text" name="search" placeholder="Search by title or course" value="<?php echo isset($_GET['search']) ? htmlspecialchars($_GET['search']) : ''; ?>">
                <select name="course_id">
                    <option value="0">All Courses</option>
                    <?php while($c= mysqli_fetch_assoc($courses)){ ?>
                        <option value="<?php echo $c['id']; ?>" <?php if($c['id']==$course_id) { echo 'selected';} ?>>
                            <?php echo $c['name']; ?>
                        </option>
                    <?php } ?>
                </select>
                <button type="submit">Search</button>
                <a href="products.php">Reset</a>
            </form>
            <?php if (mysqli_num_rows($result) == 0) { echo '<p>No products found.</p>'; } ?>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Course</th>
                    <th>Type</th>
                    <th>Price</th>
                    <th>Details</th>
                </tr>
                <?php while($row= mysqli_fetch_assoc($result)){ ?>
                    <tr>
                        <td><?php echo $row['title']; ?></td>
                        <td><?php echo $row['course_name']; ?></td>
                        <td><?php echo $row['type']; ?></td>
                        <td><?php echo $row['price']; ?></td>
                        <td><a href="product_details.php?id=<?php echo $row['id']; ?>">View Details</a></td>
                    </tr>
                <?php } ?>
            </table>
        </div>
     </body>
 </html>
