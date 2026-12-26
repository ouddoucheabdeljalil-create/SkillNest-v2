<?php 
    require "../config/database.php";
    if($_SERVER['REQUEST_METHOD'] === 'POST'){
    $nom = $_POST['nom'];
    $email = $_POST['email'];
    $password = $_POST['password'];
    $verifyPAssword = $_POST['confirm_password'];

     if(empty($nom) || empty($email) || empty($password) || empty($verifyPAssword)){
        echo 'empty';
    }
    elseif(!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        echo 'invalid amail';
    }
    elseif($password !== $verifyPAssword){
        echo 'password do not match';
    }
    else{
          $passwordHash = password_hash($password, PASSWORD_DEFAULT);

    $stmt = $pdo -> prepare(
        "INSERT INTO users (nom , email , password_hash)
        VALUES (:nom , :email , :password_hash)");
    $stmt->execute([
        'nom' => $nom,
        'email' => $email,
        'password_hash' => $passwordHash
    ]);
    header("Location: login.php");
    }
    }
  
   

?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up | SkillNest</title>
     <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="signup-page">
    <div class="signup-card">
        <h1 class="signup-title">Create Account</h1>
        <p class="signup-subtitle">Join SkillNest today</p>

        <form  class="signup-form" method="POST">
            <label for="nom">Full Name</label>
            <input type="text" id="nom" name="nom" placeholder="Enter your full name">

            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" placeholder="Enter your email">

            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Create a password">

            <label for="confirm_password">Confirm Password</label>
            <input type="password" id="confirm_password" name="confirm_password" placeholder="Confirm your password">

            <button class="signup-button" type="submit">Create Account</button>
        </form>

        <p class="signup-footer">
            Already have an account?
            <a href="login.php">Sign In</a>
        </p>
    </div>
</div>

</body>
</html>
