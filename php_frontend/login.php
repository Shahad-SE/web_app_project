<?php
session_start();
require 'connection/api.php';
$error='';

if ($_SERVER['REQUEST_METHOD']=='POST'){
    $result=call_django('login', [
        'username'=> $_POST['username'],
        'password'=> $_POST['password']
    ]);

    if ($result == null){
        $error ='Server not available';
    }
    elseif($result['success']){
        $_SESSION['user_id']= $result['user_id'];
        $_SESSION['username']= $result['username'];
        $_SESSION['role']= $result['role'];
        header('Location: dashboard.php');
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
 <title>Login</title>
</head>
 <body> 
    <h1>Login</h1>
    <?php if($error !=''){ echo $error;}?>
    <div class="main-content">
        <form method="POST">
            <label for="username">Username</label><br>
            <input type="text" id="username" name="username" required><br><br>
            <label for="password">Password</label><br>
            <input type="password" id="password" name="password" required><br><br>
            <button type="submit">Login</button>
        </form><br>
        <a href="register.php">Don't have an account?</a>
    </div>
    </body>
</html>