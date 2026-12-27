
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard | SkillNest</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="student-page">

    <aside class="student-sidebar">
        <h2 class="student-logo">SkillNest</h2>

        <nav class="student-nav">
            <a href="apprenantDash.php" class="student-active">Dashboard</a>
            <a href="mesCours.php">My Courses</a>
            <a href="browserCours.php">Browse Courses</a>
            <a href="profile.php">My Profile</a>
            <a href="logout.php" class="student-logout">Logout</a>
        </nav>
    </aside>

    <main class="student-main">

        <header class="student-header">
            <div>
                <h1>Dashboard</h1>
                <p>Welcome back! Continue your learning journey.</p>
            </div>

            <div class="student-avatar">A</div>
        </header>

        <section class="student-welcome">
            <h2>Hello, Ahmed! 👋</h2>
            <p>Keep learning. Your future starts here.</p>
        </section>

        <section class="student-stats">

            <div class="student-stat-card">
                <span>📚</span>
                <h2>04</h2>
                <p>Enrolled Courses</p>
            </div>

            <div class="student-stat-card">
                <span>✅</span>
                <h2>12</h2>
                <p>Completed Lessons</p>
            </div>

            <div class="student-stat-card">
                <span>📈</span>
                <h2>65%</h2>
                <p>Average Progress</p>
            </div>

        </section>

        <section class="student-courses">

            <div class="student-section-header">
                <h2>My Courses</h2>
                <a href="my-courses.php">View All</a>
            </div>

            <div class="student-course-card">
                <div class="student-course-icon">💻</div>

                <div class="student-course-info">
                    <h3>HTML & CSS</h3>
                    <p>8 of 12 lessons completed</p>

                    <div class="student-progress">
                        <div class="student-progress-fill student-progress-html"></div>
                    </div>

                    <span>66% completed</span>
                </div>

                <a href="course.php" class="student-continue">
                    Continue
                </a>
            </div>

            <div class="student-course-card">
                <div class="student-course-icon">⚡</div>

                <div class="student-course-info">
                    <h3>JavaScript Basics</h3>
                    <p>4 of 10 lessons completed</p>

                    <div class="student-progress">
                        <div class="student-progress-fill student-progress-js"></div>
                    </div>

                    <span>40% completed</span>
                </div>

                <a href="course.php" class="student-continue">
                    Continue
                </a>
            </div>

        </section>

    </main>

</div>

</body>
</html>
