<?php
require 'connection/api.php';
$error='';

if ($_SERVER['REQUEST_METHOD']=='POST'){
    $result=call_django('register', [
        'username'=> $_POST['username'],
        'email'=> $_POST['email'],
        'password'=> $_POST['password'],
        'role'=> $_POST['role']
    ]);

    if ($result == null){
        $error ='Server not available';
    }
    elseif($result['success']){
        header('Location: login.php');
        exit;
    }
    else{
        $error= $result['error'];
    }
}
?>
<!DOCTYPE html>
<html>
 <head> <meta name="viewport" content="width=device-width, initial-scale=1">
 <link rel="stylesheet" href="css/style.css?v=2">
 <title>Register</title>
</head>
 <body> 
    <h1>Register</h1>
    <?php if($error !=''){ echo $error;}?>
    <div class="main-content">
        <form method="POST" id="regForm">
            <label for="username">Username</label><br>
            <input type="text" id="username" name="username" required><br><br>
            <label for="email">Email</label><br>
            <input type="email" id="email" name="email" required><br><br>
            <label for="password">Password</label><br>
            <input type="password" id="password" name="password" required><br><br>
            <label for="role">Role</label>
            <select id="role" name="role" required>
                <option value="buyer">Buyer</option>
                <option value="seller">Seller</option>
            </select><br><br>
            <button type="submit">Register</button>
        </form><br>
        <a href="login.php">Already have an account?</a>
        <script>
        document.getElementById('regForm').addEventListener('submit', function (e) {
            var pw = document.getElementById('password').value;
            if (pw.length < 8) {
                alert('Password must be at least 8 characters');
                e.preventDefault();
            }
        });
        </script>
    </div>
 </body>   
</html>