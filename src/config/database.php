<?php
try {
    $pdo = new PDO(
        'mysql:host=db;dbname=skillnest;charset=utf8mb4',
        'root',
        'root',
        [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
    );

    // echo "Connexion réussie !";

} catch (PDOException $error) {
    die($error->getMessage());
}
