<?php 
require "../config/database.php";

// $req = $pdo->query("select * from courses where etat = 'publie' ");
// $courses = $req->fetchAll(PDO::FETCH_ASSOC);
// $felter = $pdo->query("select DISTINCT * from categories");
// $felterCategory = $felter->fetchAll(PDO::FETCH_ASSOC);

if(isset($_GET["category_id"])){
  
  $felterCategory = $pdo -> query("SELECT * FROM categories") -> fetchAll();

  if((int) $_GET["category_id"] === 0){
    header("location: index.php");
    exit;
  }
  else{
    $stmt = $pdo-> prepare("SELECT * FROM courses WHERE etat = 'publie' AND categories_id = :category_id") ;
    $stmt -> execute(["category_id" => (int) $_GET["category_id"]]);
    $courses = $stmt -> fetchAll(PDO::FETCH_ASSOC);
  }
}
else{
  $felterCategory = $pdo-> query("SELECT * FROM categories")-> fetchAll();
  $courses = $pdo -> query("SELECT * FROM courses WHERE etat = 'publie'")-> fetchAll(PDO::FETCH_ASSOC);
}
?>
<!DOCTYPE html>
<html lang="fr">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SkillNest - Apprendre en ligne</title>
  <link rel="stylesheet" href="style.css">
</head>

<body>

  <header>
    <h1>SkillNest</h1>

    <nav>
      <a href="index.html">Accueil</a>
      <a href="#catalogue">Catalogue</a>
      <a href="login.php">Connexion</a>
      <a href="signup.php" class="btn">Inscription</a>
    </nav>
  </header>

  <main>
    <section class="hero">
      <h2>Apprenez de nouvelles compétences</h2>
      <p>Découvrez nos formations et développez votre avenir.</p>
      <a href="#catalogue" class="btn">Découvrir les cours</a>
    </section>

    <section id="catalogue" class="catalogue">
      <h2>Nos formations</h2>
      <p>Choisissez la formation qui vous intéresse.</p>

      <div class="filter">
        <label for="category">Filtrer par catégorie :</label>
      <form method="GET" action="index.php">
        <select name="category_id" id="category">
          <option value="0">Toutes les catégories</option>
          <?php foreach($felterCategory as $cate):?>
          <option value="<?= htmlspecialchars(($cate['id']))?>"> <?= htmlspecialchars($cate['nom'])?></option>
          <?php endforeach;?>
        </select>
         <button type="submit">Filtrer</button>
        </form>
      </div>


      <div class="courses">
        <?php foreach($courses as $cours):?>
        <div class="course">
          <div class="course-icon">💻</div>
          <h3><?= htmlspecialchars($cours['titre'])?></h3>
          <p><?= htmlspecialchars($cours['descriptions'])?></p>
          <a href="inscription.php" class="course-btn">
          S'inscrire
          </a>
           <details>
            <summary>Informations sur le cours</summary>
           <?php $lessons = $pdo->query("select * from lessons where courses_id = {$cours['id']} ")->fetchAll(PDO::FETCH_ASSOC); ?>
           <ol>
              <?php foreach($lessons as $lesson):?>
                <br>
                  <li><?= $lesson['titre']?></li>
                
              <!-- <p></p> -->
              <?php endforeach; ?>
              </ol>
          </details>
        </div>
        <?php endforeach; ?>

      </div>
    </section>
  </main>

  <footer>
    <h3>SkillNest</h3>
    <p>Apprenez aujourd'hui, réussissez demain.</p>
    <p>© 2026 SkillNest - Tous droits réservés</p>
  </footer>

</body>

</html>