<?php 
    require "../config/database.php";
    session_start();
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if(isset($_POST['email']) && isset($_POST['password'])){
        $stmt = $pdo->prepare(
            "SELECT id , password_hash FROM users WHERE email = :email"
        );
        $stmt-> execute([
            'email' => (string) $_POST['email']
        ]);
        $foundUser = $stmt -> fetch(PDO::FETCH_ASSOC);
     
        if(isset($foundUser['id'])){
            if(password_verify($_POST['password'] , $foundUser['password_hash'])){
                $_SESSION['user_id'] = $foundUser['id'];
            
                header("Location: ApprenantDash.php");
            }
            else{
                echo 'password incorrect';
            }
        }
    }}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | SkillNest</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="login-page">

        <div class="login-card">

            <h1 class="login-title">Welcome Back!</h1>
            <p class="login-subtitle">
                Sign in to continue your learning journey.
            </p>

            <form class="login-form" method="POST">

                <label for="email">Email Address</label>
                <input
                    type="email"
                    id="email"
                    name="email"
                    placeholder="Enter your email"
                    required
                >

                <label for="password">Password</label>
                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Enter your password"
                    required
                >

                <button type="submit" class="login-button">
                    Sign In
                </button>

            </form>

            <p class="login-footer">
                Don't have an account?
                <a href="signup.php">Create Account</a>
            </p>

            <a href="index.php" class="login-home">
                Back to Home
            </a>

        </div>

    </div>

</body>
</html>
