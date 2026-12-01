<nav>
    <a href="dashboard.php">Dashboard</a>
    <?php if ($_SESSION['role'] == 'buyer') { ?>
        <a href="products.php">Products</a>
    <?php } ?>
    <?php if ($_SESSION['role'] == 'seller') { ?>
        <a href="seller.php">Seller Panel</a>
    <?php } ?>
    <a href="logout.php">Logout</a>
</nav>